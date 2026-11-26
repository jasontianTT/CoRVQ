"""Generate S86-v2 universal 4-qubit wide-component library (CoRVQ-Univ4Q: all 64 partitions of 16 with k <= 4)
in both FP32 and FP64 VLA RVV 1.0 assembly, plus s86_univ4q.h."""
import json
import pathlib

V2_DIR = pathlib.Path(__file__).resolve().parent
GEN = V2_DIR / "generated"
GEN.mkdir(parents=True, exist_ok=True)


def enumerate_partitions(n, max_part):
    if n == 0:
        yield ()
        return
    for first in range(min(n, max_part), 0, -1):
        for rest in enumerate_partitions(n - first, first):
            yield (first,) + rest


def emit_u4_fp32_indexed(name, cs, lm):
    d = 16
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
                a += [
                    f"flw ft0, {off}(a2)",
                    f"vfmacc.vf v{out}, ft0, v{vr}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                    f"flw ft0, {off+4}(a2)",
                    f"vfnmsac.vf v{out}, ft0, v{vi}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vr}",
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


def emit_u4_fp32_unit(name, cs, lm):
    d = 16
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
                a += [
                    f"flw ft0, {off}(a2)",
                    f"vfmacc.vf v{out}, ft0, v{vr}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                    f"flw ft0, {off+4}(a2)",
                    f"vfnmsac.vf v{out}, ft0, v{vi}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vr}",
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


def emit_u4_fp64_indexed(name, cs, lm):
    d = 16
    k = max(map(len, cs))
    idx_regs = (lm + 1) // 2
    assert (2 * k + 2) * lm + idx_regs <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    idx = out + 2 * lm
    idx_emul = "mf2" if lm == 1 else (f"m{lm // 2}")
    a = [
        f".globl {name}",
        f".type {name}, @function",
        f"{name}:",
        f"beqz a1, .L{name}_ret",
        "mv a7, a3",
        "li t4, 2048",
        "add a6, a2, t4",
        f".L{name}_loop:",
        f"vsetvli t0, a1, e32, {idx_emul}, ta, ma",
        f"vle32.v v{idx}, (a7)",
        f"vsetvli zero, t0, e64, m{lm}, ta, ma",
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
                base_reg = "a2" if off < 2048 else "a6"
                roff = off if off < 2048 else (off - 2048)
                a += [
                    f"fld ft0, {roff}({base_reg})",
                    f"vfmacc.vf v{out}, ft0, v{vr}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                    f"fld ft0, {roff+8}({base_reg})",
                    f"vfnmsac.vf v{out}, ft0, v{vi}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vr}",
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


def emit_u4_fp64_unit(name, cs, lm):
    d = 16
    k = max(map(len, cs))
    assert (2 * k + 2) * lm <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    a = [
        f".globl {name}",
        f".type {name}, @function",
        f"{name}:",
        f"beqz a4, .L{name}_ret",
        "li t4, 2048",
        "add a6, a2, t4",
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
                base_reg = "a2" if off < 2048 else "a6"
                roff = off if off < 2048 else (off - 2048)
                a += [
                    f"fld ft0, {roff}({base_reg})",
                    f"vfmacc.vf v{out}, ft0, v{vr}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vi}",
                    f"fld ft0, {roff+8}({base_reg})",
                    f"vfnmsac.vf v{out}, ft0, v{vi}",
                    f"vfmacc.vf v{out+lm}, ft0, v{vr}",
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


def main():
    parts_list = list(enumerate_partitions(16, 4))
    assert len(parts_list) == 64, f"Expected 64 partitions, got {len(parts_list)}"

    asm32 = [".text", ".option push", ".option arch, +v"]
    asm64 = [".text", ".option push", ".option arch, +v"]
    decls = []
    rows32, rows64 = [], []
    meta = []

    for uid, parts in enumerate(parts_list):
        cs = []
        cur = 0
        for s in parts:
            cs.append(list(range(cur, cur + s)))
            cur += s
        assert cur == 16
        k = parts[0]
        cm = 4 if k <= 2 else 2
        meta.append({"uid4": uid, "partition": list(parts), "max_k": k, "cert_lmul": cm})

        f32_v1, f32_v2 = f"s86_u4_32_p{uid}_v1", f"s86_u4_32_p{uid}_v2"
        f32_u1, f32_u2 = f"s86_u4_32_p{uid}_u1", f"s86_u4_32_p{uid}_u2"
        asm32 += [
            emit_u4_fp32_indexed(f32_v1, cs, 1),
            emit_u4_fp32_indexed(f32_v2, cs, cm),
            emit_u4_fp32_unit(f32_u1, cs, 1),
            emit_u4_fp32_unit(f32_u2, cs, 2),
        ]
        for nm in [f32_v1, f32_v2, f32_u1, f32_u2]:
            decls.append(f'extern "C" void {nm}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        if cm == 4:
            f32_u4 = f"s86_u4_32_p{uid}_u4"
            asm32.append(emit_u4_fp32_unit(f32_u4, cs, 4))
            decls.append(f'extern "C" void {f32_u4}(float* const*, size_t, const float*, const unsigned*, size_t, size_t);')
        else:
            f32_u4 = "nullptr"
        rows32.append(f"{{{f32_v1}, {f32_v2}, {f32_u1}, {f32_u2}, {f32_u4}}},")

        f64_v1, f64_v2 = f"s86_u4_64_p{uid}_v1", f"s86_u4_64_p{uid}_v2"
        f64_u1, f64_u2 = f"s86_u4_64_p{uid}_u1", f"s86_u4_64_p{uid}_u2"
        asm64 += [
            emit_u4_fp64_indexed(f64_v1, cs, 1),
            emit_u4_fp64_indexed(f64_v2, cs, cm),
            emit_u4_fp64_unit(f64_u1, cs, 1),
            emit_u4_fp64_unit(f64_u2, cs, 2),
        ]
        for nm in [f64_v1, f64_v2, f64_u1, f64_u2]:
            decls.append(f'extern "C" void {nm}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        if cm == 4:
            f64_u4 = f"s86_u4_64_p{uid}_u4"
            asm64.append(emit_u4_fp64_unit(f64_u4, cs, 4))
            decls.append(f'extern "C" void {f64_u4}(double* const*, size_t, const double*, const unsigned*, size_t, size_t);')
        else:
            f64_u4 = "nullptr"
        rows64.append(f"{{{f64_v1}, {f64_v2}, {f64_u1}, {f64_u2}, {f64_u4}}},")

    asm32.append(".option pop")
    asm64.append(".option pop")
    (GEN / "s86_univ4q_fp32.S").write_text("\n".join(asm32) + "\n", newline="\n")
    (GEN / "s86_univ4q_fp64.S").write_text("\n".join(asm64) + "\n", newline="\n")

    map_entries = [f'    {{"{",".join(map(str, m["partition"]))}", {m["uid4"]}}},' for m in meta]
    hdr = [
        "#pragma once",
        '#include "s84_kernels.h"',
        *decls,
        f"static constexpr int S86NumUniv4Parts = {len(meta)};",
        "static unsigned S86Univ4CertLmul(int uid) { static const unsigned v[] = {" + ",".join(str(m["cert_lmul"]) for m in meta) + "}; return v[uid]; }",
        "static S84Kernel32 S86GetUniv4_32(int uid, unsigned slot) { static const S84Kernel32 f[][5] = {",
        *rows32,
        '}; if (uid < 0 || uid >= S86NumUniv4Parts || slot >= 5 || !f[uid][slot]) throw std::runtime_error("s86 u4_32"); return f[uid][slot]; }',
        "static S84Kernel64 S86GetUniv4_64(int uid, unsigned slot) { static const S84Kernel64 f[][5] = {",
        *rows64,
        '}; if (uid < 0 || uid >= S86NumUniv4Parts || slot >= 5 || !f[uid][slot]) throw std::runtime_error("s86 u4_64"); return f[uid][slot]; }',
        "static const std::unordered_map<std::string, int>& S86Univ4PartMap() {",
        "  static const std::unordered_map<std::string, int> mp = {",
        *map_entries,
        "  };",
        "  return mp;",
        "}",
        "template <typename FP>",
        "static int S86PrepareUniv4Q(const std::vector<unsigned>& q, const std::vector<FP>& m,",
        "                            uint8_t perm_out[16], std::vector<FP>& perm_mat_out) {",
        "  if (q.size() != 4) return -1;",
        "  uint32_t adj[16] = {};",
        "  for (unsigned r = 0; r < 16; ++r) {",
        "    adj[r] |= (1u << r);",
        "    for (unsigned c = 0; c < 16; ++c) {",
        "      if (S84IsNonZero(m[2 * (r * 16 + c)]) || S84IsNonZero(m[2 * (r * 16 + c) + 1])) {",
        "        adj[r] |= (1u << c);",
        "        adj[c] |= (1u << r);",
        "      }",
        "    }",
        "  }",
        "  uint32_t seen = 0;",
        "  std::vector<std::vector<uint8_t>> comps;",
        "  unsigned max_k = 0;",
        "  for (unsigned s = 0; s < 16; ++s) {",
        "    if (seen & (1u << s)) continue;",
        "    uint32_t comp = 0, frontier = (1u << s);",
        "    while (frontier) {",
        "      unsigned u = __builtin_ctz(frontier);",
        "      frontier &= frontier - 1;",
        "      if (comp & (1u << u)) continue;",
        "      comp |= (1u << u);",
        "      frontier |= adj[u] & ~comp;",
        "    }",
        "    seen |= comp;",
        "    std::vector<uint8_t> verts;",
        "    for (unsigned v = 0; v < 16; ++v) {",
        "      if (comp & (1u << v)) verts.push_back(uint8_t(v));",
        "    }",
        "    if (verts.size() > max_k) max_k = unsigned(verts.size());",
        "    comps.push_back(std::move(verts));",
        "  }",
        "  if (max_k > 4) return -1;",
        "  std::stable_sort(comps.begin(), comps.end(),",
        "                   [](const std::vector<uint8_t>& a, const std::vector<uint8_t>& b) {",
        "                     return a.size() > b.size();",
        "                   });",
        "  std::string pkey;",
        "  unsigned pos = 0;",
        "  for (size_t ci = 0; ci < comps.size(); ++ci) {",
        "    if (ci) pkey.push_back(',');",
        "    pkey += std::to_string(comps[ci].size());",
        "    for (uint8_t v : comps[ci]) perm_out[pos++] = v;",
        "  }",
        "  const auto& mp = S86Univ4PartMap();",
        "  auto it = mp.find(pkey);",
        "  if (it == mp.end()) return -1;",
        "  perm_mat_out.assign(512, FP(0));",
        "  for (unsigned u = 0; u < 16; ++u) {",
        "    for (unsigned v = 0; v < 16; ++v) {",
        "      perm_mat_out[2 * (u * 16 + v)] = m[2 * (perm_out[u] * 16 + perm_out[v])];",
        "      perm_mat_out[2 * (u * 16 + v) + 1] = m[2 * (perm_out[u] * 16 + perm_out[v]) + 1];",
        "    }",
        "  }",
        "  return it->second;",
        "}",
    ]
    (GEN / "s86_univ4q.h").write_text("\n".join(hdr) + "\n", newline="\n")
    (GEN / "UNIV4Q_META.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(f"Generated 64-partition CoRVQ-Univ4Q FP32 & FP64 assembly ({len(asm32)} / {len(asm64)} lines)!")


if __name__ == "__main__":
    main()
