"""Classify frozen matrices and emit the indexed and unit-stride kernels."""
import struct


def components(bits):
    d = int((len(bits) // 2) ** 0.5)
    parent = list(range(d))

    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i

    for i in range(d):
        for j in range(d):
            k = 2 * (i * d + j)
            if (bits[k] | bits[k+1]) & 0x7fffffff:
                parent[root(i)] = root(j)
    return [[i for i in range(d) if root(i) == r] for r in sorted({root(i) for i in range(d)})]


def flag(u):
    x, = struct.unpack("<f", struct.pack("<I", u))
    return "0" if x == 0 else "+" if x == 1 else "-" if x == -1 else "X"


def emit_indexed_kernel(cls_id, op, lm, suffix):
    d = 1 << len(op["targets"])
    cs = components(op["matrix_bits"])
    k = max(map(len, cs))
    assert (2 * k + 3) * lm <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    idx = out + 2 * lm
    name = f"s81_c{cls_id}_{suffix}"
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
                    f = flag(op["matrix_bits"][2 * (row * d + col) + imag])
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
                        rins = "vfadd" if plus else "vfsub"
                        iins = "vfadd" if plus else "vfsub"
                        if not imag:
                            a += [
                                f"{rins}.vv v{out}, v{out}, v{vr}",
                                f"{iins}.vv v{out+lm}, v{out+lm}, v{vi}",
                            ]
                        else:
                            a += [
                                f'{"vfsub" if plus else "vfadd"}.vv v{out}, v{out}, v{vi}',
                                f"{iins}.vv v{out+lm}, v{out+lm}, v{vr}",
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
    return "\n".join(a), name


def emit_unit_kernel(cls_id, op, lm):
    d = 1 << len(op["targets"])
    cs = components(op["matrix_bits"])
    k = max(map(len, cs))
    assert (2 * k + 2) * lm <= 32 and 2 * lm <= 8
    out = 2 * k * lm
    name = f"s81_c{cls_id}_u{lm}"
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
                    f = flag(op["matrix_bits"][2 * (row * d + col) + imag])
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
                        rins = "vfadd" if plus else "vfsub"
                        iins = "vfadd" if plus else "vfsub"
                        if not imag:
                            a += [
                                f"{rins}.vv v{out}, v{out}, v{vr}",
                                f"{iins}.vv v{out+lm}, v{out+lm}, v{vi}",
                            ]
                        else:
                            a += [
                                f'{"vfsub" if plus else "vfadd"}.vv v{out}, v{out}, v{vi}',
                                f"{iins}.vv v{out+lm}, v{out+lm}, v{vr}",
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
    return "\n".join(a), name


class ClassRegistry:
    def __init__(self):
        self.classes = []
        self.key_to_id = {}

    def classify(self, targets, matrix_bits):
        h = len(targets)
        cs = components(matrix_bits)
        k = max(map(len, cs))
        legal = [m for m in [1, 2, 4] if (2 * k + 3) * m <= 32 and 2 * m <= 8]
        old = h == 3 and len(cs) > 1
        extra = h == 4 and len(cs) > 1 and bool(legal) and max(legal) > 1
        eligible = bool(old or extra)
        if not eligible:
            return -1
        key = "".join(map(flag, matrix_bits))
        if key not in self.key_to_id:
            cid = len(self.classes)
            self.key_to_id[key] = cid
            self.classes.append(
                {
                    "class_id": cid,
                    "h": h,
                    "k": k,
                    "cert_lmul": max(legal),
                    "components": cs,
                    "flags": key,
                    "targets": list(targets),
                    "matrix_bits": list(matrix_bits),
                }
            )
        return self.key_to_id[key]
