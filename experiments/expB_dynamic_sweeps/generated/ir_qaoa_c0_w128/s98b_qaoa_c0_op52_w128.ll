; ModuleID = 's98b_qaoa_c0_op52_w128Module'
source_filename = "s98b_qaoa_c0_op52_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op52_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond63 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond63, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid64 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid64, 1023
  %tmp.taskid2 = shl i64 %taskid64, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 6144
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid64, 2
  %tmp.taskid6 = and i64 %tmp.taskid5, -16384
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 32768
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 262144
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 294912
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000>, <4 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.0.0.11)
  %new.re.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000>, <4 x float> %new.re.0.0.10)
  %new.re.0.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.0.0.13)
  %new.im.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000>, <4 x float> %new.im.0.0.12)
  %new.im.0.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.0.0.15)
  %new.re.0.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>, <4 x float> %new.re.0.0.14)
  %new.re.0.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000>, <4 x float> %new.re.0.0.17)
  %new.im.0.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>, <4 x float> %new.im.0.0.16)
  %new.im.0.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000>, <4 x float> %new.im.0.0.19)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.18, <4 x float> %new.im.0.0.20, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.0.0, <float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000>
  %new.re.1.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.0.0, <float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000>
  %new.im.1.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>, <4 x float> %new.re.1.0.21)
  %new.re.1.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000>, <4 x float> %new.re.1.0.23)
  %new.im.1.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>, <4 x float> %new.im.1.0.22)
  %new.im.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000>, <4 x float> %new.im.1.0.25)
  %new.re.1.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>, <4 x float> %new.re.1.0.24)
  %new.re.1.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000>, <4 x float> %new.re.1.0.27)
  %new.im.1.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>, <4 x float> %new.im.1.0.26)
  %new.im.1.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000>, <4 x float> %new.im.1.0.29)
  %new.re.1.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000>, <4 x float> %new.re.1.0.28)
  %new.re.1.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.1.0.31)
  %new.im.1.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000>, <4 x float> %new.im.1.0.30)
  %new.im.1.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.1.0.33)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.32, <4 x float> %new.im.1.0.34, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.0.0, <float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000>
  %new.re.2.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.0.0, <float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000, float 0x3FBCEB2240000000>
  %new.im.2.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>, <4 x float> %new.re.2.0.35)
  %new.re.2.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000>, <4 x float> %new.re.2.0.37)
  %new.im.2.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>, <4 x float> %new.im.2.0.36)
  %new.im.2.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000>, <4 x float> %new.im.2.0.39)
  %new.re.2.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>, <4 x float> %new.re.2.0.38)
  %new.re.2.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000>, <4 x float> %new.re.2.0.41)
  %new.im.2.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>, <4 x float> %new.im.2.0.40)
  %new.im.2.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000>, <4 x float> %new.im.2.0.43)
  %new.re.2.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000>, <4 x float> %new.re.2.0.42)
  %new.re.2.0.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.2.0.45)
  %new.im.2.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000, float 0x3FBCEB2220000000>, <4 x float> %new.im.2.0.44)
  %new.im.2.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.2.0.47)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.46, <4 x float> %new.im.2.0.48, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.0.0, <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>
  %new.re.3.0.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000, float 0x3FAB9527C0000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.0.0, <float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000, float 0xBFC6B16D80000000>
  %new.im.3.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000, float 0xBFAB9527C0000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000>, <4 x float> %new.re.3.0.49)
  %new.re.3.0.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.3.0.51)
  %new.im.3.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000, float 0xBFBCEB2240000000>, <4 x float> %new.im.3.0.50)
  %new.im.3.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.3.0.53)
  %new.re.3.0.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000>, <4 x float> %new.re.3.0.52)
  %new.re.3.0.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000, float 0x3FD7CAC8A0000000>, <4 x float> %new.re.3.0.55)
  %new.im.3.0.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000, float 0xBFBCEB2220000000>, <4 x float> %new.im.3.0.54)
  %new.im.3.0.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000, float 0xBFD7CAC8A0000000>, <4 x float> %new.im.3.0.57)
  %new.re.3.0.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>, <4 x float> %new.re.3.0.56)
  %new.re.3.0.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000, float 0xBFCE51ACA0000000>, <4 x float> %new.re.3.0.59)
  %new.im.3.0.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000, float 0x3FE8F1C420000000>, <4 x float> %new.im.3.0.58)
  %new.im.3.0.62 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000, float 0x3FCE51ACA0000000>, <4 x float> %new.im.3.0.61)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.60, <4 x float> %new.im.3.0.62, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %taskid.next = add nsw i64 %taskid64, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
