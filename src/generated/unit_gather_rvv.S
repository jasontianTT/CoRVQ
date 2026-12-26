// Alternative access for R1 seg2/seg4 families only. No performance claim.
.text
.option push
.option arch, +v
.align 2

.globl pt_r3_unit_h1_p0
.type pt_r3_unit_h1_p0, @function
pt_r3_unit_h1_p0:
    beqz a1, .Lpt_r3_unit_h1_p0_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    vsetvli t2, zero, e32, m1, ta, ma
.Lpt_r3_unit_h1_p0_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    slli t1, t0, 1
    vsetvli zero, t0, e32, m2, ta, ma
    vid.v v26
    vsll.vi v26, v26, 1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t3)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v0, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v1, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t4)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v2, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v3, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vid.v v26
    vand.vi v28, v26, 1
    vmul.vx v28, v28, t2
    vsrl.vi v26, v26, 1
    vadd.vv v26, v26, v28
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t3)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t4)
    vsetvli zero, t0, e32, m1, ta, ma
    slli t1, t0, 3
    add t3, t3, t1
    add t4, t4, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r3_unit_h1_p0_chunk
.Lpt_r3_unit_h1_p0_return:
    ret
.size pt_r3_unit_h1_p0, .-pt_r3_unit_h1_p0

.globl pt_r3_unit_h1_p1
.type pt_r3_unit_h1_p1, @function
pt_r3_unit_h1_p1:
    beqz a1, .Lpt_r3_unit_h1_p1_return
    ld t3, 0(a0)
    vsetvli t2, zero, e32, m1, ta, ma
.Lpt_r3_unit_h1_p1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    slli t1, t0, 2
    vsetvli zero, t0, e32, m4, ta, ma
    vid.v v28
    vsll.vi v28, v28, 2
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t3)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v0, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v1, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v2, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v3, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vid.v v28
    vand.vi v20, v28, 3
    vmul.vx v20, v20, t2
    vsrl.vi v28, v28, 2
    vadd.vv v28, v28, v20
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t3)
    vsetvli zero, t0, e32, m1, ta, ma
    slli t1, t0, 4
    add t3, t3, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r3_unit_h1_p1_chunk
.Lpt_r3_unit_h1_p1_return:
    ret
.size pt_r3_unit_h1_p1, .-pt_r3_unit_h1_p1

.globl pt_r3_unit_h2_p0
.type pt_r3_unit_h2_p0, @function
pt_r3_unit_h2_p0:
    beqz a1, .Lpt_r3_unit_h2_p0_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    vsetvli t2, zero, e32, m1, ta, ma
.Lpt_r3_unit_h2_p0_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    slli t1, t0, 1
    vsetvli zero, t0, e32, m2, ta, ma
    vid.v v26
    vsll.vi v26, v26, 1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t3)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v0, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v1, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t4)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v2, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v3, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t5)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v4, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v5, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t6)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v6, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v7, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vid.v v26
    vand.vi v28, v26, 1
    vmul.vx v28, v28, t2
    vsrl.vi v26, v26, 1
    vadd.vv v26, v26, v28
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t3)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t4)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t5)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t6)
    vsetvli zero, t0, e32, m1, ta, ma
    slli t1, t0, 3
    add t3, t3, t1
    add t4, t4, t1
    add t5, t5, t1
    add t6, t6, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r3_unit_h2_p0_chunk
.Lpt_r3_unit_h2_p0_return:
    ret
.size pt_r3_unit_h2_p0, .-pt_r3_unit_h2_p0

.globl pt_r3_unit_h2_p1
.type pt_r3_unit_h2_p1, @function
pt_r3_unit_h2_p1:
    beqz a1, .Lpt_r3_unit_h2_p1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    vsetvli t2, zero, e32, m1, ta, ma
.Lpt_r3_unit_h2_p1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    slli t1, t0, 2
    vsetvli zero, t0, e32, m4, ta, ma
    vid.v v28
    vsll.vi v28, v28, 2
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t3)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v0, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v1, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v2, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v3, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t4)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v4, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v5, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v6, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v7, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vid.v v28
    vand.vi v20, v28, 3
    vmul.vx v20, v20, t2
    vsrl.vi v28, v28, 2
    vadd.vv v28, v28, v20
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v18, ft0, v4
    vfmacc.vf v19, ft1, v4
    vfnmsac.vf v18, ft1, v5
    vfmacc.vf v19, ft0, v5
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t3)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v18, ft0, v4
    vfmacc.vf v19, ft1, v4
    vfnmsac.vf v18, ft1, v5
    vfmacc.vf v19, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t4)
    vsetvli zero, t0, e32, m1, ta, ma
    slli t1, t0, 4
    add t3, t3, t1
    add t4, t4, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r3_unit_h2_p1_chunk
.Lpt_r3_unit_h2_p1_return:
    ret
.size pt_r3_unit_h2_p1, .-pt_r3_unit_h2_p1

.globl pt_r3_unit_h3_p0
.type pt_r3_unit_h3_p0, @function
pt_r3_unit_h3_p0:
    beqz a1, .Lpt_r3_unit_h3_p0_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
    vsetvli t2, zero, e32, m1, ta, ma
.Lpt_r3_unit_h3_p0_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    slli t1, t0, 1
    vsetvli zero, t0, e32, m2, ta, ma
    vid.v v26
    vsll.vi v26, v26, 1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t3)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v0, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v1, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t4)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v2, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v3, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t5)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v4, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v5, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (t6)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v6, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v7, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (a3)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v8, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v9, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (a4)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v10, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v11, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (a5)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v12, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v13, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vle32.v v24, (a6)
    vsetvli zero, t0, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vmv1r.v v14, v28
    vadd.vi v26, v26, 1
    vrgather.vv v28, v24, v26
    vmv1r.v v15, v28
    vadd.vi v26, v26, -1
    vsetvli zero, t1, e32, m2, ta, ma
    vid.v v26
    vand.vi v28, v26, 1
    vmul.vx v28, v28, t2
    vsrl.vi v26, v26, 1
    vadd.vv v26, v26, v28
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t3)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t4)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t5)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (t6)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 256(a2)
    flw ft1, 260(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 264(a2)
    flw ft1, 268(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 272(a2)
    flw ft1, 276(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 280(a2)
    flw ft1, 284(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 288(a2)
    flw ft1, 292(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 296(a2)
    flw ft1, 300(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 304(a2)
    flw ft1, 308(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 312(a2)
    flw ft1, 316(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (a3)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 320(a2)
    flw ft1, 324(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 328(a2)
    flw ft1, 332(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 336(a2)
    flw ft1, 340(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 344(a2)
    flw ft1, 348(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 352(a2)
    flw ft1, 356(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 360(a2)
    flw ft1, 364(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 368(a2)
    flw ft1, 372(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 376(a2)
    flw ft1, 380(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (a4)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (a5)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vsetvli zero, t1, e32, m2, ta, ma
    vrgather.vv v28, v24, v26
    vse32.v v28, (a6)
    vsetvli zero, t0, e32, m1, ta, ma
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
    bnez a1, .Lpt_r3_unit_h3_p0_chunk
.Lpt_r3_unit_h3_p0_return:
    ret
.size pt_r3_unit_h3_p0, .-pt_r3_unit_h3_p0

.globl pt_r3_unit_h3_p1
.type pt_r3_unit_h3_p1, @function
pt_r3_unit_h3_p1:
    beqz a1, .Lpt_r3_unit_h3_p1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    vsetvli t2, zero, e32, m1, ta, ma
.Lpt_r3_unit_h3_p1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    slli t1, t0, 2
    vsetvli zero, t0, e32, m4, ta, ma
    vid.v v28
    vsll.vi v28, v28, 2
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t3)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v0, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v1, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v2, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v3, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t4)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v4, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v5, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v6, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v7, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t5)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v8, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v9, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v10, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v11, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vle32.v v24, (t6)
    vsetvli zero, t0, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vmv1r.v v12, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v13, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v14, v16
    vadd.vi v28, v28, 1
    vrgather.vv v16, v24, v28
    vmv1r.v v15, v16
    vadd.vi v28, v28, -3
    vsetvli zero, t1, e32, m4, ta, ma
    vid.v v28
    vand.vi v20, v28, 3
    vmul.vx v20, v20, t2
    vsrl.vi v28, v28, 2
    vadd.vv v28, v28, v20
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v18, ft0, v4
    vfmacc.vf v19, ft1, v4
    vfnmsac.vf v18, ft1, v5
    vfmacc.vf v19, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmacc.vf v18, ft0, v8
    vfmacc.vf v19, ft1, v8
    vfnmsac.vf v18, ft1, v9
    vfmacc.vf v19, ft0, v9
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v18, ft0, v12
    vfmacc.vf v19, ft1, v12
    vfnmsac.vf v18, ft1, v13
    vfmacc.vf v19, ft0, v13
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t3)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v18, ft0, v4
    vfmacc.vf v19, ft1, v4
    vfnmsac.vf v18, ft1, v5
    vfmacc.vf v19, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v18, ft0, v8
    vfmacc.vf v19, ft1, v8
    vfnmsac.vf v18, ft1, v9
    vfmacc.vf v19, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v18, ft0, v12
    vfmacc.vf v19, ft1, v12
    vfnmsac.vf v18, ft1, v13
    vfmacc.vf v19, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t4)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 256(a2)
    flw ft1, 260(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 264(a2)
    flw ft1, 268(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 272(a2)
    flw ft1, 276(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 280(a2)
    flw ft1, 284(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 288(a2)
    flw ft1, 292(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 296(a2)
    flw ft1, 300(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 304(a2)
    flw ft1, 308(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 312(a2)
    flw ft1, 316(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    flw ft0, 320(a2)
    flw ft1, 324(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 328(a2)
    flw ft1, 332(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 336(a2)
    flw ft1, 340(a2)
    vfmacc.vf v18, ft0, v4
    vfmacc.vf v19, ft1, v4
    vfnmsac.vf v18, ft1, v5
    vfmacc.vf v19, ft0, v5
    flw ft0, 344(a2)
    flw ft1, 348(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 352(a2)
    flw ft1, 356(a2)
    vfmacc.vf v18, ft0, v8
    vfmacc.vf v19, ft1, v8
    vfnmsac.vf v18, ft1, v9
    vfmacc.vf v19, ft0, v9
    flw ft0, 360(a2)
    flw ft1, 364(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 368(a2)
    flw ft1, 372(a2)
    vfmacc.vf v18, ft0, v12
    vfmacc.vf v19, ft1, v12
    vfnmsac.vf v18, ft1, v13
    vfmacc.vf v19, ft0, v13
    flw ft0, 376(a2)
    flw ft1, 380(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t5)
    vsetvli zero, t0, e32, m1, ta, ma
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v16, ft0, v2
    vfmacc.vf v17, ft1, v2
    vfnmsac.vf v16, ft1, v3
    vfmacc.vf v17, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v16, ft0, v6
    vfmacc.vf v17, ft1, v6
    vfnmsac.vf v16, ft1, v7
    vfmacc.vf v17, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v16, ft0, v14
    vfmacc.vf v17, ft1, v14
    vfnmsac.vf v16, ft1, v15
    vfmacc.vf v17, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v18, v0, ft0
    vfmul.vf v19, v0, ft1
    vfnmsac.vf v18, ft1, v1
    vfmacc.vf v19, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v18, ft0, v2
    vfmacc.vf v19, ft1, v2
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v18, ft0, v4
    vfmacc.vf v19, ft1, v4
    vfnmsac.vf v18, ft1, v5
    vfmacc.vf v19, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v18, ft0, v8
    vfmacc.vf v19, ft1, v8
    vfnmsac.vf v18, ft1, v9
    vfmacc.vf v19, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v18, ft0, v12
    vfmacc.vf v19, ft1, v12
    vfnmsac.vf v18, ft1, v13
    vfmacc.vf v19, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vmv1r.v v24, v16
    vmv1r.v v25, v17
    vmv1r.v v26, v18
    vmv1r.v v27, v19
    vsetvli zero, t1, e32, m4, ta, ma
    vrgather.vv v16, v24, v28
    vse32.v v16, (t6)
    vsetvli zero, t0, e32, m1, ta, ma
    slli t1, t0, 4
    add t3, t3, t1
    add t4, t4, t1
    add t5, t5, t1
    add t6, t6, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r3_unit_h3_p1_chunk
.Lpt_r3_unit_h3_p1_return:
    ret
.size pt_r3_unit_h3_p1, .-pt_r3_unit_h3_p1
.option pop
.section .note.GNU-stack,"",@progbits
