"""Scan the archived RV64GCV objects for vector loads and stores based on x2 or x8.

This pattern can miss addresses formed in other registers. A match on x8
does not establish that the compiler used it as a frame pointer.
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
        if len(funcs) != expected_fns or sp_fns:
            raise ValueError(f"{fname}: {len(funcs)} functions, unexpected stack references: {sp_fns}")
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
        print(f"  {fname:26s} | fns={len(funcs):4d} | rvv_insts={rvv_sum:6d} | stack_pattern_matches=0")

    ctrl_p = OBJ_DIR / CONTROL_OBJECT[0]
    ctrl_sha, ctrl_funcs = scan_riscv_elf64(ctrl_p)
    ctrl_spills = [f for f in ctrl_funcs if f["vec_spills"] > 0]
    if not ctrl_spills:
        raise ValueError("No matches in the qsim positive control")
    report["positive_control"] = {
        "object": CONTROL_OBJECT[0],
        "description": CONTROL_OBJECT[1],
        "sha256": ctrl_sha,
        "functions_scanned": len(ctrl_funcs),
        "spill_functions_detected": len(ctrl_spills),
        "total_spill_instructions": sum(f["vec_spills"] for f in ctrl_spills),
    }
    if (tot_fns, tot_rvv, tot_spill_fns, tot_spill_insts) != (1930, 251087, 0, 0):
        raise ValueError("Unexpected kernel, instruction or stack-reference count")
    report["totals"] = {
        "corvq_kernel_functions": tot_fns,
        "corvq_rvv_instructions": tot_rvv,
        "corvq_vector_spill_functions": tot_spill_fns,
        "corvq_vector_spill_instructions": tot_spill_insts,
    }
    if report != json.loads(OUT_JSON.read_text(encoding="utf-8")):
        raise ValueError(f"Object hashes or audit results differ from {OUT_JSON.name}")
    print(f"{tot_fns} compiled CoRVQ kernels ({tot_rvv:,} RVV insts), 0 x2/x8 vector memory references "
          f"(positive control {CONTROL_OBJECT[0]}: {len(ctrl_spills)} functions matched).")


if __name__ == "__main__":
    main()
