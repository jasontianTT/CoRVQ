"""Pure-Python RISC-V ELF64 static vector-spill auditor across all 1,930 compiled CoRVQ kernels.

Scans the compiled RV64GCV (-O3 -march=rv64gcv) object files under results/static_audits/compiled_objects/
using only Python's standard struct module (no RISC-V cross-binutils required). Verifies:
  - 1,930 compiled CoRVQ kernel functions (1,210 exact 3Q + 178 21-part 3Q + 12 dense FP64 h<=3 + 530 64-part 4Q)
  - 251,087 RVV 1.0 vector instructions across CoRVQ kernels
  - 0 vector stack-spill instructions (RVV vector load/store base rs1 in {sp(x2), fp(x8)}) in CoRVQ kernels
  - Non-zero vector stack spills detected in compiled Google qsim baseline (qsim_baselines.o) as positive control
"""
import hashlib
import json
from pathlib import Path
import struct

ROOT = Path(__file__).resolve().parents[1]
OBJ_DIR = ROOT / "results/static_audits/compiled_objects"
OUT_JSON = ROOT / "results/static_audits/elf_spill_audit_1930_kernels.json"

CORVQ_OBJECTS = [
    ("s84_exact_fp32.o", "137-class exact 3Q (FP32)", 605),
    ("s84_exact_fp64.o", "137-class exact 3Q (FP64)", 605),
    ("s84_univ_fp32.o", "21-partition universal 3Q (FP32)", 89),
    ("s84_univ_fp64.o", "21-partition universal 3Q (FP64)", 89),
    ("s84_dense_fp64.o", "supported h<=3 dense (FP64)", 12),
    ("k230_s86_univ4q_fp32.o", "64-partition k<=4 4Q (FP32)", 265),
    ("k230_s86_univ4q_fp64.o", "64-partition k<=4 4Q (FP64)", 265),
]
CONTROL_OBJECT = ("qsim_baselines.o", "GCC 15 qsim baseline control")


def scan_riscv_elf64(path: Path):
    buf = path.read_bytes()
    if buf[:4] != b"\x7fELF" or buf[4] != 2 or buf[5] != 1:
        raise RuntimeError(f"{path} is not a little-endian ELF64 object")
    e_shoff, = struct.unpack_from("<Q", buf, 40)
    e_shentsize, e_shnum, _ = struct.unpack_from("<HHH", buf, 58)
    shdrs = [struct.unpack_from("<IIQQQQIIQQ", buf, e_shoff + i * e_shentsize) for i in range(e_shnum)]
    sym_sh = next(s for s in shdrs if s[1] == 2)  # SHT_SYMTAB
    str_sh = shdrs[sym_sh[6]]
    strtab = buf[str_sh[4] : str_sh[4] + str_sh[5]]

    def sym_name(noff: int) -> str:
        end = strtab.index(b"\x00", noff)
        return strtab[noff:end].decode("utf-8", "replace")

    funcs = []
    for i in range(sym_sh[5] // 24):
        st_name, st_info, _, st_shndx, st_value, st_size = struct.unpack_from("<IBBHQQ", buf, sym_sh[4] + i * 24)
        if (st_info & 0xF) == 2 and st_size > 0 and st_shndx < len(shdrs):
            name = sym_name(st_name)
            sec = shdrs[st_shndx]
            code = buf[sec[4] + st_value : sec[4] + st_value + st_size]
            pc, rvv_insts, vec_spills = 0, 0, 0
            while pc < len(code):
                if (code[pc] & 0x3) != 0x3:
                    pc += 2
                else:
                    if pc + 4 > len(code):
                        break
                    inst, = struct.unpack_from("<I", code, pc)
                    op = inst & 0x7F
                    width = (inst >> 12) & 0x7
                    rs1 = (inst >> 15) & 0x1F
                    if op == 0x57 or (op in (0x07, 0x27) and width in (0, 5, 6, 7)):
                        rvv_insts += 1
                        if op in (0x07, 0x27) and rs1 in (2, 8):
                            vec_spills += 1
                    pc += 4
            funcs.append({"symbol": name, "bytes": st_size, "rvv_insts": rvv_insts, "vec_spills": vec_spills})
    return hashlib.sha256(buf).hexdigest(), funcs


def main():
    report = {"corvq_objects": {}, "totals": {}, "positive_control": {}}
    tot_fns, tot_rvv, tot_spill_fns, tot_spill_insts = 0, 0, 0, 0
    for fname, desc, expected_fns in CORVQ_OBJECTS:
        p = OBJ_DIR / fname
        if not p.exists():
            raise FileNotFoundError(f"Missing compiled object: {p}")
        sha, funcs = scan_riscv_elf64(p)
        sp_fns = [f for f in funcs if f["vec_spills"] > 0]
        rvv_sum = sum(f["rvv_insts"] for f in funcs)
        assert len(funcs) == expected_fns, f"{fname}: expected {expected_fns} fns, got {len(funcs)}"
        assert len(sp_fns) == 0, f"{fname}: unexpected spill functions {sp_fns}"
        tot_fns += len(funcs)
        tot_rvv += rvv_sum
        tot_spill_fns += len(sp_fns)
        tot_spill_insts += sum(f["vec_spills"] for f in funcs)
        report["corvq_objects"][fname] = {
            "description": desc,
            "sha256": sha,
            "kernel_functions": len(funcs),
            "rvv_instructions": rvv_sum,
            "spill_functions": len(sp_fns),
        }
        print(f"  {fname:26s} | fns={len(funcs):4d} | rvv_insts={rvv_sum:6d} | vector_spills=0")

    ctrl_p = OBJ_DIR / CONTROL_OBJECT[0]
    ctrl_sha, ctrl_funcs = scan_riscv_elf64(ctrl_p)
    ctrl_spills = [f for f in ctrl_funcs if f["vec_spills"] > 0]
    assert len(ctrl_spills) > 0, "Positive control qsim_baselines.o failed to detect expected vector stack spills"
    report["positive_control"] = {
        "object": CONTROL_OBJECT[0],
        "description": CONTROL_OBJECT[1],
        "sha256": ctrl_sha,
        "functions_scanned": len(ctrl_funcs),
        "spill_functions_detected": len(ctrl_spills),
        "total_spill_instructions": sum(f["vec_spills"] for f in ctrl_spills),
    }
    assert tot_fns == 1930, f"Expected 1,930 CoRVQ kernel functions, got {tot_fns}"
    assert tot_rvv == 251087, f"Expected 251,087 RVV instructions, got {tot_rvv}"
    assert tot_spill_fns == 0 and tot_spill_insts == 0
    report["totals"] = {
        "corvq_kernel_functions": tot_fns,
        "corvq_rvv_instructions": tot_rvv,
        "corvq_vector_spill_functions": tot_spill_fns,
        "corvq_vector_spill_instructions": tot_spill_insts,
    }
    if report != json.loads(OUT_JSON.read_text(encoding="utf-8")):
        raise ValueError(f"Object hashes or audit results differ from {OUT_JSON.name}")
    print(f"VERIFIED: {tot_fns} compiled CoRVQ kernels ({tot_rvv:,} RVV insts), 0 vector stack spills "
          f"(positive control {CONTROL_OBJECT[0]}: {len(ctrl_spills)} spill fns detected).")


if __name__ == "__main__":
    main()
