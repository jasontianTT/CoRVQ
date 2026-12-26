// Opt1: eight interleaved complex streams, row-major complex 8x8 matrix.
// All eight input vectors are loaded before any in-place output is stored.
// a0 = float* const streams[8], a1 = complex count, a2 = matrix[128].
// Caller guarantees disjoint streams and contiguous target-free chunks.
    .text
    .option push
    .option arch, +v
    .align 2

    .macro OPT1_TERM real, imag, offset, first=0
    flw ft0, \offset(a2)
    flw ft1, (\offset+4)(a2)
    .if \first
    vfmul.vf v16, \real, ft0
    vfmul.vf v17, \real, ft1
    .else
    vfmacc.vf v16, ft0, \real
    vfmacc.vf v17, ft1, \real
    .endif
    vfnmsac.vf v16, ft1, \imag
    vfmacc.vf v17, ft0, \imag
    .endm

    .macro OPT1_ROW ptr, offset
    OPT1_TERM v0, v1, (\offset+0), 1
    OPT1_TERM v2, v3, (\offset+8)
    OPT1_TERM v4, v5, (\offset+16)
    OPT1_TERM v6, v7, (\offset+24)
    OPT1_TERM v8, v9, (\offset+32)
    OPT1_TERM v10, v11, (\offset+40)
    OPT1_TERM v12, v13, (\offset+48)
    OPT1_TERM v14, v15, (\offset+56)
    vsseg2e32.v v16, (\ptr)
    .endm

    .globl pt_segq_opt1_apply8_f32_rvv_asm
    .type pt_segq_opt1_apply8_f32_rvv_asm, @function
pt_segq_opt1_apply8_f32_rvv_asm:
    beqz a1, .Lopt1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
.Lopt1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vlseg2e32.v v0, (t3)
    vlseg2e32.v v2, (t4)
    vlseg2e32.v v4, (t5)
    vlseg2e32.v v6, (t6)
    vlseg2e32.v v8, (a3)
    vlseg2e32.v v10, (a4)
    vlseg2e32.v v12, (a5)
    vlseg2e32.v v14, (a6)
    OPT1_ROW t3, 0
    OPT1_ROW t4, 64
    OPT1_ROW t5, 128
    OPT1_ROW t6, 192
    OPT1_ROW a3, 256
    OPT1_ROW a4, 320
    OPT1_ROW a5, 384
    OPT1_ROW a6, 448
    slli t1, t0, 3
    add t3, t3, t1
    add t4, t4, t1
    add t5, t5, t1
    add t6, t6, t1
    add a3, a3, t1
    add a4, a4, t1
    add a5, a5, t1
    add a6, a6, t1
    sub a1, a1, t0
    bnez a1, .Lopt1_chunk
.Lopt1_return:
    ret
    .size pt_segq_opt1_apply8_f32_rvv_asm, .-pt_segq_opt1_apply8_f32_rvv_asm
    .purgem OPT1_ROW
    .purgem OPT1_TERM
    .option pop
    .section .note.GNU-stack,"",@progbits
