; ModuleID = 's98b_qaoa_rt_op29_w256Module'
source_filename = "s98b_qaoa_rt_op29_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op29_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.9 = getelementptr i8, ptr %p.mat.arg, i64 72
  %re.mat.elem.93 = load float, ptr %re.mat.elem.9, align 4
  %re.mat.vec.9.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.93, i64 0
  %re.mat.vec.9.splat = shufflevector <8 x float> %re.mat.vec.9.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.9 = getelementptr i8, ptr %p.mat.arg, i64 76
  %im.mat.elem.94 = load float, ptr %im.mat.elem.9, align 4
  %im.mat.vec.9.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.94, i64 0
  %im.mat.vec.9.splat = shufflevector <8 x float> %im.mat.vec.9.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.18 = getelementptr i8, ptr %p.mat.arg, i64 144
  %re.mat.elem.185 = load float, ptr %re.mat.elem.18, align 4
  %re.mat.vec.18.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.185, i64 0
  %re.mat.vec.18.splat = shufflevector <8 x float> %re.mat.vec.18.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 216
  %re.mat.elem.276 = load float, ptr %re.mat.elem.27, align 4
  %re.mat.vec.27.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.276, i64 0
  %re.mat.vec.27.splat = shufflevector <8 x float> %re.mat.vec.27.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 288
  %re.mat.elem.367 = load float, ptr %re.mat.elem.36, align 4
  %re.mat.vec.36.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.367, i64 0
  %re.mat.vec.36.splat = shufflevector <8 x float> %re.mat.vec.36.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 360
  %re.mat.elem.458 = load float, ptr %re.mat.elem.45, align 4
  %re.mat.vec.45.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.458, i64 0
  %re.mat.vec.45.splat = shufflevector <8 x float> %re.mat.vec.45.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 432
  %re.mat.elem.549 = load float, ptr %re.mat.elem.54, align 4
  %re.mat.vec.54.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.549, i64 0
  %re.mat.vec.54.splat = shufflevector <8 x float> %re.mat.vec.54.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 436
  %im.mat.elem.5410 = load float, ptr %im.mat.elem.54, align 4
  %im.mat.vec.54.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.5410, i64 0
  %im.mat.vec.54.splat = shufflevector <8 x float> %im.mat.vec.54.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 504
  %re.mat.elem.6311 = load float, ptr %re.mat.elem.63, align 4
  %re.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.6311, i64 0
  %re.mat.vec.63.splat = shufflevector <8 x float> %re.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 508
  %im.mat.elem.6312 = load float, ptr %im.mat.elem.63, align 4
  %im.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.6312, i64 0
  %im.mat.vec.63.splat = shufflevector <8 x float> %im.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %cond33 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond33, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg18 = fneg <8 x float> %im.mat.vec.9.splat
  %a.neg21 = fneg <8 x float> %im.mat.vec.54.splat
  %a.neg24 = fneg <8 x float> %im.mat.vec.63.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid34 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid34, 255
  %tmp.taskid14 = shl i64 %taskid34, 1
  %tmp.taskid15 = and i64 %tmp.taskid14, -512
  %idx.begin = or disjoint i64 %tmp.taskid15, %tmp.taskid
  %ptr.sv.begin = getelementptr <64 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <64 x float>, ptr %ptr.sv.begin, align 256
  %re.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 0, i32 2, i32 16, i32 18, i32 32, i32 34, i32 48, i32 50>
  %im.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 8, i32 10, i32 24, i32 26, i32 40, i32 42, i32 56, i32 58>
  %re.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 1, i32 3, i32 17, i32 19, i32 33, i32 35, i32 49, i32 51>
  %im.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 9, i32 11, i32 25, i32 27, i32 41, i32 43, i32 57, i32 59>
  %re.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 4, i32 6, i32 20, i32 22, i32 36, i32 38, i32 52, i32 54>
  %im.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 12, i32 14, i32 28, i32 30, i32 44, i32 46, i32 60, i32 62>
  %re.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 5, i32 7, i32 21, i32 23, i32 37, i32 39, i32 53, i32 55>
  %im.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 13, i32 15, i32 29, i32 31, i32 45, i32 47, i32 61, i32 63>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.1 = load <64 x float>, ptr %ptr.sv.hi.1, align 256
  %re.1.0 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 0, i32 2, i32 16, i32 18, i32 32, i32 34, i32 48, i32 50>
  %im.1.0 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 8, i32 10, i32 24, i32 26, i32 40, i32 42, i32 56, i32 58>
  %re.1.1 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 1, i32 3, i32 17, i32 19, i32 33, i32 35, i32 49, i32 51>
  %im.1.1 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 9, i32 11, i32 25, i32 27, i32 41, i32 43, i32 57, i32 59>
  %re.1.2 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 4, i32 6, i32 20, i32 22, i32 36, i32 38, i32 52, i32 54>
  %im.1.2 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 12, i32 14, i32 28, i32 30, i32 44, i32 46, i32 60, i32 62>
  %re.1.3 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 5, i32 7, i32 21, i32 23, i32 37, i32 39, i32 53, i32 55>
  %im.1.3 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 13, i32 15, i32 29, i32 31, i32 45, i32 47, i32 61, i32 63>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.17 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <8 x float> %re.mat.vec.9.splat, %re.0.1
  %new.re.0.1.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg18, <8 x float> %im.0.1, <8 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <8 x float> %re.mat.vec.9.splat, %im.0.1
  %new.im.0.1.20 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.9.splat, <8 x float> %re.0.1, <8 x float> %new.im.0.1.)
  %new.re.0.2. = fmul <8 x float> %re.mat.vec.18.splat, %re.0.2
  %new.im.0.2. = fmul <8 x float> %re.mat.vec.18.splat, %im.0.2
  %new.re.0.3. = fmul <8 x float> %re.mat.vec.27.splat, %re.0.3
  %new.im.0.3. = fmul <8 x float> %re.mat.vec.27.splat, %im.0.3
  %re.merged.0.0 = shufflevector <8 x float> %new.re.0.0.16, <8 x float> %new.re.0.1.19, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.0 = shufflevector <8 x float> %new.im.0.0.17, <8 x float> %new.im.0.1.20, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.0.1 = shufflevector <8 x float> %new.re.0.2., <8 x float> %new.re.0.3., <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.1 = shufflevector <8 x float> %new.im.0.2., <8 x float> %new.im.0.3., <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.1.0 = shufflevector <16 x float> %re.merged.0.0, <16 x float> %re.merged.0.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %im.merged.1.0 = shufflevector <16 x float> %im.merged.0.0, <16 x float> %im.merged.0.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.0 = shufflevector <32 x float> %re.merged.1.0, <32 x float> %im.merged.1.0, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 256
  %new.re.1.0. = fmul <8 x float> %re.mat.vec.36.splat, %re.1.0
  %new.im.1.0. = fmul <8 x float> %re.mat.vec.36.splat, %im.1.0
  %new.re.1.1. = fmul <8 x float> %re.mat.vec.45.splat, %re.1.1
  %new.im.1.1. = fmul <8 x float> %re.mat.vec.45.splat, %im.1.1
  %new.re.1.2. = fmul <8 x float> %re.mat.vec.54.splat, %re.1.2
  %new.re.1.2.22 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg21, <8 x float> %im.1.2, <8 x float> %new.re.1.2.)
  %new.im.1.2. = fmul <8 x float> %re.mat.vec.54.splat, %im.1.2
  %new.im.1.2.23 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.54.splat, <8 x float> %re.1.2, <8 x float> %new.im.1.2.)
  %new.re.1.3. = fmul <8 x float> %re.mat.vec.63.splat, %re.1.3
  %new.re.1.3.25 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg24, <8 x float> %im.1.3, <8 x float> %new.re.1.3.)
  %new.im.1.3. = fmul <8 x float> %re.mat.vec.63.splat, %im.1.3
  %new.im.1.3.26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.63.splat, <8 x float> %re.1.3, <8 x float> %new.im.1.3.)
  %re.merged.0.027 = shufflevector <8 x float> %new.re.1.0., <8 x float> %new.re.1.1., <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.028 = shufflevector <8 x float> %new.im.1.0., <8 x float> %new.im.1.1., <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.0.129 = shufflevector <8 x float> %new.re.1.2.22, <8 x float> %new.re.1.3.25, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.130 = shufflevector <8 x float> %new.im.1.2.23, <8 x float> %new.im.1.3.26, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.1.031 = shufflevector <16 x float> %re.merged.0.027, <16 x float> %re.merged.0.129, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %im.merged.1.032 = shufflevector <16 x float> %im.merged.0.028, <16 x float> %im.merged.0.130, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.1 = shufflevector <32 x float> %re.merged.1.031, <32 x float> %im.merged.1.032, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 256
  %taskid.next = add nsw i64 %taskid34, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
