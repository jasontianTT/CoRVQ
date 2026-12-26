// Opt2: lowest target q0=0 packs two adjacent complex amplitudes per lane.
// Segment-4 load/store keeps the canonical interleaved state unchanged.
    .text
    .option push
    .option arch, +v
    .align 2
    .macro O2_TERM rr, ri, xr, xi, offset, first=0
    flw ft0, \offset(a3)
    flw ft1, (\offset+4)(a3)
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
    .macro O2_ROW rr, ri, offset
    O2_TERM \rr, \ri, v0, v1, (\offset+0), 1
    O2_TERM \rr, \ri, v2, v3, (\offset+8)
    O2_TERM \rr, \ri, v4, v5, (\offset+16)
    O2_TERM \rr, \ri, v6, v7, (\offset+24)
    .endm

// a0 = state with adjacent q0 pairs; a1 = pair count; a2 = complex 2x2 matrix.
    .globl pt_segq_opt2_low1_f32_rvv_asm
    .type pt_segq_opt2_low1_f32_rvv_asm, @function
pt_segq_opt2_low1_f32_rvv_asm:
    beqz a1, .Lo2_low1_return
    mv a3, a2
.Lo2_low1_chunk:
    vsetvli t0, a1, e32, m1, ta, ma
    vlseg4e32.v v0, (a0)
    O2_TERM v8, v9, v0, v1, 0, 1
    O2_TERM v8, v9, v2, v3, 8
    O2_TERM v10, v11, v0, v1, 16, 1
    O2_TERM v10, v11, v2, v3, 24
    vsseg4e32.v v8, (a0)
    slli t1, t0, 4
    add a0, a0, t1
    sub a1, a1, t0
    bnez a1, .Lo2_low1_chunk
.Lo2_low1_return:
    ret
    .size pt_segq_opt2_low1_f32_rvv_asm, .-pt_segq_opt2_low1_f32_rvv_asm

// a0/a1 = disjoint low/high streams, a2 = group count, a3 = complex 4x4 matrix.
    .globl pt_segq_opt2_mixed2_f32_rvv_asm
    .type pt_segq_opt2_mixed2_f32_rvv_asm, @function
pt_segq_opt2_mixed2_f32_rvv_asm:
    beqz a2, .Lo2_mixed_return
.Lo2_mixed_chunk:
    vsetvli t0, a2, e32, m1, ta, ma
    vlseg4e32.v v0, (a0)
    vlseg4e32.v v4, (a1)
    O2_ROW v8, v9, 0
    O2_ROW v10, v11, 32
    vsseg4e32.v v8, (a0)
    O2_ROW v8, v9, 64
    O2_ROW v10, v11, 96
    vsseg4e32.v v8, (a1)
    slli t1, t0, 4
    add a0, a0, t1
    add a1, a1, t1
    sub a2, a2, t0
    bnez a2, .Lo2_mixed_chunk
.Lo2_mixed_return:
    ret
    .size pt_segq_opt2_mixed2_f32_rvv_asm, .-pt_segq_opt2_mixed2_f32_rvv_asm
    .purgem O2_ROW
    .purgem O2_TERM
    .option pop
    .section .note.GNU-stack,"",@progbits
