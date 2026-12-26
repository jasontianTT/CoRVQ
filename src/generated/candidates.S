// R11 generated access candidates. Arithmetic order matches R1 kernels.
.text
.option push
.option arch, +v
.align 2
.globl pt_r11_index_h1_p0
.type pt_r11_index_h1_p0, @function
pt_r11_index_h1_p0:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p0_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 8
.Lpt_r11_index_h1_p0_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p0_chunk
.Lpt_r11_index_h1_p0_return:
    ret
.size pt_r11_index_h1_p0, .-pt_r11_index_h1_p0

.globl pt_r11_index_h1_p0_cap1
.type pt_r11_index_h1_p0_cap1, @function
pt_r11_index_h1_p0_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p0_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 8
.Lpt_r11_index_h1_p0_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p0_cap1_chunk
.Lpt_r11_index_h1_p0_cap1_return:
    ret
.size pt_r11_index_h1_p0_cap1, .-pt_r11_index_h1_p0_cap1

.globl pt_r11_index_h1_p0_cap2
.type pt_r11_index_h1_p0_cap2, @function
pt_r11_index_h1_p0_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p0_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 8
.Lpt_r11_index_h1_p0_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p0_cap2_chunk
.Lpt_r11_index_h1_p0_cap2_return:
    ret
.size pt_r11_index_h1_p0_cap2, .-pt_r11_index_h1_p0_cap2

.globl pt_r11_index_h1_p0_cap4
.type pt_r11_index_h1_p0_cap4, @function
pt_r11_index_h1_p0_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p0_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 8
.Lpt_r11_index_h1_p0_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p0_cap4_chunk
.Lpt_r11_index_h1_p0_cap4_return:
    ret
.size pt_r11_index_h1_p0_cap4, .-pt_r11_index_h1_p0_cap4

.globl pt_r11_index_h1_p0_cap8
.type pt_r11_index_h1_p0_cap8, @function
pt_r11_index_h1_p0_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p0_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 8
.Lpt_r11_index_h1_p0_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p0_cap8_chunk
.Lpt_r11_index_h1_p0_cap8_return:
    ret
.size pt_r11_index_h1_p0_cap8, .-pt_r11_index_h1_p0_cap8

.globl pt_r11_index_h1_p1
.type pt_r11_index_h1_p1, @function
pt_r11_index_h1_p1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p1_return
    ld t3, 0(a0)
    li t2, 16
.Lpt_r11_index_h1_p1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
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
    vsuxseg4ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p1_chunk
.Lpt_r11_index_h1_p1_return:
    ret
.size pt_r11_index_h1_p1, .-pt_r11_index_h1_p1

.globl pt_r11_index_h1_p1_cap1
.type pt_r11_index_h1_p1_cap1, @function
pt_r11_index_h1_p1_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p1_cap1_return
    ld t3, 0(a0)
    li t2, 16
.Lpt_r11_index_h1_p1_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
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
    vsuxseg4ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p1_cap1_chunk
.Lpt_r11_index_h1_p1_cap1_return:
    ret
.size pt_r11_index_h1_p1_cap1, .-pt_r11_index_h1_p1_cap1

.globl pt_r11_index_h1_p1_cap2
.type pt_r11_index_h1_p1_cap2, @function
pt_r11_index_h1_p1_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p1_cap2_return
    ld t3, 0(a0)
    li t2, 16
.Lpt_r11_index_h1_p1_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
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
    vsuxseg4ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p1_cap2_chunk
.Lpt_r11_index_h1_p1_cap2_return:
    ret
.size pt_r11_index_h1_p1_cap2, .-pt_r11_index_h1_p1_cap2

.globl pt_r11_index_h1_p1_cap4
.type pt_r11_index_h1_p1_cap4, @function
pt_r11_index_h1_p1_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p1_cap4_return
    ld t3, 0(a0)
    li t2, 16
.Lpt_r11_index_h1_p1_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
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
    vsuxseg4ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p1_cap4_chunk
.Lpt_r11_index_h1_p1_cap4_return:
    ret
.size pt_r11_index_h1_p1_cap4, .-pt_r11_index_h1_p1_cap4

.globl pt_r11_index_h1_p1_cap8
.type pt_r11_index_h1_p1_cap8, @function
pt_r11_index_h1_p1_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h1_p1_cap8_return
    ld t3, 0(a0)
    li t2, 16
.Lpt_r11_index_h1_p1_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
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
    vsuxseg4ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h1_p1_cap8_chunk
.Lpt_r11_index_h1_p1_cap8_return:
    ret
.size pt_r11_index_h1_p1_cap8, .-pt_r11_index_h1_p1_cap8

.globl pt_r11_index_h2_p0
.type pt_r11_index_h2_p0, @function
pt_r11_index_h2_p0:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p0_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 8
.Lpt_r11_index_h2_p0_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p0_chunk
.Lpt_r11_index_h2_p0_return:
    ret
.size pt_r11_index_h2_p0, .-pt_r11_index_h2_p0

.globl pt_r11_index_h2_p0_cap1
.type pt_r11_index_h2_p0_cap1, @function
pt_r11_index_h2_p0_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p0_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 8
.Lpt_r11_index_h2_p0_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p0_cap1_chunk
.Lpt_r11_index_h2_p0_cap1_return:
    ret
.size pt_r11_index_h2_p0_cap1, .-pt_r11_index_h2_p0_cap1

.globl pt_r11_index_h2_p0_cap2
.type pt_r11_index_h2_p0_cap2, @function
pt_r11_index_h2_p0_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p0_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 8
.Lpt_r11_index_h2_p0_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p0_cap2_chunk
.Lpt_r11_index_h2_p0_cap2_return:
    ret
.size pt_r11_index_h2_p0_cap2, .-pt_r11_index_h2_p0_cap2

.globl pt_r11_index_h2_p0_cap4
.type pt_r11_index_h2_p0_cap4, @function
pt_r11_index_h2_p0_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p0_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 8
.Lpt_r11_index_h2_p0_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p0_cap4_chunk
.Lpt_r11_index_h2_p0_cap4_return:
    ret
.size pt_r11_index_h2_p0_cap4, .-pt_r11_index_h2_p0_cap4

.globl pt_r11_index_h2_p0_cap8
.type pt_r11_index_h2_p0_cap8, @function
pt_r11_index_h2_p0_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p0_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 8
.Lpt_r11_index_h2_p0_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p0_cap8_chunk
.Lpt_r11_index_h2_p0_cap8_return:
    ret
.size pt_r11_index_h2_p0_cap8, .-pt_r11_index_h2_p0_cap8

.globl pt_r11_index_h2_p1
.type pt_r11_index_h2_p1, @function
pt_r11_index_h2_p1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 16
.Lpt_r11_index_h2_p1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p1_chunk
.Lpt_r11_index_h2_p1_return:
    ret
.size pt_r11_index_h2_p1, .-pt_r11_index_h2_p1

.globl pt_r11_index_h2_p1_cap1
.type pt_r11_index_h2_p1_cap1, @function
pt_r11_index_h2_p1_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p1_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 16
.Lpt_r11_index_h2_p1_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p1_cap1_chunk
.Lpt_r11_index_h2_p1_cap1_return:
    ret
.size pt_r11_index_h2_p1_cap1, .-pt_r11_index_h2_p1_cap1

.globl pt_r11_index_h2_p1_cap2
.type pt_r11_index_h2_p1_cap2, @function
pt_r11_index_h2_p1_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p1_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 16
.Lpt_r11_index_h2_p1_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p1_cap2_chunk
.Lpt_r11_index_h2_p1_cap2_return:
    ret
.size pt_r11_index_h2_p1_cap2, .-pt_r11_index_h2_p1_cap2

.globl pt_r11_index_h2_p1_cap4
.type pt_r11_index_h2_p1_cap4, @function
pt_r11_index_h2_p1_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p1_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 16
.Lpt_r11_index_h2_p1_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p1_cap4_chunk
.Lpt_r11_index_h2_p1_cap4_return:
    ret
.size pt_r11_index_h2_p1_cap4, .-pt_r11_index_h2_p1_cap4

.globl pt_r11_index_h2_p1_cap8
.type pt_r11_index_h2_p1_cap8, @function
pt_r11_index_h2_p1_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p1_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 16
.Lpt_r11_index_h2_p1_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p1_cap8_chunk
.Lpt_r11_index_h2_p1_cap8_return:
    ret
.size pt_r11_index_h2_p1_cap8, .-pt_r11_index_h2_p1_cap8

.globl pt_r11_index_h2_p2
.type pt_r11_index_h2_p2, @function
pt_r11_index_h2_p2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p2_return
    ld t3, 0(a0)
    li t2, 32
.Lpt_r11_index_h2_p2_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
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
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    vsuxseg8ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p2_chunk
.Lpt_r11_index_h2_p2_return:
    ret
.size pt_r11_index_h2_p2, .-pt_r11_index_h2_p2

.globl pt_r11_index_h2_p2_cap1
.type pt_r11_index_h2_p2_cap1, @function
pt_r11_index_h2_p2_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p2_cap1_return
    ld t3, 0(a0)
    li t2, 32
.Lpt_r11_index_h2_p2_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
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
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    vsuxseg8ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p2_cap1_chunk
.Lpt_r11_index_h2_p2_cap1_return:
    ret
.size pt_r11_index_h2_p2_cap1, .-pt_r11_index_h2_p2_cap1

.globl pt_r11_index_h2_p2_cap2
.type pt_r11_index_h2_p2_cap2, @function
pt_r11_index_h2_p2_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p2_cap2_return
    ld t3, 0(a0)
    li t2, 32
.Lpt_r11_index_h2_p2_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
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
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    vsuxseg8ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p2_cap2_chunk
.Lpt_r11_index_h2_p2_cap2_return:
    ret
.size pt_r11_index_h2_p2_cap2, .-pt_r11_index_h2_p2_cap2

.globl pt_r11_index_h2_p2_cap4
.type pt_r11_index_h2_p2_cap4, @function
pt_r11_index_h2_p2_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p2_cap4_return
    ld t3, 0(a0)
    li t2, 32
.Lpt_r11_index_h2_p2_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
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
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    vsuxseg8ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p2_cap4_chunk
.Lpt_r11_index_h2_p2_cap4_return:
    ret
.size pt_r11_index_h2_p2_cap4, .-pt_r11_index_h2_p2_cap4

.globl pt_r11_index_h2_p2_cap8
.type pt_r11_index_h2_p2_cap8, @function
pt_r11_index_h2_p2_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h2_p2_cap8_return
    ld t3, 0(a0)
    li t2, 32
.Lpt_r11_index_h2_p2_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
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
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    vsuxseg8ei32.v v16, (t3), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h2_p2_cap8_chunk
.Lpt_r11_index_h2_p2_cap8_return:
    ret
.size pt_r11_index_h2_p2_cap8, .-pt_r11_index_h2_p2_cap8

.globl pt_r11_index_h3_p0
.type pt_r11_index_h3_p0, @function
pt_r11_index_h3_p0:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p0_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
    li t2, 8
.Lpt_r11_index_h3_p0_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
    vluxseg2ei32.v v8, (a3), v24
    vluxseg2ei32.v v10, (a4), v24
    vluxseg2ei32.v v12, (a5), v24
    vluxseg2ei32.v v14, (a6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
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
    vsuxseg2ei32.v v16, (a3), v24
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
    vsuxseg2ei32.v v16, (a4), v24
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
    vsuxseg2ei32.v v16, (a5), v24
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
    vsuxseg2ei32.v v16, (a6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p0_chunk
.Lpt_r11_index_h3_p0_return:
    ret
.size pt_r11_index_h3_p0, .-pt_r11_index_h3_p0

.globl pt_r11_index_h3_p0_cap1
.type pt_r11_index_h3_p0_cap1, @function
pt_r11_index_h3_p0_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p0_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
    li t2, 8
.Lpt_r11_index_h3_p0_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
    vluxseg2ei32.v v8, (a3), v24
    vluxseg2ei32.v v10, (a4), v24
    vluxseg2ei32.v v12, (a5), v24
    vluxseg2ei32.v v14, (a6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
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
    vsuxseg2ei32.v v16, (a3), v24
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
    vsuxseg2ei32.v v16, (a4), v24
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
    vsuxseg2ei32.v v16, (a5), v24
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
    vsuxseg2ei32.v v16, (a6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p0_cap1_chunk
.Lpt_r11_index_h3_p0_cap1_return:
    ret
.size pt_r11_index_h3_p0_cap1, .-pt_r11_index_h3_p0_cap1

.globl pt_r11_index_h3_p0_cap2
.type pt_r11_index_h3_p0_cap2, @function
pt_r11_index_h3_p0_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p0_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
    li t2, 8
.Lpt_r11_index_h3_p0_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
    vluxseg2ei32.v v8, (a3), v24
    vluxseg2ei32.v v10, (a4), v24
    vluxseg2ei32.v v12, (a5), v24
    vluxseg2ei32.v v14, (a6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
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
    vsuxseg2ei32.v v16, (a3), v24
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
    vsuxseg2ei32.v v16, (a4), v24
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
    vsuxseg2ei32.v v16, (a5), v24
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
    vsuxseg2ei32.v v16, (a6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p0_cap2_chunk
.Lpt_r11_index_h3_p0_cap2_return:
    ret
.size pt_r11_index_h3_p0_cap2, .-pt_r11_index_h3_p0_cap2

.globl pt_r11_index_h3_p0_cap4
.type pt_r11_index_h3_p0_cap4, @function
pt_r11_index_h3_p0_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p0_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
    li t2, 8
.Lpt_r11_index_h3_p0_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
    vluxseg2ei32.v v8, (a3), v24
    vluxseg2ei32.v v10, (a4), v24
    vluxseg2ei32.v v12, (a5), v24
    vluxseg2ei32.v v14, (a6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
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
    vsuxseg2ei32.v v16, (a3), v24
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
    vsuxseg2ei32.v v16, (a4), v24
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
    vsuxseg2ei32.v v16, (a5), v24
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
    vsuxseg2ei32.v v16, (a6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p0_cap4_chunk
.Lpt_r11_index_h3_p0_cap4_return:
    ret
.size pt_r11_index_h3_p0_cap4, .-pt_r11_index_h3_p0_cap4

.globl pt_r11_index_h3_p0_cap8
.type pt_r11_index_h3_p0_cap8, @function
pt_r11_index_h3_p0_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p0_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    ld a3, 32(a0)
    ld a4, 40(a0)
    ld a5, 48(a0)
    ld a6, 56(a0)
    li t2, 8
.Lpt_r11_index_h3_p0_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg2ei32.v v0, (t3), v24
    vluxseg2ei32.v v2, (t4), v24
    vluxseg2ei32.v v4, (t5), v24
    vluxseg2ei32.v v6, (t6), v24
    vluxseg2ei32.v v8, (a3), v24
    vluxseg2ei32.v v10, (a4), v24
    vluxseg2ei32.v v12, (a5), v24
    vluxseg2ei32.v v14, (a6), v24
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
    vsuxseg2ei32.v v16, (t3), v24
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
    vsuxseg2ei32.v v16, (t4), v24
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
    vsuxseg2ei32.v v16, (t5), v24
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
    vsuxseg2ei32.v v16, (t6), v24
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
    vsuxseg2ei32.v v16, (a3), v24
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
    vsuxseg2ei32.v v16, (a4), v24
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
    vsuxseg2ei32.v v16, (a5), v24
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
    vsuxseg2ei32.v v16, (a6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p0_cap8_chunk
.Lpt_r11_index_h3_p0_cap8_return:
    ret
.size pt_r11_index_h3_p0_cap8, .-pt_r11_index_h3_p0_cap8

.globl pt_r11_index_h3_p1
.type pt_r11_index_h3_p1, @function
pt_r11_index_h3_p1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 16
.Lpt_r11_index_h3_p1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
    vluxseg4ei32.v v8, (t5), v24
    vluxseg4ei32.v v12, (t6), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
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
    vsuxseg4ei32.v v16, (t5), v24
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
    vsuxseg4ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p1_chunk
.Lpt_r11_index_h3_p1_return:
    ret
.size pt_r11_index_h3_p1, .-pt_r11_index_h3_p1

.globl pt_r11_index_h3_p1_cap1
.type pt_r11_index_h3_p1_cap1, @function
pt_r11_index_h3_p1_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p1_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 16
.Lpt_r11_index_h3_p1_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
    vluxseg4ei32.v v8, (t5), v24
    vluxseg4ei32.v v12, (t6), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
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
    vsuxseg4ei32.v v16, (t5), v24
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
    vsuxseg4ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p1_cap1_chunk
.Lpt_r11_index_h3_p1_cap1_return:
    ret
.size pt_r11_index_h3_p1_cap1, .-pt_r11_index_h3_p1_cap1

.globl pt_r11_index_h3_p1_cap2
.type pt_r11_index_h3_p1_cap2, @function
pt_r11_index_h3_p1_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p1_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 16
.Lpt_r11_index_h3_p1_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
    vluxseg4ei32.v v8, (t5), v24
    vluxseg4ei32.v v12, (t6), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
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
    vsuxseg4ei32.v v16, (t5), v24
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
    vsuxseg4ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p1_cap2_chunk
.Lpt_r11_index_h3_p1_cap2_return:
    ret
.size pt_r11_index_h3_p1_cap2, .-pt_r11_index_h3_p1_cap2

.globl pt_r11_index_h3_p1_cap4
.type pt_r11_index_h3_p1_cap4, @function
pt_r11_index_h3_p1_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p1_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 16
.Lpt_r11_index_h3_p1_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
    vluxseg4ei32.v v8, (t5), v24
    vluxseg4ei32.v v12, (t6), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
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
    vsuxseg4ei32.v v16, (t5), v24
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
    vsuxseg4ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p1_cap4_chunk
.Lpt_r11_index_h3_p1_cap4_return:
    ret
.size pt_r11_index_h3_p1_cap4, .-pt_r11_index_h3_p1_cap4

.globl pt_r11_index_h3_p1_cap8
.type pt_r11_index_h3_p1_cap8, @function
pt_r11_index_h3_p1_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p1_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 16
.Lpt_r11_index_h3_p1_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg4ei32.v v0, (t3), v24
    vluxseg4ei32.v v4, (t4), v24
    vluxseg4ei32.v v8, (t5), v24
    vluxseg4ei32.v v12, (t6), v24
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
    vsuxseg4ei32.v v16, (t3), v24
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
    vsuxseg4ei32.v v16, (t4), v24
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
    vsuxseg4ei32.v v16, (t5), v24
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
    vsuxseg4ei32.v v16, (t6), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p1_cap8_chunk
.Lpt_r11_index_h3_p1_cap8_return:
    ret
.size pt_r11_index_h3_p1_cap8, .-pt_r11_index_h3_p1_cap8

.globl pt_r11_index_h3_p2
.type pt_r11_index_h3_p2, @function
pt_r11_index_h3_p2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 32
.Lpt_r11_index_h3_p2_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p2_chunk
.Lpt_r11_index_h3_p2_return:
    ret
.size pt_r11_index_h3_p2, .-pt_r11_index_h3_p2

.globl pt_r11_index_h3_p2_cap1
.type pt_r11_index_h3_p2_cap1, @function
pt_r11_index_h3_p2_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p2_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 32
.Lpt_r11_index_h3_p2_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p2_cap1_chunk
.Lpt_r11_index_h3_p2_cap1_return:
    ret
.size pt_r11_index_h3_p2_cap1, .-pt_r11_index_h3_p2_cap1

.globl pt_r11_index_h3_p2_cap2
.type pt_r11_index_h3_p2_cap2, @function
pt_r11_index_h3_p2_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p2_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 32
.Lpt_r11_index_h3_p2_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p2_cap2_chunk
.Lpt_r11_index_h3_p2_cap2_return:
    ret
.size pt_r11_index_h3_p2_cap2, .-pt_r11_index_h3_p2_cap2

.globl pt_r11_index_h3_p2_cap4
.type pt_r11_index_h3_p2_cap4, @function
pt_r11_index_h3_p2_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p2_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 32
.Lpt_r11_index_h3_p2_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p2_cap4_chunk
.Lpt_r11_index_h3_p2_cap4_return:
    ret
.size pt_r11_index_h3_p2_cap4, .-pt_r11_index_h3_p2_cap4

.globl pt_r11_index_h3_p2_cap8
.type pt_r11_index_h3_p2_cap8, @function
pt_r11_index_h3_p2_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p2_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 32
.Lpt_r11_index_h3_p2_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p2_cap8_chunk
.Lpt_r11_index_h3_p2_cap8_return:
    ret
.size pt_r11_index_h3_p2_cap8, .-pt_r11_index_h3_p2_cap8

.globl pt_r11_index_h3_p3
.type pt_r11_index_h3_p3, @function
pt_r11_index_h3_p3:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p3_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_index_h3_p3_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p3_chunk
.Lpt_r11_index_h3_p3_return:
    ret
.size pt_r11_index_h3_p3, .-pt_r11_index_h3_p3

.globl pt_r11_index_h3_p3_cap1
.type pt_r11_index_h3_p3_cap1, @function
pt_r11_index_h3_p3_cap1:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p3_cap1_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_index_h3_p3_cap1_chunk:
    vsetivli t0, 1, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p3_cap1_chunk
.Lpt_r11_index_h3_p3_cap1_return:
    ret
.size pt_r11_index_h3_p3_cap1, .-pt_r11_index_h3_p3_cap1

.globl pt_r11_index_h3_p3_cap2
.type pt_r11_index_h3_p3_cap2, @function
pt_r11_index_h3_p3_cap2:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p3_cap2_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_index_h3_p3_cap2_chunk:
    vsetivli t0, 2, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p3_cap2_chunk
.Lpt_r11_index_h3_p3_cap2_return:
    ret
.size pt_r11_index_h3_p3_cap2, .-pt_r11_index_h3_p3_cap2

.globl pt_r11_index_h3_p3_cap4
.type pt_r11_index_h3_p3_cap4, @function
pt_r11_index_h3_p3_cap4:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p3_cap4_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_index_h3_p3_cap4_chunk:
    vsetivli t0, 4, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p3_cap4_chunk
.Lpt_r11_index_h3_p3_cap4_return:
    ret
.size pt_r11_index_h3_p3_cap4, .-pt_r11_index_h3_p3_cap4

.globl pt_r11_index_h3_p3_cap8
.type pt_r11_index_h3_p3_cap8, @function
pt_r11_index_h3_p3_cap8:
    mv a7, a3
    beqz a1, .Lpt_r11_index_h3_p3_cap8_return
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_index_h3_p3_cap8_chunk:
    vsetivli t0, 8, e32, m1, ta, ma
    vle32.v v24, (a7)
    vluxseg8ei32.v v0, (t3), v24
    vluxseg8ei32.v v8, (t4), v24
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
    flw ft0, 128(a2)
    flw ft1, 132(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 136(a2)
    flw ft1, 140(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 144(a2)
    flw ft1, 148(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 152(a2)
    flw ft1, 156(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 160(a2)
    flw ft1, 164(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 168(a2)
    flw ft1, 172(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 176(a2)
    flw ft1, 180(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 184(a2)
    flw ft1, 188(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 192(a2)
    flw ft1, 196(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 200(a2)
    flw ft1, 204(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 208(a2)
    flw ft1, 212(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 216(a2)
    flw ft1, 220(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 224(a2)
    flw ft1, 228(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 232(a2)
    flw ft1, 236(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 240(a2)
    flw ft1, 244(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 248(a2)
    flw ft1, 252(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t3), v24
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
    flw ft0, 384(a2)
    flw ft1, 388(a2)
    vfmul.vf v20, v0, ft0
    vfmul.vf v21, v0, ft1
    vfnmsac.vf v20, ft1, v1
    vfmacc.vf v21, ft0, v1
    flw ft0, 392(a2)
    flw ft1, 396(a2)
    vfmacc.vf v20, ft0, v2
    vfmacc.vf v21, ft1, v2
    vfnmsac.vf v20, ft1, v3
    vfmacc.vf v21, ft0, v3
    flw ft0, 400(a2)
    flw ft1, 404(a2)
    vfmacc.vf v20, ft0, v4
    vfmacc.vf v21, ft1, v4
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 408(a2)
    flw ft1, 412(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 416(a2)
    flw ft1, 420(a2)
    vfmacc.vf v20, ft0, v8
    vfmacc.vf v21, ft1, v8
    vfnmsac.vf v20, ft1, v9
    vfmacc.vf v21, ft0, v9
    flw ft0, 424(a2)
    flw ft1, 428(a2)
    vfmacc.vf v20, ft0, v10
    vfmacc.vf v21, ft1, v10
    vfnmsac.vf v20, ft1, v11
    vfmacc.vf v21, ft0, v11
    flw ft0, 432(a2)
    flw ft1, 436(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 440(a2)
    flw ft1, 444(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 448(a2)
    flw ft1, 452(a2)
    vfmul.vf v22, v0, ft0
    vfmul.vf v23, v0, ft1
    vfnmsac.vf v22, ft1, v1
    vfmacc.vf v23, ft0, v1
    flw ft0, 456(a2)
    flw ft1, 460(a2)
    vfmacc.vf v22, ft0, v2
    vfmacc.vf v23, ft1, v2
    vfnmsac.vf v22, ft1, v3
    vfmacc.vf v23, ft0, v3
    flw ft0, 464(a2)
    flw ft1, 468(a2)
    vfmacc.vf v22, ft0, v4
    vfmacc.vf v23, ft1, v4
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 472(a2)
    flw ft1, 476(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 480(a2)
    flw ft1, 484(a2)
    vfmacc.vf v22, ft0, v8
    vfmacc.vf v23, ft1, v8
    vfnmsac.vf v22, ft1, v9
    vfmacc.vf v23, ft0, v9
    flw ft0, 488(a2)
    flw ft1, 492(a2)
    vfmacc.vf v22, ft0, v10
    vfmacc.vf v23, ft1, v10
    vfnmsac.vf v22, ft1, v11
    vfmacc.vf v23, ft0, v11
    flw ft0, 496(a2)
    flw ft1, 500(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 504(a2)
    flw ft1, 508(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vsuxseg8ei32.v v16, (t4), v24
    slli t1, t0, 2
    add a7, a7, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_index_h3_p3_cap8_chunk
.Lpt_r11_index_h3_p3_cap8_return:
    ret
.size pt_r11_index_h3_p3_cap8, .-pt_r11_index_h3_p3_cap8

.globl pt_r11_fold_h1_p0_r1
.type pt_r11_fold_h1_p0_r1, @function
pt_r11_fold_h1_p0_r1:
    beqz a1, .Lpt_r11_fold_h1_p0_r1_ret
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 32
.Lpt_r11_fold_h1_p0_r1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vlsseg4e32.v v0, (t3), t2
    vlsseg4e32.v v4, (t4), t2
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    vssseg4e32.v v16, (t3), t2
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    vssseg4e32.v v16, (t4), t2
    mul t1, t0, t2
    add t3, t3, t1
    add t4, t4, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_fold_h1_p0_r1_chunk
.Lpt_r11_fold_h1_p0_r1_ret:
    ret
.size pt_r11_fold_h1_p0_r1, .-pt_r11_fold_h1_p0_r1
.globl pt_r11_fold_h1_p0_r2
.type pt_r11_fold_h1_p0_r2, @function
pt_r11_fold_h1_p0_r2:
    beqz a1, .Lpt_r11_fold_h1_p0_r2_ret
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_fold_h1_p0_r2_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vlsseg8e32.v v0, (t3), t2
    vlsseg8e32.v v8, (t4), t2
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v20, v4, ft0
    vfmul.vf v21, v4, ft1
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v22, v6, ft0
    vfmul.vf v23, v6, ft1
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vssseg8e32.v v16, (t3), t2
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v20, v4, ft0
    vfmul.vf v21, v4, ft1
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmul.vf v22, v6, ft0
    vfmul.vf v23, v6, ft1
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vssseg8e32.v v16, (t4), t2
    mul t1, t0, t2
    add t3, t3, t1
    add t4, t4, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_fold_h1_p0_r2_chunk
.Lpt_r11_fold_h1_p0_r2_ret:
    ret
.size pt_r11_fold_h1_p0_r2, .-pt_r11_fold_h1_p0_r2
.globl pt_r11_fold_h2_p0_r1
.type pt_r11_fold_h2_p0_r1, @function
pt_r11_fold_h2_p0_r1:
    beqz a1, .Lpt_r11_fold_h2_p0_r1_ret
    ld t3, 0(a0)
    ld t4, 8(a0)
    ld t5, 16(a0)
    ld t6, 24(a0)
    li t2, 32
.Lpt_r11_fold_h2_p0_r1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vlsseg4e32.v v0, (t3), t2
    vlsseg4e32.v v4, (t4), t2
    vlsseg4e32.v v8, (t5), t2
    vlsseg4e32.v v12, (t6), t2
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vssseg4e32.v v16, (t3), t2
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vssseg4e32.v v16, (t4), t2
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vssseg4e32.v v16, (t5), t2
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v16, v0, ft0
    vfmul.vf v17, v0, ft1
    vfnmsac.vf v16, ft1, v1
    vfmacc.vf v17, ft0, v1
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v16, ft0, v4
    vfmacc.vf v17, ft1, v4
    vfnmsac.vf v16, ft1, v5
    vfmacc.vf v17, ft0, v5
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v16, ft0, v12
    vfmacc.vf v17, ft1, v12
    vfnmsac.vf v16, ft1, v13
    vfmacc.vf v17, ft0, v13
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v18, v2, ft0
    vfmul.vf v19, v2, ft1
    vfnmsac.vf v18, ft1, v3
    vfmacc.vf v19, ft0, v3
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v18, ft0, v6
    vfmacc.vf v19, ft1, v6
    vfnmsac.vf v18, ft1, v7
    vfmacc.vf v19, ft0, v7
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v18, ft0, v14
    vfmacc.vf v19, ft1, v14
    vfnmsac.vf v18, ft1, v15
    vfmacc.vf v19, ft0, v15
    vssseg4e32.v v16, (t6), t2
    mul t1, t0, t2
    add t3, t3, t1
    add t4, t4, t1
    add t5, t5, t1
    add t6, t6, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_fold_h2_p0_r1_chunk
.Lpt_r11_fold_h2_p0_r1_ret:
    ret
.size pt_r11_fold_h2_p0_r1, .-pt_r11_fold_h2_p0_r1
.globl pt_r11_fold_h2_p1_r1
.type pt_r11_fold_h2_p1_r1, @function
pt_r11_fold_h2_p1_r1:
    beqz a1, .Lpt_r11_fold_h2_p1_r1_ret
    ld t3, 0(a0)
    ld t4, 8(a0)
    li t2, 64
.Lpt_r11_fold_h2_p1_r1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vlsseg8e32.v v0, (t3), t2
    vlsseg8e32.v v8, (t4), t2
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
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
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
    vfmacc.vf v18, ft0, v8
    vfmacc.vf v19, ft1, v8
    vfnmsac.vf v18, ft1, v9
    vfmacc.vf v19, ft0, v9
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 0(a2)
    flw ft1, 4(a2)
    vfmul.vf v20, v4, ft0
    vfmul.vf v21, v4, ft1
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 8(a2)
    flw ft1, 12(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 16(a2)
    flw ft1, 20(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 24(a2)
    flw ft1, 28(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 32(a2)
    flw ft1, 36(a2)
    vfmul.vf v22, v4, ft0
    vfmul.vf v23, v4, ft1
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 40(a2)
    flw ft1, 44(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 48(a2)
    flw ft1, 52(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 56(a2)
    flw ft1, 60(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vssseg8e32.v v16, (t3), t2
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
    vfmacc.vf v16, ft0, v8
    vfmacc.vf v17, ft1, v8
    vfnmsac.vf v16, ft1, v9
    vfmacc.vf v17, ft0, v9
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v16, ft0, v10
    vfmacc.vf v17, ft1, v10
    vfnmsac.vf v16, ft1, v11
    vfmacc.vf v17, ft0, v11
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
    vfmacc.vf v18, ft0, v8
    vfmacc.vf v19, ft1, v8
    vfnmsac.vf v18, ft1, v9
    vfmacc.vf v19, ft0, v9
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v18, ft0, v10
    vfmacc.vf v19, ft1, v10
    vfnmsac.vf v18, ft1, v11
    vfmacc.vf v19, ft0, v11
    flw ft0, 64(a2)
    flw ft1, 68(a2)
    vfmul.vf v20, v4, ft0
    vfmul.vf v21, v4, ft1
    vfnmsac.vf v20, ft1, v5
    vfmacc.vf v21, ft0, v5
    flw ft0, 72(a2)
    flw ft1, 76(a2)
    vfmacc.vf v20, ft0, v6
    vfmacc.vf v21, ft1, v6
    vfnmsac.vf v20, ft1, v7
    vfmacc.vf v21, ft0, v7
    flw ft0, 80(a2)
    flw ft1, 84(a2)
    vfmacc.vf v20, ft0, v12
    vfmacc.vf v21, ft1, v12
    vfnmsac.vf v20, ft1, v13
    vfmacc.vf v21, ft0, v13
    flw ft0, 88(a2)
    flw ft1, 92(a2)
    vfmacc.vf v20, ft0, v14
    vfmacc.vf v21, ft1, v14
    vfnmsac.vf v20, ft1, v15
    vfmacc.vf v21, ft0, v15
    flw ft0, 96(a2)
    flw ft1, 100(a2)
    vfmul.vf v22, v4, ft0
    vfmul.vf v23, v4, ft1
    vfnmsac.vf v22, ft1, v5
    vfmacc.vf v23, ft0, v5
    flw ft0, 104(a2)
    flw ft1, 108(a2)
    vfmacc.vf v22, ft0, v6
    vfmacc.vf v23, ft1, v6
    vfnmsac.vf v22, ft1, v7
    vfmacc.vf v23, ft0, v7
    flw ft0, 112(a2)
    flw ft1, 116(a2)
    vfmacc.vf v22, ft0, v12
    vfmacc.vf v23, ft1, v12
    vfnmsac.vf v22, ft1, v13
    vfmacc.vf v23, ft0, v13
    flw ft0, 120(a2)
    flw ft1, 124(a2)
    vfmacc.vf v22, ft0, v14
    vfmacc.vf v23, ft1, v14
    vfnmsac.vf v22, ft1, v15
    vfmacc.vf v23, ft0, v15
    vssseg8e32.v v16, (t4), t2
    mul t1, t0, t2
    add t3, t3, t1
    add t4, t4, t1
    sub a1, a1, t0
    bnez a1, .Lpt_r11_fold_h2_p1_r1_chunk
.Lpt_r11_fold_h2_p1_r1_ret:
    ret
.size pt_r11_fold_h2_p1_r1, .-pt_r11_fold_h2_p1_r1
.option pop
