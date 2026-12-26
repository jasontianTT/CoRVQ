; ModuleID = 's98b_qaoa_rt_op21_w256Module'
source_filename = "s98b_qaoa_rt_op21_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op21_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 216
  %re.mat.elem.276 = load float, ptr %re.mat.elem.27, align 4
  %re.mat.vec.27.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.276, i64 0
  %re.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 288
  %re.mat.elem.367 = load float, ptr %re.mat.elem.36, align 4
  %re.mat.vec.36.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.367, i64 0
  %re.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 360
  %re.mat.elem.458 = load float, ptr %re.mat.elem.45, align 4
  %re.mat.vec.45.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.458, i64 0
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
  %cond30 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond30, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg21 = fneg <8 x float> %im.mat.vec.9.splat
  %a.neg24 = fneg <8 x float> %im.mat.vec.54.splat
  %a.neg27 = fneg <8 x float> %im.mat.vec.63.splat
  %0 = shufflevector <8 x float> %re.mat.vec.18.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %1 = shufflevector <8 x float> %re.mat.vec.27.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %2 = shufflevector <8 x float> %re.mat.vec.36.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %3 = shufflevector <8 x float> %re.mat.vec.45.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid31 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid31, 1
  %tmp.taskid14 = shl i64 %taskid31, 1
  %tmp.taskid15 = and i64 %tmp.taskid14, 124
  %tmp.idx.begin16 = or disjoint i64 %tmp.taskid15, %tmp.taskid
  %tmp.taskid17 = shl i64 %taskid31, 3
  %tmp.taskid18 = and i64 %tmp.taskid17, -512
  %idx.begin = or disjoint i64 %tmp.idx.begin16, %tmp.taskid18
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 128
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 8192
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 8320
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 16384
  %sv.full.hi.4 = load <16 x float>, ptr %ptr.sv.hi.4, align 64
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 16512
  %sv.full.hi.5 = load <16 x float>, ptr %ptr.sv.hi.5, align 64
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 24576
  %sv.full.hi.6 = load <16 x float>, ptr %ptr.sv.hi.6, align 64
  %re.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 24704
  %sv.full.hi.7 = load <16 x float>, ptr %ptr.sv.hi.7, align 64
  %re.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.20 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %amp.merged.hi.0 = shufflevector <8 x float> %new.re.0.0.19, <8 x float> %new.im.0.0.20, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <8 x float> %re.mat.vec.9.splat, %re.1.0
  %new.re.1.0.22 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg21, <8 x float> %im.1.0, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %re.mat.vec.9.splat, %im.1.0
  %new.im.1.0.23 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.9.splat, <8 x float> %re.1.0, <8 x float> %new.im.1.0.)
  %amp.merged.hi.1 = shufflevector <8 x float> %new.re.1.0.22, <8 x float> %new.im.1.0.23, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %amp.merged.hi.2 = fmul <16 x float> %0, %sv.full.hi.2
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %amp.merged.hi.3 = fmul <16 x float> %1, %sv.full.hi.3
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %amp.merged.hi.4 = fmul <16 x float> %2, %sv.full.hi.4
  store <16 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 64
  %amp.merged.hi.5 = fmul <16 x float> %3, %sv.full.hi.5
  store <16 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 64
  %new.re.6.0. = fmul <8 x float> %re.mat.vec.54.splat, %re.6.0
  %new.re.6.0.25 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg24, <8 x float> %im.6.0, <8 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <8 x float> %re.mat.vec.54.splat, %im.6.0
  %new.im.6.0.26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.54.splat, <8 x float> %re.6.0, <8 x float> %new.im.6.0.)
  %amp.merged.hi.6 = shufflevector <8 x float> %new.re.6.0.25, <8 x float> %new.im.6.0.26, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 64
  %new.re.7.0. = fmul <8 x float> %re.mat.vec.63.splat, %re.7.0
  %new.re.7.0.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg27, <8 x float> %im.7.0, <8 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <8 x float> %re.mat.vec.63.splat, %im.7.0
  %new.im.7.0.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.63.splat, <8 x float> %re.7.0, <8 x float> %new.im.7.0.)
  %amp.merged.hi.7 = shufflevector <8 x float> %new.re.7.0.28, <8 x float> %new.im.7.0.29, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 64
  %taskid.next = add nsw i64 %taskid31, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
