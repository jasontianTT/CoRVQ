; ModuleID = 's98b_qaoa_rt_op32_w256Module'
source_filename = "s98b_qaoa_rt_op32_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op32_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.vec.0.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.01, i64 0
  %re.mat.vec.0.splat = shufflevector <8 x float> %re.mat.vec.0.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.0 = getelementptr i8, ptr %p.mat.arg, i64 4
  %im.mat.elem.02 = load float, ptr %im.mat.elem.0, align 4
  %im.mat.vec.0.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.02, i64 0
  %im.mat.vec.0.splat = shufflevector <8 x float> %im.mat.vec.0.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 40
  %re.mat.elem.53 = load float, ptr %re.mat.elem.5, align 4
  %re.mat.vec.5.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.53, i64 0
  %re.mat.vec.5.splat = shufflevector <8 x float> %re.mat.vec.5.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 44
  %im.mat.elem.54 = load float, ptr %im.mat.elem.5, align 4
  %im.mat.vec.5.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.54, i64 0
  %im.mat.vec.5.splat = shufflevector <8 x float> %im.mat.vec.5.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 80
  %re.mat.elem.105 = load float, ptr %re.mat.elem.10, align 4
  %re.mat.vec.10.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.105, i64 0
  %re.mat.vec.10.splat = shufflevector <8 x float> %re.mat.vec.10.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 84
  %im.mat.elem.106 = load float, ptr %im.mat.elem.10, align 4
  %im.mat.vec.10.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.106, i64 0
  %im.mat.vec.10.splat = shufflevector <8 x float> %im.mat.vec.10.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 120
  %re.mat.elem.157 = load float, ptr %re.mat.elem.15, align 4
  %re.mat.vec.15.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.157, i64 0
  %re.mat.vec.15.splat = shufflevector <8 x float> %re.mat.vec.15.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 124
  %im.mat.elem.158 = load float, ptr %im.mat.elem.15, align 4
  %im.mat.vec.15.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.158, i64 0
  %im.mat.vec.15.splat = shufflevector <8 x float> %im.mat.vec.15.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %cond20 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond20, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg11 = fneg <8 x float> %im.mat.vec.5.splat
  %a.neg14 = fneg <8 x float> %im.mat.vec.10.splat
  %a.neg17 = fneg <8 x float> %im.mat.vec.15.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid21 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %ptr.sv.begin = getelementptr <64 x float>, ptr %p.sv.arg, i64 %taskid21
  %sv.full.hi.0 = load <64 x float>, ptr %ptr.sv.begin, align 256
  %re.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 0, i32 2, i32 16, i32 18, i32 32, i32 34, i32 48, i32 50>
  %im.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 8, i32 10, i32 24, i32 26, i32 40, i32 42, i32 56, i32 58>
  %re.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 1, i32 3, i32 17, i32 19, i32 33, i32 35, i32 49, i32 51>
  %im.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 9, i32 11, i32 25, i32 27, i32 41, i32 43, i32 57, i32 59>
  %re.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 4, i32 6, i32 20, i32 22, i32 36, i32 38, i32 52, i32 54>
  %im.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 12, i32 14, i32 28, i32 30, i32 44, i32 46, i32 60, i32 62>
  %re.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 5, i32 7, i32 21, i32 23, i32 37, i32 39, i32 53, i32 55>
  %im.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 13, i32 15, i32 29, i32 31, i32 45, i32 47, i32 61, i32 63>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.9 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.10 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <8 x float> %re.mat.vec.5.splat, %re.0.1
  %new.re.0.1.12 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg11, <8 x float> %im.0.1, <8 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <8 x float> %re.mat.vec.5.splat, %im.0.1
  %new.im.0.1.13 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.5.splat, <8 x float> %re.0.1, <8 x float> %new.im.0.1.)
  %new.re.0.2. = fmul <8 x float> %re.mat.vec.10.splat, %re.0.2
  %new.re.0.2.15 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg14, <8 x float> %im.0.2, <8 x float> %new.re.0.2.)
  %new.im.0.2. = fmul <8 x float> %re.mat.vec.10.splat, %im.0.2
  %new.im.0.2.16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.10.splat, <8 x float> %re.0.2, <8 x float> %new.im.0.2.)
  %new.re.0.3. = fmul <8 x float> %re.mat.vec.15.splat, %re.0.3
  %new.re.0.3.18 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg17, <8 x float> %im.0.3, <8 x float> %new.re.0.3.)
  %new.im.0.3. = fmul <8 x float> %re.mat.vec.15.splat, %im.0.3
  %new.im.0.3.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.15.splat, <8 x float> %re.0.3, <8 x float> %new.im.0.3.)
  %re.merged.0.0 = shufflevector <8 x float> %new.re.0.0.9, <8 x float> %new.re.0.1.12, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.0 = shufflevector <8 x float> %new.im.0.0.10, <8 x float> %new.im.0.1.13, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.0.1 = shufflevector <8 x float> %new.re.0.2.15, <8 x float> %new.re.0.3.18, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.1 = shufflevector <8 x float> %new.im.0.2.16, <8 x float> %new.im.0.3.19, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.1.0 = shufflevector <16 x float> %re.merged.0.0, <16 x float> %re.merged.0.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %im.merged.1.0 = shufflevector <16 x float> %im.merged.0.0, <16 x float> %im.merged.0.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.0 = shufflevector <32 x float> %re.merged.1.0, <32 x float> %im.merged.1.0, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 256
  %taskid.next = add nsw i64 %taskid21, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
