; ModuleID = 's98b_qaoa_rt_op32_w128Module'
source_filename = "s98b_qaoa_rt_op32_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op32_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %p.p.mat.arg = getelementptr i8, ptr %func.arg, i64 24
  %p.mat.arg = load ptr, ptr %p.p.mat.arg, align 8
  %re.mat.elem.01 = load float, ptr %p.mat.arg, align 4
  %re.mat.vec.0.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.01, i64 0
  %re.mat.vec.0.splat = shufflevector <4 x float> %re.mat.vec.0.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.0 = getelementptr i8, ptr %p.mat.arg, i64 4
  %im.mat.elem.02 = load float, ptr %im.mat.elem.0, align 4
  %im.mat.vec.0.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.02, i64 0
  %im.mat.vec.0.splat = shufflevector <4 x float> %im.mat.vec.0.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 40
  %re.mat.elem.53 = load float, ptr %re.mat.elem.5, align 4
  %re.mat.vec.5.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.53, i64 0
  %re.mat.vec.5.splat = shufflevector <4 x float> %re.mat.vec.5.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 44
  %im.mat.elem.54 = load float, ptr %im.mat.elem.5, align 4
  %im.mat.vec.5.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.54, i64 0
  %im.mat.vec.5.splat = shufflevector <4 x float> %im.mat.vec.5.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 80
  %re.mat.elem.105 = load float, ptr %re.mat.elem.10, align 4
  %re.mat.vec.10.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.105, i64 0
  %re.mat.vec.10.splat = shufflevector <4 x float> %re.mat.vec.10.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 84
  %im.mat.elem.106 = load float, ptr %im.mat.elem.10, align 4
  %im.mat.vec.10.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.106, i64 0
  %im.mat.vec.10.splat = shufflevector <4 x float> %im.mat.vec.10.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 120
  %re.mat.elem.157 = load float, ptr %re.mat.elem.15, align 4
  %re.mat.vec.15.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.157, i64 0
  %re.mat.vec.15.splat = shufflevector <4 x float> %re.mat.vec.15.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 124
  %im.mat.elem.158 = load float, ptr %im.mat.elem.15, align 4
  %im.mat.vec.15.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.158, i64 0
  %im.mat.vec.15.splat = shufflevector <4 x float> %im.mat.vec.15.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %cond20 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond20, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <4 x float> %im.mat.vec.0.splat
  %a.neg11 = fneg <4 x float> %im.mat.vec.5.splat
  %a.neg14 = fneg <4 x float> %im.mat.vec.10.splat
  %a.neg17 = fneg <4 x float> %im.mat.vec.15.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid21 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %ptr.sv.begin = getelementptr <32 x float>, ptr %p.sv.arg, i64 %taskid21
  %sv.full.hi.0 = load <32 x float>, ptr %ptr.sv.begin, align 128
  %re.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 0, i32 2, i32 16, i32 18>
  %im.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 4, i32 6, i32 20, i32 22>
  %re.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 1, i32 3, i32 17, i32 19>
  %im.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 5, i32 7, i32 21, i32 23>
  %re.0.2 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 8, i32 10, i32 24, i32 26>
  %im.0.2 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 12, i32 14, i32 28, i32 30>
  %re.0.3 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 9, i32 11, i32 25, i32 27>
  %im.0.3 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 13, i32 15, i32 29, i32 31>
  %new.re.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg, <4 x float> %im.0.0, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.0.splat, <4 x float> %re.0.0, <4 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <4 x float> %re.mat.vec.5.splat, %re.0.1
  %new.re.0.1.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg11, <4 x float> %im.0.1, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %re.mat.vec.5.splat, %im.0.1
  %new.im.0.1.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.5.splat, <4 x float> %re.0.1, <4 x float> %new.im.0.1.)
  %new.re.0.2. = fmul <4 x float> %re.mat.vec.10.splat, %re.0.2
  %new.re.0.2.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg14, <4 x float> %im.0.2, <4 x float> %new.re.0.2.)
  %new.im.0.2. = fmul <4 x float> %re.mat.vec.10.splat, %im.0.2
  %new.im.0.2.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.10.splat, <4 x float> %re.0.2, <4 x float> %new.im.0.2.)
  %new.re.0.3. = fmul <4 x float> %re.mat.vec.15.splat, %re.0.3
  %new.re.0.3.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg17, <4 x float> %im.0.3, <4 x float> %new.re.0.3.)
  %new.im.0.3. = fmul <4 x float> %re.mat.vec.15.splat, %im.0.3
  %new.im.0.3.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.15.splat, <4 x float> %re.0.3, <4 x float> %new.im.0.3.)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.9, <4 x float> %new.re.0.1.12, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.10, <4 x float> %new.im.0.1.13, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.0.1 = shufflevector <4 x float> %new.re.0.2.15, <4 x float> %new.re.0.3.18, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.1 = shufflevector <4 x float> %new.im.0.2.16, <4 x float> %new.im.0.3.19, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.1.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %re.merged.0.1, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %im.merged.1.0 = shufflevector <8 x float> %im.merged.0.0, <8 x float> %im.merged.0.1, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %amp.merged.hi.0 = shufflevector <16 x float> %re.merged.1.0, <16 x float> %im.merged.1.0, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 128
  %taskid.next = add nsw i64 %taskid21, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
