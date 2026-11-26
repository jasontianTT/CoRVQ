"""Prepare Campaign S84 (K230 live hardware + QEMU VLEN=128/256/512):
- S84-A: FP64 double-precision (SEW=64) exact + universal RVV 1.0 kernels & K230 benchmark
- S84-B: Exhaustive 21-partition universal zero-compile library (CoRVQ-Univ) + 6 unseen fSim/rxy circuits
- S84-C: Mainstream open-source Google qsim baselines compiled with GCC 15 (-O3 -march=rv64gcv, F=3 & unfused F=1)
- S84-D: VLEN-parametric CoRVQ-Span-Safe across VLEN = 128, 256, 512
"""
import json
import math
import pathlib
import random
import shutil
import struct
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
R11 = ROOT.parents[1]
R15 = R11 / "extensions/20260919-dependency-confirmation-r15"
R16 = R11 / "extensions/20260921-fgcs-evidence-r16"
S81 = R11 / "extensions/20261122-k230-fgcs-p1-p3"
sys.path.insert(0, str(R15 / "scripts"))
sys.path.insert(0, str(S81 / "scripts"))
from prepare_s81 import ClassRegistry, emit_indexed_kernel, emit_unit_kernel


def read_r12_program_with_ids(path):
    toks = path.read_text().split()
    assert toks[0] == "R12PROGRAMv1"
    n, fusion, count = int(toks[1]), int(toks[2]), int(toks[3])
    idx = 4
    gates = []
    for _ in range(count):
        op_id = int(toks[idx])
        h = int(toks[idx + 1])
        idx += 2
        q = [int(toks[idx + j]) for j in range(h)]
        idx += h
        mlen = 2 << (2 * h)
        mbits = [int(toks[idx + j]) for j in range(mlen)]
        idx += mlen
        gates.append({"id": op_id, "targets": q, "matrix_bits": mbits})
    assert idx == len(toks)
    return n, fusion, gates


def enumerate_partitions(n, max_part=None):
    if max_part is None:
        max_part = n
    if n == 0:
        yield ()
        return
    for first in range(min(n, max_part), 0, -1):
        for rest in enumerate_partitions(n - first, first):
            yield (first,) + rest


def cert_lmul_for_k(k):
    legal = [m for m in [1, 2, 4] if (2 * k + 2) * m + (m + 1) // 2 <= 32 and 2 * m <= 8]
    legal32 = [m for m in [1, 2, 4] if (2 * k + 3) * m <= 32 and 2 * m <= 8]
    assert legal == legal32, f"Mismatch for k={k}: {legal} vs {legal32}"
    return max(legal)


def emit_generic_fp32_indexed(name, d, cs, flags_str, lm):
    k = max(map(len, cs))
    assert (2 * k + 3) * lm <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    idx = out + 2 * lm
    a = [
        f".globl {name}",
        f".type {name}, @function",
        f"{name}:",
        f"beqz a1, .L{name}_ret",
        "mv a7, a3",
        f".L{name}_loop:",
        f"vsetvli t0, a1, e32, m{lm}, ta, ma",
        f"vle32.v v{idx}, (a7)",
    ]
    for comp in cs:
        for local, col in enumerate(comp):
            a += [
                f"ld t3, {8*col}(a0)",
                f"vluxseg2ei32.v v{2*local*lm}, (t3), v{idx}",
            ]
        for row in comp:
            a += [f"vmv.v.i v{out}, 0", f"vmv.v.i v{out+lm}, 0"]
            for local, col in enumerate(comp):
                vr = 2 * local * lm
                vi = vr + lm
                off = 8 * (row * d + col)
                for imag in [0, 1]:
                    f = flags_str[2 * (row * d + col) + imag]
                    if f == "0":
                        continue
                    if f == "X":
                        a += [f"flw ft0, {off+4*imag}(a2)"]
                        if not imag:
                            a += [
                                f"vfmacc.vf v{out}, ft0, v{vr}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                            ]
                        else:
                            a += [
                                f"vfnmsac.vf v{out}, ft0, v{vi}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vr}",
                            ]
                    else:
                        plus = f == "+"
                        ins = "vfadd" if plus else "vfsub"
                        if not imag:
                            a += [
                                f"{ins}.vv v{out}, v{out}, v{vr}",
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vi}",
                            ]
                        else:
                            a += [
                                f'{"vfsub" if plus else "vfadd"}.vv v{out}, v{out}, v{vi}',
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vr}",
                            ]
            a += [
                f"ld t3, {8*row}(a0)",
                f"vsuxseg2ei32.v v{out}, (t3), v{idx}",
            ]
    a += [
        "slli t1, t0, 2",
        "add a7, a7, t1",
        "sub a1, a1, t0",
        f"bnez a1, .L{name}_loop",
        f".L{name}_ret:",
        "ret",
        f".size {name}, .-{name}",
    ]
    return "\n".join(a)


def emit_generic_fp32_unit(name, d, cs, flags_str, lm):
    k = max(map(len, cs))
    assert (2 * k + 2) * lm <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    a = [
        f".globl {name}",
        f".type {name}, @function",
        f"{name}:",
        f"beqz a4, .L{name}_ret",
        f".L{name}_span:",
        "lwu t5, 0(a3)",
        "addi a3, a3, 4",
        "mv t6, a1",
        f".L{name}_loop:",
        f"vsetvli t0, t6, e32, m{lm}, ta, ma",
    ]
    for comp in cs:
        for local, col in enumerate(comp):
            a += [
                f"ld t3, {8*col}(a0)",
                "add t3, t3, t5",
                f"vlseg2e32.v v{2*local*lm}, (t3)",
            ]
        for row in comp:
            a += [f"vmv.v.i v{out}, 0", f"vmv.v.i v{out+lm}, 0"]
            for local, col in enumerate(comp):
                vr = 2 * local * lm
                vi = vr + lm
                off = 8 * (row * d + col)
                for imag in [0, 1]:
                    f = flags_str[2 * (row * d + col) + imag]
                    if f == "0":
                        continue
                    if f == "X":
                        a += [f"flw ft0, {off+4*imag}(a2)"]
                        if not imag:
                            a += [
                                f"vfmacc.vf v{out}, ft0, v{vr}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                            ]
                        else:
                            a += [
                                f"vfnmsac.vf v{out}, ft0, v{vi}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vr}",
                            ]
                    else:
                        plus = f == "+"
                        ins = "vfadd" if plus else "vfsub"
                        if not imag:
                            a += [
                                f"{ins}.vv v{out}, v{out}, v{vr}",
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vi}",
                            ]
                        else:
                            a += [
                                f'{"vfsub" if plus else "vfadd"}.vv v{out}, v{out}, v{vi}',
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vr}",
                            ]
            a += [
                f"ld t3, {8*row}(a0)",
                "add t3, t3, t5",
                f"vsseg2e32.v v{out}, (t3)",
            ]
    a += [
        "slli t1, t0, 3",
        "add t5, t5, t1",
        "sub t6, t6, t0",
        f"bnez t6, .L{name}_loop",
        "addi a4, a4, -1",
        f"bnez a4, .L{name}_span",
        f".L{name}_ret:",
        "ret",
        f".size {name}, .-{name}",
    ]
    return "\n".join(a)


def fld_instr(byte_off):
    if byte_off < 2048:
        return f"fld ft0, {byte_off}(a2)"
    assert byte_off < 4096
    return f"fld ft0, {byte_off - 2048}(a6)"


def emit_generic_fp64_indexed(name, d, cs, flags_str, lm):
    k = max(map(len, cs))
    idx_regs = (lm + 1) // 2
    assert (2 * k + 2) * lm + idx_regs <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    idx = out + 2 * lm
    idx_lmul = {1: "mf2", 2: "m1", 4: "m2"}[lm]
    a = [
        f".globl {name}",
        f".type {name}, @function",
        f"{name}:",
        f"beqz a1, .L{name}_ret",
        "mv a7, a3",
    ]
    if d == 16:
        a += ["li t4, 2048", "add a6, a2, t4"]
    a += [
        f".L{name}_loop:",
        f"vsetvli t0, a1, e32, {idx_lmul}, ta, ma",
        f"vle32.v v{idx}, (a7)",
        f"vsetvli t0, a1, e64, m{lm}, ta, ma",
    ]
    for comp in cs:
        for local, col in enumerate(comp):
            a += [
                f"ld t3, {8*col}(a0)",
                f"vluxseg2ei32.v v{2*local*lm}, (t3), v{idx}",
            ]
        for row in comp:
            a += [f"vmv.v.i v{out}, 0", f"vmv.v.i v{out+lm}, 0"]
            for local, col in enumerate(comp):
                vr = 2 * local * lm
                vi = vr + lm
                off = 16 * (row * d + col)
                for imag in [0, 1]:
                    f = flags_str[2 * (row * d + col) + imag]
                    if f == "0":
                        continue
                    if f == "X":
                        a += [fld_instr(off + 8 * imag)]
                        if not imag:
                            a += [
                                f"vfmacc.vf v{out}, ft0, v{vr}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                            ]
                        else:
                            a += [
                                f"vfnmsac.vf v{out}, ft0, v{vi}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vr}",
                            ]
                    else:
                        plus = f == "+"
                        ins = "vfadd" if plus else "vfsub"
                        if not imag:
                            a += [
                                f"{ins}.vv v{out}, v{out}, v{vr}",
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vi}",
                            ]
                        else:
                            a += [
                                f'{"vfsub" if plus else "vfadd"}.vv v{out}, v{out}, v{vi}',
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vr}",
                            ]
            a += [
                f"ld t3, {8*row}(a0)",
                f"vsuxseg2ei32.v v{out}, (t3), v{idx}",
            ]
    a += [
        "slli t1, t0, 2",
        "add a7, a7, t1",
        "sub a1, a1, t0",
        f"bnez a1, .L{name}_loop",
        f".L{name}_ret:",
        "ret",
        f".size {name}, .-{name}",
    ]
    return "\n".join(a)


def emit_generic_fp64_unit(name, d, cs, flags_str, lm):
    k = max(map(len, cs))
    assert (2 * k + 2) * lm <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    a = [
        f".globl {name}",
        f".type {name}, @function",
        f"{name}:",
        f"beqz a4, .L{name}_ret",
    ]
    if d == 16:
        a += ["li t4, 2048", "add a6, a2, t4"]
    a += [
        f".L{name}_span:",
        "lwu t5, 0(a3)",
        "addi a3, a3, 4",
        "mv t6, a1",
        f".L{name}_loop:",
        f"vsetvli t0, t6, e64, m{lm}, ta, ma",
    ]
    for comp in cs:
        for local, col in enumerate(comp):
            a += [
                f"ld t3, {8*col}(a0)",
                "add t3, t3, t5",
                f"vlseg2e64.v v{2*local*lm}, (t3)",
            ]
        for row in comp:
            a += [f"vmv.v.i v{out}, 0", f"vmv.v.i v{out+lm}, 0"]
            for local, col in enumerate(comp):
                vr = 2 * local * lm
                vi = vr + lm
                off = 16 * (row * d + col)
                for imag in [0, 1]:
                    f = flags_str[2 * (row * d + col) + imag]
                    if f == "0":
                        continue
                    if f == "X":
                        a += [fld_instr(off + 8 * imag)]
                        if not imag:
                            a += [
                                f"vfmacc.vf v{out}, ft0, v{vr}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                            ]
                        else:
                            a += [
                                f"vfnmsac.vf v{out}, ft0, v{vi}",
                                f"vfmacc.vf v{out+lm}, ft0, v{vr}",
                            ]
                    else:
                        plus = f == "+"
                        ins = "vfadd" if plus else "vfsub"
                        if not imag:
                            a += [
                                f"{ins}.vv v{out}, v{out}, v{vr}",
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vi}",
                            ]
                        else:
                            a += [
                                f'{"vfsub" if plus else "vfadd"}.vv v{out}, v{out}, v{vi}',
                                f"{ins}.vv v{out+lm}, v{out+lm}, v{vr}",
                            ]
            a += [
                f"ld t3, {8*row}(a0)",
                "add t3, t3, t5",
                f"vsseg2e64.v v{out}, (t3)",
            ]
    a += [
        "slli t1, t0, 4",
        "add t5, t5, t1",
        "sub t6, t6, t0",
        f"bnez t6, .L{name}_loop",
        "addi a4, a4, -1",
        f"bnez a4, .L{name}_span",
        f".L{name}_ret:",
        "ret",
        f".size {name}, .-{name}",
    ]
    return "\n".join(a)


def generate_unseen_fsim_qsim(path, n, layers, seed):
    rng = random.Random(seed)
    lines = [str(n)]
    t = 0
    # Prepare non-trivial superposition across all Hamming-weight sectors
    for q in range(n):
        th = rng.uniform(0.31, 2.41)
        ph = rng.uniform(0.17, 2.83)
        lines.append(f"{t} rxy {q} {th:.15f} {ph:.15f}")
        t += 1
    for q in range(0, n - 1, 2):
        lines.append(f"{t} cz {q} {q+1}")
        t += 1
    # Particle-conserving Fermi-Hubbard fSim + RZ + CP Trotter layers
    # Fusing two adjacent fSim gates on {q, q+1, q+2} produces non-contiguous
    # Hamming-weight partition (3, 3, 1, 1): {1,2,4}, {3,5,6}, {0}, {7}!
    for _ in range(layers):
        for start in [0, 1, 2]:
            for q in range(start, n - 2, 3):
                th1 = rng.uniform(0.19, 1.37)
                ph1 = rng.uniform(0.11, 1.93)
                th2 = rng.uniform(0.23, 1.41)
                ph2 = rng.uniform(0.13, 1.79)
                rz0 = rng.uniform(-1.25, 1.25)
                rz2 = rng.uniform(-1.25, 1.25)
                cpa = rng.uniform(0.15, 1.85)
                lines.append(f"{t} fs {q} {q+1} {th1:.15f} {ph1:.15f}")
                t += 1
                lines.append(f"{t} fs {q+1} {q+2} {th2:.15f} {ph2:.15f}")
                t += 1
                lines.append(f"{t} rz {q} {rz0:.15f}")
                t += 1
                lines.append(f"{t} rz {q+2} {rz2:.15f}")
                t += 1
                lines.append(f"{t} cp {q} {q+2} {cpa:.15f}")
                t += 1
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", newline="\n")


def generate_unseen_rxy_cp_qsim(path, n, layers, seed):
    rng = random.Random(seed)
    lines = [str(n)]
    t = 0
    for _ in range(layers):
        for q in range(n):
            th = rng.uniform(0.17, 2.93)
            ph = rng.uniform(0.21, 2.77)
            lines.append(f"{t} rxy {q} {th:.15f} {ph:.15f}")
            t += 1
        for parity in [0, 1]:
            for q in range(parity, n - 1, 2):
                alpha = rng.uniform(0.27, 2.63)
                lines.append(f"{t} cp {q} {q+1} {alpha:.15f}")
                t += 1
                rz_a = rng.uniform(-1.7, 1.7)
                lines.append(f"{t} rz {q+1} {rz_a:.15f}")
                t += 1
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", newline="\n")


def write_gate_probe(path, n, kind, k, q):
    # Store 64 complex doubles as 128 exact decimal/hex-float doubles so both FP32 and FP64 can load cleanly!
    vals = []
    for r in range(8):
        for c in range(8):
            angle = 2.0 * math.pi * (r % k) * (c % k) / k + 0.137 * (r + 1) + 0.219 * (c + 1)
            if r // k == c // k:
                vals += [math.cos(angle) / math.sqrt(k), math.sin(angle) / math.sqrt(k)]
            else:
                vals += [0.0, 0.0]
    lines = [
        f"S84GATEv1 {n} 3 {len(q)} " + " ".join(map(str, q)),
        " ".join(f"{v:.17g}" for v in vals),
    ]
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", newline="\n")
    mbits32 = [struct.unpack("<I", struct.pack("<f", float(v)))[0] for v in vals]
    return mbits32


def main():
    gen = ROOT / "generated"
    bun = ROOT / "bundle"
    data = bun / "data"
    if bun.exists():
        shutil.rmtree(bun)
    gen.mkdir(parents=True, exist_ok=True)
    data.mkdir(parents=True, exist_ok=True)

    for tbl in ["strong.table", "novel.table"]:
        shutil.copy2(R11 / "analysis/training-k230-p09" / tbl, data / tbl)

    reg = ClassRegistry()

    # 1. Register gate probes (so exact 137-class catalog matches S83 100%)
    fp64_gate_cases = []
    vlen_gate_cases = []
    for n in [12, 20]:
        for kind, k in [("block4", 4), ("block2", 2), ("diagonal", 1)]:
            for q in [[0, 1, 2], [0, 2, 4], [3, 4, 6]]:
                rel_gate = f"data/gate/gate_{kind}_n{n}_q{''.join(map(str, q))}.s84gate"
                mbits32 = write_gate_probe(bun / rel_gate, n, kind, k, q)
                cid = reg.classify(q, mbits32)
                assert cid >= 0
                if n == 20 and q in ([0, 2, 4], [3, 4, 6]):
                    fp64_gate_cases.append((f"gate_{kind}_n{n}_q{''.join(map(str, q))}", n, "NONE", rel_gate, 3))

    for kind, k in [("block4", 4), ("block2", 2), ("diagonal", 1)]:
        for q in [[0, 1, 2], [2, 3, 4], [3, 4, 5], [4, 5, 6]]:
            rel_gate = f"data/gate_vlen/vgate_{kind}_n16_q{''.join(map(str, q))}.s84gate"
            mbits32 = write_gate_probe(bun / rel_gate, 16, kind, k, q)
            reg.classify(q, mbits32)
            vlen_gate_cases.append((f"vgate_{kind}_n16_q{''.join(map(str, q))}", 16, "NONE", rel_gate, 3))

    # 2. Register exact 137 classes from all 59 main-study circuits (14 public + 45 constructed)
    r16_gen = R16 / "generated/confirmation-a01/k230"
    pub_dirs = sorted((r16_gen / "public").iterdir())
    fresh_all_dirs = sorted((r16_gen / "fresh").iterdir())
    assert len(pub_dirs) == 14 and len(fresh_all_dirs) == 45
    fresh_s1_dirs = [x for x in fresh_all_dirs if x.name.endswith("202609210101")]
    assert len(fresh_s1_dirs) == 9

    pub_cases = []
    fresh_s1_cases = []
    for coh, dirs in [("public", pub_dirs), ("fresh", fresh_s1_dirs)]:
        for d in dirs:
            full_id = d.name
            rel_qsim = f"data/{coh}/{full_id}/input.qsim"
            (bun / rel_qsim).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(d / "input.qsim", bun / rel_qsim)
            n, fusion, gates = read_r12_program_with_ids(d / "f3.program")
            for g in gates:
                reg.classify(g["targets"], g["matrix_bits"])
            entry = (full_id, n, rel_qsim, "NONE", 3)
            if coh == "public":
                pub_cases.append(entry)
            else:
                fresh_s1_cases.append(entry)

    for d in fresh_all_dirs:
        if not d.name.endswith("202609210101"):
            _, _, gates = read_r12_program_with_ids(d / "f3.program")
            for g in gates:
                reg.classify(g["targets"], g["matrix_bits"])

    assert len(reg.classes) == 137, f"Expected 137 exact classes, got {len(reg.classes)}"

    # 3. Generate 6 unseen continuous-angle / fermionic circuits (never seen by reg!)
    unseen_cases = []
    for n, layers, seed in [(12, 5, 2026112201), (16, 4, 2026112202), (18, 3, 2026112203)]:
        cid = f"unseen_fsim_hubbard_n{n}"
        rel_qsim = f"data/unseen/{cid}/input.qsim"
        generate_unseen_fsim_qsim(bun / rel_qsim, n, layers, seed)
        unseen_cases.append((cid, n, rel_qsim, "NONE", 3))
    for n, layers, seed in [(12, 6, 2026112211), (16, 5, 2026112212), (18, 4, 2026112213)]:
        cid = f"unseen_rxy_cp_n{n}"
        rel_qsim = f"data/unseen/{cid}/input.qsim"
        generate_unseen_rxy_cp_qsim(bun / rel_qsim, n, layers, seed)
        unseen_cases.append((cid, n, rel_qsim, "NONE", 3))

    # 4. Emit Exact 137-class FP32 & FP64 assembly files
    asm_exact32 = [".text", ".option push", ".option arch, +v"]
    asm_exact64 = [".text", ".option push", ".option arch, +v"]
    hdr_decls = []
    exact32_rows = []
    exact64_rows = []

    for c in reg.classes:
        cid = c["class_id"]
        cm = c["cert_lmul"]
        d = 1 << c["h"]
        cs = c["components"]
        fl = c["flags"]

        # FP32 exact
        b_v1, n_v1 = emit_indexed_kernel(cid, c, 1, "v1")
        b_v2, n_v2 = emit_indexed_kernel(cid, c, cm, "v2")
        b_u1, n_u1 = emit_unit_kernel(cid, c, 1)
        b_u2, n_u2 = emit_unit_kernel(cid, c, 2)
        asm_exact32 += [b_v1, b_v2, b_u1, b_u2]
        for nm in [n_v1, n_v2, n_u1, n_u2]:
            hdr_decls.append(f'extern "C" void {nm}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        if cm == 4:
            b_u4, n_u4 = emit_unit_kernel(cid, c, 4)
            asm_exact32.append(b_u4)
            hdr_decls.append(f'extern "C" void {n_u4}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        else:
            n_u4 = "nullptr"
        exact32_rows.append(f"{{{n_v1}, {n_v2}, {n_u1}, {n_u2}, {n_u4}}},")

        # FP64 exact
        n64_v1 = f"s84_f64_c{cid}_v1"
        n64_v2 = f"s84_f64_c{cid}_v2"
        n64_u1 = f"s84_f64_c{cid}_u1"
        n64_u2 = f"s84_f64_c{cid}_u2"
        asm_exact64 += [
            emit_generic_fp64_indexed(n64_v1, d, cs, fl, 1),
            emit_generic_fp64_indexed(n64_v2, d, cs, fl, cm),
            emit_generic_fp64_unit(n64_u1, d, cs, fl, 1),
            emit_generic_fp64_unit(n64_u2, d, cs, fl, 2),
        ]
        for nm in [n64_v1, n64_v2, n64_u1, n64_u2]:
            hdr_decls.append(f'extern "C" void {nm}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        if cm == 4:
            n64_u4 = f"s84_f64_c{cid}_u4"
            asm_exact64.append(emit_generic_fp64_unit(n64_u4, d, cs, fl, 4))
            hdr_decls.append(f'extern "C" void {n64_u4}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        else:
            n64_u4 = "nullptr"
        exact64_rows.append(f"{{{n64_v1}, {n64_v2}, {n64_u1}, {n64_u2}, {n64_u4}}},")

    asm_exact32.append(".option pop")
    asm_exact64.append(".option pop")
    (gen / "s84_exact_fp32.S").write_text("\n".join(asm_exact32) + "\n", newline="\n")
    (gen / "s84_exact_fp64.S").write_text("\n".join(asm_exact64) + "\n", newline="\n")

    # 5. Emit Exhaustive 21-Partition Universal Library (s84_univ_fp32.S and s84_univ_fp64.S)
    disc_parts = [p for p in enumerate_partitions(8) if len(p) >= 2]
    assert len(disc_parts) == 21, f"Expected 21 disconnected partitions of 8, got {len(disc_parts)}"

    asm_univ32 = [".text", ".option push", ".option arch, +v"]
    asm_univ64 = [".text", ".option push", ".option arch, +v"]
    univ32_rows = []
    univ64_rows = []
    univ_meta = []

    for uid, parts in enumerate(disc_parts):
        cs = []
        cur = 0
        for s in parts:
            cs.append(list(range(cur, cur + s)))
            cur += s
        assert cur == 8
        comp_of = {}
        for ci, comp in enumerate(cs):
            for v in comp:
                comp_of[v] = ci
        fl_chars = []
        for r in range(8):
            for c in range(8):
                fl_chars.append("XX" if comp_of[r] == comp_of[c] else "00")
        fl = "".join(fl_chars)
        k = parts[0]
        cm = cert_lmul_for_k(k)
        univ_meta.append({"univ_id": uid, "partition": list(parts), "max_k": k, "cert_lmul": cm, "fmas_per_group": sum(s * s for s in parts)})

        u32_v1 = f"s84_u32_p{uid}_v1"
        u32_v2 = f"s84_u32_p{uid}_v2"
        u32_u1 = f"s84_u32_p{uid}_u1"
        u32_u2 = f"s84_u32_p{uid}_u2"
        asm_univ32 += [
            emit_generic_fp32_indexed(u32_v1, 8, cs, fl, 1),
            emit_generic_fp32_indexed(u32_v2, 8, cs, fl, cm),
            emit_generic_fp32_unit(u32_u1, 8, cs, fl, 1),
            emit_generic_fp32_unit(u32_u2, 8, cs, fl, 2),
        ]
        for nm in [u32_v1, u32_v2, u32_u1, u32_u2]:
            hdr_decls.append(f'extern "C" void {nm}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        if cm == 4:
            u32_u4 = f"s84_u32_p{uid}_u4"
            asm_univ32.append(emit_generic_fp32_unit(u32_u4, 8, cs, fl, 4))
            hdr_decls.append(f'extern "C" void {u32_u4}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        else:
            u32_u4 = "nullptr"
        univ32_rows.append(f"{{{u32_v1}, {u32_v2}, {u32_u1}, {u32_u2}, {u32_u4}}},")

        u64_v1 = f"s84_u64_p{uid}_v1"
        u64_v2 = f"s84_u64_p{uid}_v2"
        u64_u1 = f"s84_u64_p{uid}_u1"
        u64_u2 = f"s84_u64_p{uid}_u2"
        asm_univ64 += [
            emit_generic_fp64_indexed(u64_v1, 8, cs, fl, 1),
            emit_generic_fp64_indexed(u64_v2, 8, cs, fl, cm),
            emit_generic_fp64_unit(u64_u1, 8, cs, fl, 1),
            emit_generic_fp64_unit(u64_u2, 8, cs, fl, 2),
        ]
        for nm in [u64_v1, u64_v2, u64_u1, u64_u2]:
            hdr_decls.append(f'extern "C" void {nm}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        if cm == 4:
            u64_u4 = f"s84_u64_p{uid}_u4"
            asm_univ64.append(emit_generic_fp64_unit(u64_u4, 8, cs, fl, 4))
            hdr_decls.append(f'extern "C" void {u64_u4}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        else:
            u64_u4 = "nullptr"
        univ64_rows.append(f"{{{u64_v1}, {u64_v2}, {u64_u1}, {u64_u2}, {u64_u4}}},")

    asm_univ32.append(".option pop")
    asm_univ64.append(".option pop")
    (gen / "s84_univ_fp32.S").write_text("\n".join(asm_univ32) + "\n", newline="\n")
    (gen / "s84_univ_fp64.S").write_text("\n".join(asm_univ64) + "\n", newline="\n")

    # 6. Emit shared dense VLA RVV FP32 & FP64 kernels for h=1 (d=2), h=2 (d=4), and connected h=3 (d=8, k=8)
    asm_dense64 = [".text", ".option push", ".option arch, +v"]
    for h, d, lm_wide, lm_unit in [(1, 2, 4, 4), (2, 4, 2, 2), (3, 8, 1, 1)]:
        cs = [list(range(d))]
        fl = "X" * (2 * d * d)
        nm32_v = f"s84_dense32_h{h}_v"
        nm32_u = f"s84_dense32_h{h}_u"
        asm_dense64.append(emit_generic_fp32_indexed(nm32_v, d, cs, fl, lm_wide))
        asm_dense64.append(emit_generic_fp32_unit(nm32_u, d, cs, fl, lm_unit))
        hdr_decls.append(f'extern "C" void {nm32_v}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        hdr_decls.append(f'extern "C" void {nm32_u}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')

        nm_v = f"s84_dense64_h{h}_v"
        nm_u = f"s84_dense64_h{h}_u"
        asm_dense64.append(emit_generic_fp64_indexed(nm_v, d, cs, fl, lm_wide))
        asm_dense64.append(emit_generic_fp64_unit(nm_u, d, cs, fl, lm_unit))
        hdr_decls.append(f'extern "C" void {nm_v}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        hdr_decls.append(f'extern "C" void {nm_u}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
    asm_dense64.append(".option pop")
    (gen / "s84_dense_fp64.S").write_text("\n".join(asm_dense64) + "\n", newline="\n")

    # 7. Emit generated/s84_kernels.h
    part_key_strs = [",".join(map(str, m["partition"])) for m in univ_meta]
    hdr = [
        "#pragma once",
        "#include <algorithm>",
        "#include <cmath>",
        "#include <cstddef>",
        "#include <cstdint>",
        "#include <cstring>",
        "#include <stdexcept>",
        "#include <string>",
        "#include <unordered_map>",
        "#include <vector>",
        "using S84Kernel32 = void(*)(float* const*, size_t, const float*, const unsigned*, size_t, size_t);",
        "using S84Kernel64 = void(*)(double* const*, size_t, const double*, const unsigned*, size_t, size_t);",
        "static inline unsigned S84VlenBytes() { unsigned long b = 0; asm volatile(\"csrr %0, vlenb\" : \"=r\"(b)); return unsigned(b); }",
    ] + hdr_decls

    hdr.append(f"static constexpr int S84NumExactClasses = {len(reg.classes)};")
    hdr.append(f"static constexpr int S84NumUnivParts = {len(univ_meta)};")
    hdr.append("static unsigned S84ExactCertLmul(int cls) { static const unsigned v[] = {" + ",".join(str(c["cert_lmul"]) for c in reg.classes) + "}; return v[cls]; }")
    hdr.append("static unsigned S84UnivCertLmul(int uid) { static const unsigned v[] = {" + ",".join(str(m["cert_lmul"]) for m in univ_meta) + "}; return v[uid]; }")

    hdr.append("static S84Kernel32 S84GetExact32(int cls, unsigned slot) { static const S84Kernel32 f[][5] = {")
    hdr += exact32_rows
    hdr.append('}; if (cls < 0 || cls >= S84NumExactClasses || slot >= 5 || !f[cls][slot]) throw std::runtime_error("s84 e32"); return f[cls][slot]; }')

    hdr.append("static S84Kernel64 S84GetExact64(int cls, unsigned slot) { static const S84Kernel64 f[][5] = {")
    hdr += exact64_rows
    hdr.append('}; if (cls < 0 || cls >= S84NumExactClasses || slot >= 5 || !f[cls][slot]) throw std::runtime_error("s84 e64"); return f[cls][slot]; }')

    hdr.append("static S84Kernel32 S84GetUniv32(int uid, unsigned slot) { static const S84Kernel32 f[][5] = {")
    hdr += univ32_rows
    hdr.append('}; if (uid < 0 || uid >= S84NumUnivParts || slot >= 5 || !f[uid][slot]) throw std::runtime_error("s84 u32"); return f[uid][slot]; }')

    hdr.append("static S84Kernel64 S84GetUniv64(int uid, unsigned slot) { static const S84Kernel64 f[][5] = {")
    hdr += univ64_rows
    hdr.append('}; if (uid < 0 || uid >= S84NumUnivParts || slot >= 5 || !f[uid][slot]) throw std::runtime_error("s84 u64"); return f[uid][slot]; }')

    hdr.append("static const char* S84ExactFlags(int cls) { static const char* fl[] = {")
    hdr += ['"' + c["flags"] + '",' for c in reg.classes]
    hdr.append("}; return fl[cls]; }")

    hdr.append("""
static inline char S84Flag32(float x) {
  uint32_t u = 0;
  std::memcpy(&u, &x, 4);
  if ((u & 0x7fffffffU) == 0U) return '0';
  if (u == 0x3f800000U) return '+';
  if (u == 0xbf800000U) return '-';
  return 'X';
}

static inline char S84Flag64(double x) {
  uint64_t u = 0;
  std::memcpy(&u, &x, 8);
  if ((u & 0x7fffffffffffffffULL) == 0ULL) return '0';
  if (u == 0x3ff0000000000000ULL) return '+';
  if (u == 0xbff0000000000000ULL) return '-';
  return 'X';
}

static inline bool S84IsNonZero(float x) {
  uint32_t u = 0;
  std::memcpy(&u, &x, 4);
  return (u & 0x7fffffffU) != 0U;
}

static inline bool S84IsNonZero(double x) {
  uint64_t u = 0;
  std::memcpy(&u, &x, 8);
  return (u & 0x7fffffffffffffffULL) != 0ULL;
}

static const std::unordered_map<std::string, int>& S84ExactMap() {
  static const std::unordered_map<std::string, int> mp = []() {
    std::unordered_map<std::string, int> m;
    for (int i = 0; i < S84NumExactClasses; ++i) m.emplace(S84ExactFlags(i), i);
    return m;
  }();
  return mp;
}

static const std::unordered_map<std::string, int>& S84UnivPartMap() {
  static const std::unordered_map<std::string, int> mp = {
""")
    for uid, ks in enumerate(part_key_strs):
        hdr.append(f'    {{"{ks}", {uid}}},')
    hdr.append("""  };
  return mp;
}

template <typename FP>
static int S84ClassifyExact(const std::vector<unsigned>& q, const std::vector<FP>& m) {
  const unsigned h = unsigned(q.size());
  if (h != 3 && h != 4) return -1;
  const unsigned d = 1u << h;
  uint32_t adj[16] = {};
  for (unsigned r = 0; r < d; ++r) {
    adj[r] |= (1u << r);
    for (unsigned c = 0; c < d; ++c) {
      if (S84IsNonZero(m[2 * (r * d + c)]) || S84IsNonZero(m[2 * (r * d + c) + 1])) {
        adj[r] |= (1u << c);
        adj[c] |= (1u << r);
      }
    }
  }
  uint32_t seen = 0;
  unsigned num_comp = 0, max_k = 0;
  for (unsigned s = 0; s < d; ++s) {
    if (seen & (1u << s)) continue;
    ++num_comp;
    uint32_t comp = 0, frontier = (1u << s);
    while (frontier) {
      unsigned u = __builtin_ctz(frontier);
      frontier &= frontier - 1;
      if (comp & (1u << u)) continue;
      comp |= (1u << u);
      frontier |= adj[u] & ~comp;
    }
    seen |= comp;
    unsigned k = __builtin_popcount(comp);
    if (k > max_k) max_k = k;
  }
  if (num_comp <= 1) return -1;
  unsigned max_lmul = 0;
  for (unsigned lm : {1u, 2u, 4u}) {
    if ((2 * max_k + 3) * lm <= 32 && 2 * lm <= 8) max_lmul = lm;
  }
  if (!(h == 3 || (h == 4 && max_lmul > 1))) return -1;
  std::string key(m.size(), '0');
  if constexpr (sizeof(FP) == 4) {
    for (size_t j = 0; j < m.size(); ++j) key[j] = S84Flag32(m[j]);
  } else {
    for (size_t j = 0; j < m.size(); ++j) key[j] = S84Flag64(m[j]);
  }
  const auto& mp = S84ExactMap();
  auto it = mp.find(key);
  return (it == mp.end()) ? -1 : it->second;
}

template <typename FP>
static int S84PrepareUniv3Q(const std::vector<unsigned>& q, const std::vector<FP>& m,
                            uint8_t perm_out[8], std::vector<FP>& perm_mat_out) {
  if (q.size() != 3) return -1;
  uint32_t adj[8] = {};
  for (unsigned r = 0; r < 8; ++r) {
    adj[r] |= (1u << r);
    for (unsigned c = 0; c < 8; ++c) {
      if (S84IsNonZero(m[2 * (r * 8 + c)]) || S84IsNonZero(m[2 * (r * 8 + c) + 1])) {
        adj[r] |= (1u << c);
        adj[c] |= (1u << r);
      }
    }
  }
  uint32_t seen = 0;
  std::vector<std::vector<uint8_t>> comps;
  for (unsigned s = 0; s < 8; ++s) {
    if (seen & (1u << s)) continue;
    uint32_t comp = 0, frontier = (1u << s);
    while (frontier) {
      unsigned u = __builtin_ctz(frontier);
      frontier &= frontier - 1;
      if (comp & (1u << u)) continue;
      comp |= (1u << u);
      frontier |= adj[u] & ~comp;
    }
    seen |= comp;
    std::vector<uint8_t> verts;
    for (unsigned v = 0; v < 8; ++v) {
      if (comp & (1u << v)) verts.push_back(uint8_t(v));
    }
    comps.push_back(std::move(verts));
  }
  if (comps.size() <= 1) return -1;
  std::stable_sort(comps.begin(), comps.end(),
                   [](const std::vector<uint8_t>& a, const std::vector<uint8_t>& b) {
                     return a.size() > b.size();
                   });
  std::string pkey;
  unsigned pos = 0;
  for (size_t ci = 0; ci < comps.size(); ++ci) {
    if (ci) pkey.push_back(',');
    pkey += std::to_string(comps[ci].size());
    for (uint8_t v : comps[ci]) perm_out[pos++] = v;
  }
  const auto& mp = S84UnivPartMap();
  auto it = mp.find(pkey);
  if (it == mp.end()) throw std::runtime_error("missing canonical partition: " + pkey);
  perm_mat_out.assign(128, FP(0));
  for (unsigned u = 0; u < 8; ++u) {
    for (unsigned v = 0; v < 8; ++v) {
      perm_mat_out[2 * (u * 8 + v)] = m[2 * (perm_out[u] * 8 + perm_out[v])];
      perm_mat_out[2 * (u * 8 + v) + 1] = m[2 * (perm_out[u] * 8 + perm_out[v]) + 1];
    }
  }
  return it->second;
}
""")
    (gen / "s84_kernels.h").write_text("\n".join(hdr) + "\n", newline="\n")

    # 8. Write benchmark plans
    def write_plan(plan_path, magic, case_pair_list, blocks, warmups):
        lines = [f"{magic} {len(case_pair_list)} {blocks} {warmups}"]
        for (case_id, n, qsim_rel, gate_rel, fusion), pairs in case_pair_list:
            lines.append(f"CASE {case_id} {n} {fusion} {qsim_rel} {gate_rel} {len(pairs)}")
            for pid, (l, r) in enumerate(pairs):
                lines.append(f"PAIR {pid} {l} {r}")
        plan_path.write_text("\n".join(lines) + "\n", newline="\n")

    # FP32 Mode IDs:
    # 0: segq
    # 1: component_m1
    # 2: corvq_137_only
    # 3: corvq_univ
    # 4: corvq_span_safe
    # 5: corvq_span_safe_sham
    # 6: qsim_basic_f3 (GCC 15 -O3 -march=rv64gcv)
    # 7: qsim_basic_f1 (GCC 15 -O3 -march=rv64gcv unfused)
    pub_fp32_pairs = [(4, 5), (1, 3), (1, 4), (3, 4), (6, 4), (7, 4)]
    fresh_fp32_pairs = [(4, 5), (1, 3), (1, 4), (3, 4), (6, 4)]
    unseen_fp32_pairs = [(4, 5), (2, 4), (1, 3), (1, 4), (6, 4)]

    fp32_k230_list = (
        [(c, pub_fp32_pairs) for c in pub_cases]
        + [(c, fresh_fp32_pairs) for c in fresh_s1_cases]
        + [(c, unseen_fp32_pairs) for c in unseen_cases]
    )
    write_plan(bun / "plan_fp32_univ_qsim.txt", "S84PLAN_FP32", fp32_k230_list, blocks=10, warmups=3)

    # FP64 Mode IDs:
    # 0: rvv_dense_fp64
    # 1: component_m1_fp64
    # 2: corvq_idx_fp64
    # 3: corvq_univ_fp64
    # 4: corvq_span_safe_fp64
    # 5: corvq_span_safe_fp64_sham
    # 6: qsim_basic_f3_fp64 (GCC 15 -O3 -march=rv64gcv)
    gate_fp64_pairs = [(4, 5), (1, 2), (1, 4), (6, 4)]
    circ_fp64_pairs = [(4, 5), (1, 2), (1, 3), (1, 4), (6, 4)]
    fp64_k230_list = (
        [(c, gate_fp64_pairs) for c in fp64_gate_cases]
        + [(c, circ_fp64_pairs) for c in pub_cases]
        + [(c, circ_fp64_pairs) for c in fresh_s1_cases]
    )
    write_plan(bun / "plan_fp64_all.txt", "S84PLAN_FP64", fp64_k230_list, blocks=10, warmups=3)

    # Multi-VLEN QEMU sweep plans (blocks=1, warmups=0 for deterministic instruction count across VLEN=128,256,512)
    vlen_fp32_pairs = [(1, 4), (3, 4), (6, 4)]
    vlen_fp32_list = (
        [(c, [(1, 4), (3, 4)]) for c in vlen_gate_cases]
        + [(c, vlen_fp32_pairs) for c in pub_cases]
        + [(c, vlen_fp32_pairs) for c in fresh_s1_cases]
        + [(c, [(2, 4), (1, 4), (6, 4)]) for c in unseen_cases]
    )
    write_plan(bun / "plan_vlen_fp32.txt", "S84PLAN_FP32", vlen_fp32_list, blocks=1, warmups=0)

    vlen_fp64_list = (
        [(c, [(1, 2), (1, 4)]) for c in fp64_gate_cases]
        + [(c, [(1, 2), (1, 3), (1, 4), (6, 4)]) for c in pub_cases]
        + [(c, [(1, 2), (1, 3), (1, 4), (6, 4)]) for c in fresh_s1_cases]
    )
    write_plan(bun / "plan_vlen_fp64.txt", "S84PLAN_FP64", vlen_fp64_list, blocks=1, warmups=0)

    summary = {
        "exact_classes_count": len(reg.classes),
        "universal_partitions_count": len(univ_meta),
        "universal_partitions": univ_meta,
        "fp32_k230_cases": len(fp32_k230_list),
        "fp64_k230_cases": len(fp64_k230_list),
        "unseen_cases": [c[0] for c in unseen_cases],
        "fp64_gate_cases": [c[0] for c in fp64_gate_cases],
        "vlen_gate_cases": [c[0] for c in vlen_gate_cases],
    }
    (gen / "PREPARE_SUMMARY.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps({k: v for k, v in summary.items() if k != "universal_partitions"}, indent=2))


if __name__ == "__main__":
    main()
