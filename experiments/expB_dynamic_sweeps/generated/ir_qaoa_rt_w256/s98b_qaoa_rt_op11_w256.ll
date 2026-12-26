; ModuleID = 's98b_qaoa_rt_op11_w256Module'
source_filename = "s98b_qaoa_rt_op11_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op11_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.18 = getelementptr i8, ptr %p.mat.arg, i64 144
  %re.mat.elem.184 = load float, ptr %re.mat.elem.18, align 4
  %re.mat.vec.18.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.184, i64 0
  %re.mat.vec.18.splat = shufflevector <8 x float> %re.mat.vec.18.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.18 = getelementptr i8, ptr %p.mat.arg, i64 148
  %im.mat.elem.185 = load float, ptr %im.mat.elem.18, align 4
  %im.mat.vec.18.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.185, i64 0
  %im.mat.vec.18.splat = shufflevector <8 x float> %im.mat.vec.18.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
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
  %im.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 364
  %im.mat.elem.459 = load float, ptr %im.mat.elem.45, align 4
  %im.mat.vec.45.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.459, i64 0
  %im.mat.vec.45.splat = shufflevector <8 x float> %im.mat.vec.45.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 432
  %re.mat.elem.5410 = load float, ptr %re.mat.elem.54, align 4
  %re.mat.vec.54.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.5410, i64 0
  %re.mat.vec.54.splat = shufflevector <8 x float> %re.mat.vec.54.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 504
  %re.mat.elem.6311 = load float, ptr %re.mat.elem.63, align 4
  %re.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.6311, i64 0
  %re.mat.vec.63.splat = shufflevector <8 x float> %re.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 508
  %im.mat.elem.6312 = load float, ptr %im.mat.elem.63, align 4
  %im.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.6312, i64 0
  %im.mat.vec.63.splat = shufflevector <8 x float> %im.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %cond36 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond36, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg21 = fneg <8 x float> %im.mat.vec.18.splat
  %a.neg26 = fneg <8 x float> %im.mat.vec.45.splat
  %a.neg31 = fneg <8 x float> %im.mat.vec.63.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid37 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid37, 1
  %tmp.taskid14 = shl i64 %taskid37, 1
  %tmp.taskid15 = and i64 %tmp.taskid14, 4
  %tmp.idx.begin16 = or disjoint i64 %tmp.taskid15, %tmp.taskid
  %tmp.taskid17 = shl i64 %taskid37, 2
  %tmp.taskid18 = and i64 %tmp.taskid17, -16
  %idx.begin = or disjoint i64 %tmp.idx.begin16, %tmp.taskid18
  %ptr.sv.begin = getelementptr <32 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <32 x float>, ptr %ptr.sv.begin, align 128
  %re.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 256
  %sv.full.hi.1 = load <32 x float>, ptr %ptr.sv.hi.1, align 128
  %re.1.0 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.1.0 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.1.1 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.1.1 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.2 = load <32 x float>, ptr %ptr.sv.hi.2, align 128
  %re.2.0 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.2.0 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.2.1 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.2.1 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 1280
  %sv.full.hi.3 = load <32 x float>, ptr %ptr.sv.hi.3, align 128
  %re.3.0 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.3.0 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.3.1 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.3.1 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.20 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <8 x float> %re.mat.vec.9.splat, %re.0.1
  %new.im.0.1. = fmul <8 x float> %re.mat.vec.9.splat, %im.0.1
  %re.merged.0.0 = shufflevector <8 x float> %new.re.0.0.19, <8 x float> %new.re.0.1., <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.0 = shufflevector <8 x float> %new.im.0.0.20, <8 x float> %new.im.0.1., <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.0 = shufflevector <16 x float> %re.merged.0.0, <16 x float> %im.merged.0.0, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 128
  %new.re.1.0. = fmul <8 x float> %re.mat.vec.18.splat, %re.1.0
  %new.re.1.0.22 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg21, <8 x float> %im.1.0, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %re.mat.vec.18.splat, %im.1.0
  %new.im.1.0.23 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.18.splat, <8 x float> %re.1.0, <8 x float> %new.im.1.0.)
  %new.re.1.1. = fmul <8 x float> %re.mat.vec.27.splat, %re.1.1
  %new.im.1.1. = fmul <8 x float> %re.mat.vec.27.splat, %im.1.1
  %re.merged.0.024 = shufflevector <8 x float> %new.re.1.0.22, <8 x float> %new.re.1.1., <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.025 = shufflevector <8 x float> %new.im.1.0.23, <8 x float> %new.im.1.1., <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.1 = shufflevector <16 x float> %re.merged.0.024, <16 x float> %im.merged.0.025, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 128
  %new.re.2.0. = fmul <8 x float> %re.mat.vec.36.splat, %re.2.0
  %new.im.2.0. = fmul <8 x float> %re.mat.vec.36.splat, %im.2.0
  %new.re.2.1. = fmul <8 x float> %re.mat.vec.45.splat, %re.2.1
  %new.re.2.1.27 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg26, <8 x float> %im.2.1, <8 x float> %new.re.2.1.)
  %new.im.2.1. = fmul <8 x float> %re.mat.vec.45.splat, %im.2.1
  %new.im.2.1.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.45.splat, <8 x float> %re.2.1, <8 x float> %new.im.2.1.)
  %re.merged.0.029 = shufflevector <8 x float> %new.re.2.0., <8 x float> %new.re.2.1.27, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.030 = shufflevector <8 x float> %new.im.2.0., <8 x float> %new.im.2.1.28, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.2 = shufflevector <16 x float> %re.merged.0.029, <16 x float> %im.merged.0.030, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 128
  %new.re.3.0. = fmul <8 x float> %re.mat.vec.54.splat, %re.3.0
  %new.im.3.0. = fmul <8 x float> %re.mat.vec.54.splat, %im.3.0
  %new.re.3.1. = fmul <8 x float> %re.mat.vec.63.splat, %re.3.1
  %new.re.3.1.32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg31, <8 x float> %im.3.1, <8 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <8 x float> %re.mat.vec.63.splat, %im.3.1
  %new.im.3.1.33 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.63.splat, <8 x float> %re.3.1, <8 x float> %new.im.3.1.)
  %re.merged.0.034 = shufflevector <8 x float> %new.re.3.0., <8 x float> %new.re.3.1.32, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.035 = shufflevector <8 x float> %new.im.3.0., <8 x float> %new.im.3.1.33, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.3 = shufflevector <16 x float> %re.merged.0.034, <16 x float> %im.merged.0.035, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 128
  %taskid.next = add nsw i64 %taskid37, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
