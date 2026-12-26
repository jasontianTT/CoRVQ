// Opt3 mixed three-target: q0=0 and two high targets.
// a0..a3 = four disjoint streams of adjacent complex pairs, a4=count, a5=matrix.
    .text
    .option push
    .option arch, +v
    .align 2
    .macro O3_TERM rr, ri, xr, xi, offset, first=0
    flw ft0, \offset(a5)
    flw ft1, (\offset+4)(a5)
    .if \first
    vfmul.vf \rr, \xr, ft0
    vfmul.vf \ri, \xr, ft1
    .else
    vfmacc.vf \rr, ft0, \xr
    vfmacc.vf \ri, ft1, \xr
    .endif
    vfnmsac.vf \rr, ft1, \xi
    vfmacc.vf \ri, ft0, \xi
    .endm
    .macro O3_ROW rr, ri, offset
    O3_TERM \rr, \ri, v0, v1, (\offset+0), 1
    O3_TERM \rr, \ri, v2, v3, (\offset+8)
    O3_TERM \rr, \ri, v4, v5, (\offset+16)
    O3_TERM \rr, \ri, v6, v7, (\offset+24)
    O3_TERM \rr, \ri, v8, v9, (\offset+32)
    O3_TERM \rr, \ri, v10, v11, (\offset+40)
    O3_TERM \rr, \ri, v12, v13, (\offset+48)
    O3_TERM \rr, \ri, v14, v15, (\offset+56)
    .endm
    .globl pt_segq_opt3_mixed3_f32_rvv_asm
    .type pt_segq_opt3_mixed3_f32_rvv_asm, @function
pt_segq_opt3_mixed3_f32_rvv_asm:
    beqz a4, .Lo3_return
.Lo3_chunk:
    vsetvli t0, a4, e32, m1, ta, ma
    vlseg4e32.v v0, (a0)
    vlseg4e32.v v4, (a1)
    vlseg4e32.v v8, (a2)
    vlseg4e32.v v12, (a3)
    O3_ROW v16, v17, 0
    O3_ROW v18, v19, 64
    vsseg4e32.v v16, (a0)
    O3_ROW v16, v17, 128
    O3_ROW v18, v19, 192
    vsseg4e32.v v16, (a1)
    O3_ROW v16, v17, 256
    O3_ROW v18, v19, 320
    vsseg4e32.v v16, (a2)
    O3_ROW v16, v17, 384
    O3_ROW v18, v19, 448
    vsseg4e32.v v16, (a3)
    slli t1, t0, 4
    add a0, a0, t1
    add a1, a1, t1
    add a2, a2, t1
    add a3, a3, t1
    sub a4, a4, t0
    bnez a4, .Lo3_chunk
.Lo3_return:
    ret
    .size pt_segq_opt3_mixed3_f32_rvv_asm, .-pt_segq_opt3_mixed3_f32_rvv_asm
    .purgem O3_ROW
    .purgem O3_TERM
    .option pop
    .section .note.GNU-stack,"",@progbits
