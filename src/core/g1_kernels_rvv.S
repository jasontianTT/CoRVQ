    .text
    .option push
    .option arch, +v

    .globl pt_segq_g1_vlmax_e32m1_rvv_asm
    .type pt_segq_g1_vlmax_e32m1_rvv_asm, @function
pt_segq_g1_vlmax_e32m1_rvv_asm:
    li t0, -1
    vsetvli a0, t0, e32, m1, ta, ma
    ret
    .size pt_segq_g1_vlmax_e32m1_rvv_asm, .-pt_segq_g1_vlmax_e32m1_rvv_asm

    .align 2
    .globl pt_segq_segment_apply4_f32_rvv_asm
    .type pt_segq_segment_apply4_f32_rvv_asm, @function
pt_segq_segment_apply4_f32_rvv_asm:
    beqz a4, .Lsegment4_invalid

    mv t3, a0
    mv t4, a1
    mv t5, a2
    mv t6, a3
.Lsegment4_chunk:
    vsetvli t0, a4, e32, m1, ta, ma
    vlseg2e32.v v8, (t3)
    vlseg2e32.v v10, (t4)
    vlseg2e32.v v12, (t5)
    vlseg2e32.v v14, (t6)

    flw ft0, 0(a5)
    flw ft1, 4(a5)
    flw ft2, 8(a5)
    flw ft3, 12(a5)
    flw ft4, 16(a5)
    flw ft5, 20(a5)
    flw ft6, 24(a5)
    flw ft7, 28(a5)
    vfmul.vf v16, v8, ft0
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v16, ft2, v10
    vfnmsac.vf v16, ft3, v11
    vfmacc.vf v16, ft4, v12
    vfnmsac.vf v16, ft5, v13
    vfmacc.vf v16, ft6, v14
    vfnmsac.vf v16, ft7, v15
    vfmul.vf v17, v8, ft1
    vfmacc.vf v17, ft0, v9
    vfmacc.vf v17, ft3, v10
    vfmacc.vf v17, ft2, v11
    vfmacc.vf v17, ft5, v12
    vfmacc.vf v17, ft4, v13
    vfmacc.vf v17, ft7, v14
    vfmacc.vf v17, ft6, v15
    vsseg2e32.v v16, (t3)

    flw ft0, 32(a5)
    flw ft1, 36(a5)
    flw ft2, 40(a5)
    flw ft3, 44(a5)
    flw ft4, 48(a5)
    flw ft5, 52(a5)
    flw ft6, 56(a5)
    flw ft7, 60(a5)
    vfmul.vf v16, v8, ft0
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v16, ft2, v10
    vfnmsac.vf v16, ft3, v11
    vfmacc.vf v16, ft4, v12
    vfnmsac.vf v16, ft5, v13
    vfmacc.vf v16, ft6, v14
    vfnmsac.vf v16, ft7, v15
    vfmul.vf v17, v8, ft1
    vfmacc.vf v17, ft0, v9
    vfmacc.vf v17, ft3, v10
    vfmacc.vf v17, ft2, v11
    vfmacc.vf v17, ft5, v12
    vfmacc.vf v17, ft4, v13
    vfmacc.vf v17, ft7, v14
    vfmacc.vf v17, ft6, v15
    vsseg2e32.v v16, (t4)

    flw ft0, 64(a5)
    flw ft1, 68(a5)
    flw ft2, 72(a5)
    flw ft3, 76(a5)
    flw ft4, 80(a5)
    flw ft5, 84(a5)
    flw ft6, 88(a5)
    flw ft7, 92(a5)
    vfmul.vf v16, v8, ft0
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v16, ft2, v10
    vfnmsac.vf v16, ft3, v11
    vfmacc.vf v16, ft4, v12
    vfnmsac.vf v16, ft5, v13
    vfmacc.vf v16, ft6, v14
    vfnmsac.vf v16, ft7, v15
    vfmul.vf v17, v8, ft1
    vfmacc.vf v17, ft0, v9
    vfmacc.vf v17, ft3, v10
    vfmacc.vf v17, ft2, v11
    vfmacc.vf v17, ft5, v12
    vfmacc.vf v17, ft4, v13
    vfmacc.vf v17, ft7, v14
    vfmacc.vf v17, ft6, v15
    vsseg2e32.v v16, (t5)

    flw ft0, 96(a5)
    flw ft1, 100(a5)
    flw ft2, 104(a5)
    flw ft3, 108(a5)
    flw ft4, 112(a5)
    flw ft5, 116(a5)
    flw ft6, 120(a5)
    flw ft7, 124(a5)
    vfmul.vf v16, v8, ft0
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v16, ft2, v10
    vfnmsac.vf v16, ft3, v11
    vfmacc.vf v16, ft4, v12
    vfnmsac.vf v16, ft5, v13
    vfmacc.vf v16, ft6, v14
    vfnmsac.vf v16, ft7, v15
    vfmul.vf v17, v8, ft1
    vfmacc.vf v17, ft0, v9
    vfmacc.vf v17, ft3, v10
    vfmacc.vf v17, ft2, v11
    vfmacc.vf v17, ft5, v12
    vfmacc.vf v17, ft4, v13
    vfmacc.vf v17, ft7, v14
    vfmacc.vf v17, ft6, v15
    vsseg2e32.v v16, (t6)

    slli t1, t0, 3
    add t3, t3, t1
    add t4, t4, t1
    add t5, t5, t1
    add t6, t6, t1
    sub a4, a4, t0
    bnez a4, .Lsegment4_chunk
    li a0, 0
    ret
.Lsegment4_invalid:
    li a0, -1
    ret
    .size pt_segq_segment_apply4_f32_rvv_asm, .-pt_segq_segment_apply4_f32_rvv_asm

    .option pop
