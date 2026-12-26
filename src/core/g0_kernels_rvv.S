    .text
    .align 2

    .globl pt_segq_segment_apply_f32_rvv_asm
    .type pt_segq_segment_apply_f32_rvv_asm, @function
pt_segq_segment_apply_f32_rvv_asm:
    beqz a2, .Lsegment_invalid
    beqz a4, .Lsegment_invalid

    flw ft0, 0(a3)
    flw ft1, 4(a3)
    flw ft2, 8(a3)
    flw ft3, 12(a3)
    flw ft4, 16(a3)
    flw ft5, 20(a3)
    flw ft6, 24(a3)
    flw ft7, 28(a3)

    mv t3, a0
    mv t4, a1
    mv t5, a2
    mv t6, a4
.Lsegment_gate:
    mv a0, t3
    mv a1, t4
    mv a2, t5
.Lsegment_chunk:
    vsetvli t0, a2, e32, m1, ta, ma
    vlseg2e32.v v8, (a0)
    vlseg2e32.v v10, (a1)

    vfmul.vf v12, v8, ft0
    vfnmsac.vf v12, ft1, v9
    vfmacc.vf v12, ft2, v10
    vfnmsac.vf v12, ft3, v11

    vfmul.vf v13, v8, ft1
    vfmacc.vf v13, ft0, v9
    vfmacc.vf v13, ft3, v10
    vfmacc.vf v13, ft2, v11

    vfmul.vf v14, v8, ft4
    vfnmsac.vf v14, ft5, v9
    vfmacc.vf v14, ft6, v10
    vfnmsac.vf v14, ft7, v11

    vfmul.vf v15, v8, ft5
    vfmacc.vf v15, ft4, v9
    vfmacc.vf v15, ft7, v10
    vfmacc.vf v15, ft6, v11

    vsseg2e32.v v12, (a0)
    vsseg2e32.v v14, (a1)
    slli t1, t0, 3
    add a0, a0, t1
    add a1, a1, t1
    sub a2, a2, t0
    bnez a2, .Lsegment_chunk

    addi t6, t6, -1
    bnez t6, .Lsegment_gate
    li a0, 0
    ret
.Lsegment_invalid:
    li a0, -1
    ret
    .size pt_segq_segment_apply_f32_rvv_asm, .-pt_segq_segment_apply_f32_rvv_asm

    .align 2
    .globl pt_segq_blocked_apply_f32_rvv_asm
    .type pt_segq_blocked_apply_f32_rvv_asm, @function
pt_segq_blocked_apply_f32_rvv_asm:
    beqz a2, .Lblocked_invalid
    beqz a3, .Lblocked_invalid
    beqz a5, .Lblocked_invalid

    flw ft0, 0(a4)
    flw ft1, 4(a4)
    flw ft2, 8(a4)
    flw ft3, 12(a4)
    flw ft4, 16(a4)
    flw ft5, 20(a4)
    flw ft6, 24(a4)
    flw ft7, 28(a4)

    mv t3, a0
    mv t4, a1
    mv t5, a2
    mv t6, a5
    slli a6, a3, 2
    slli a7, a3, 3
.Lblocked_gate:
    mv a0, t3
    mv a1, t4
    mv a2, t5
.Lblocked_chunk:
    vsetvli t0, a2, e32, m1, ta, ma
    add t1, a0, a6
    add t2, a1, a6
    vle32.v v8, (a0)
    vle32.v v9, (t1)
    vle32.v v10, (a1)
    vle32.v v11, (t2)

    vfmul.vf v12, v8, ft0
    vfnmsac.vf v12, ft1, v9
    vfmacc.vf v12, ft2, v10
    vfnmsac.vf v12, ft3, v11

    vfmul.vf v13, v8, ft1
    vfmacc.vf v13, ft0, v9
    vfmacc.vf v13, ft3, v10
    vfmacc.vf v13, ft2, v11

    vfmul.vf v14, v8, ft4
    vfnmsac.vf v14, ft5, v9
    vfmacc.vf v14, ft6, v10
    vfnmsac.vf v14, ft7, v11

    vfmul.vf v15, v8, ft5
    vfmacc.vf v15, ft4, v9
    vfmacc.vf v15, ft7, v10
    vfmacc.vf v15, ft6, v11

    vse32.v v12, (a0)
    vse32.v v13, (t1)
    vse32.v v14, (a1)
    vse32.v v15, (t2)
    add a0, a0, a7
    add a1, a1, a7
    sub a2, a2, t0
    bnez a2, .Lblocked_chunk

    addi t6, t6, -1
    bnez t6, .Lblocked_gate
    li a0, 0
    ret
.Lblocked_invalid:
    li a0, -1
    ret
    .size pt_segq_blocked_apply_f32_rvv_asm, .-pt_segq_blocked_apply_f32_rvv_asm

    .section .note.GNU-stack,"",@progbits
