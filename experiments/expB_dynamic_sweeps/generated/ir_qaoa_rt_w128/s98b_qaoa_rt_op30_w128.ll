; ModuleID = 's98b_qaoa_rt_op30_w128Module'
source_filename = "s98b_qaoa_rt_op30_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op30_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.1 = getelementptr i8, ptr %p.mat.arg, i64 8
  %re.mat.elem.13 = load float, ptr %re.mat.elem.1, align 4
  %re.mat.vec.1.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.13, i64 0
  %re.mat.vec.1.splat = shufflevector <4 x float> %re.mat.vec.1.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.1 = getelementptr i8, ptr %p.mat.arg, i64 12
  %im.mat.elem.14 = load float, ptr %im.mat.elem.1, align 4
  %im.mat.vec.1.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.14, i64 0
  %im.mat.vec.1.splat = shufflevector <4 x float> %im.mat.vec.1.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.4 = getelementptr i8, ptr %p.mat.arg, i64 32
  %re.mat.elem.45 = load float, ptr %re.mat.elem.4, align 4
  %re.mat.vec.4.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.45, i64 0
  %re.mat.vec.4.splat = shufflevector <4 x float> %re.mat.vec.4.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.4 = getelementptr i8, ptr %p.mat.arg, i64 36
  %im.mat.elem.46 = load float, ptr %im.mat.elem.4, align 4
  %im.mat.vec.4.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.46, i64 0
  %im.mat.vec.4.splat = shufflevector <4 x float> %im.mat.vec.4.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 40
  %re.mat.elem.57 = load float, ptr %re.mat.elem.5, align 4
  %re.mat.vec.5.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.57, i64 0
  %re.mat.vec.5.splat = shufflevector <4 x float> %re.mat.vec.5.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 44
  %im.mat.elem.58 = load float, ptr %im.mat.elem.5, align 4
  %im.mat.vec.5.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.58, i64 0
  %im.mat.vec.5.splat = shufflevector <4 x float> %im.mat.vec.5.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 80
  %re.mat.elem.109 = load float, ptr %re.mat.elem.10, align 4
  %re.mat.vec.10.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.109, i64 0
  %re.mat.vec.10.splat = shufflevector <4 x float> %re.mat.vec.10.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 84
  %im.mat.elem.1010 = load float, ptr %im.mat.elem.10, align 4
  %im.mat.vec.10.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.1010, i64 0
  %im.mat.vec.10.splat = shufflevector <4 x float> %im.mat.vec.10.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.11 = getelementptr i8, ptr %p.mat.arg, i64 88
  %re.mat.elem.1111 = load float, ptr %re.mat.elem.11, align 4
  %re.mat.vec.11.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.1111, i64 0
  %re.mat.vec.11.splat = shufflevector <4 x float> %re.mat.vec.11.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.11 = getelementptr i8, ptr %p.mat.arg, i64 92
  %im.mat.elem.1112 = load float, ptr %im.mat.elem.11, align 4
  %im.mat.vec.11.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.1112, i64 0
  %im.mat.vec.11.splat = shufflevector <4 x float> %im.mat.vec.11.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.14 = getelementptr i8, ptr %p.mat.arg, i64 112
  %re.mat.elem.1413 = load float, ptr %re.mat.elem.14, align 4
  %re.mat.vec.14.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.1413, i64 0
  %re.mat.vec.14.splat = shufflevector <4 x float> %re.mat.vec.14.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.1414 = getelementptr i8, ptr %p.mat.arg, i64 116
  %im.mat.elem.1415 = load float, ptr %im.mat.elem.1414, align 4
  %im.mat.vec.14.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.1415, i64 0
  %im.mat.vec.14.splat = shufflevector <4 x float> %im.mat.vec.14.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 120
  %re.mat.elem.1516 = load float, ptr %re.mat.elem.15, align 4
  %re.mat.vec.15.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.1516, i64 0
  %re.mat.vec.15.splat = shufflevector <4 x float> %re.mat.vec.15.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 124
  %im.mat.elem.1517 = load float, ptr %im.mat.elem.15, align 4
  %im.mat.vec.15.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.1517, i64 0
  %im.mat.vec.15.splat = shufflevector <4 x float> %im.mat.vec.15.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %cond54 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond54, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <4 x float> %im.mat.vec.0.splat
  %a.neg24 = fneg <4 x float> %im.mat.vec.1.splat
  %a.neg28 = fneg <4 x float> %im.mat.vec.4.splat
  %a.neg32 = fneg <4 x float> %im.mat.vec.5.splat
  %a.neg36 = fneg <4 x float> %im.mat.vec.10.splat
  %a.neg40 = fneg <4 x float> %im.mat.vec.11.splat
  %a.neg44 = fneg <4 x float> %im.mat.vec.14.splat
  %a.neg48 = fneg <4 x float> %im.mat.vec.15.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid55 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid55, 4095
  %tmp.taskid19 = shl i64 %taskid55, 1
  %tmp.taskid20 = and i64 %tmp.taskid19, -8192
  %idx.begin = or disjoint i64 %tmp.taskid20, %tmp.taskid
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 0, i32 2, i32 8, i32 10>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 4, i32 6, i32 12, i32 14>
  %re.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 1, i32 3, i32 9, i32 11>
  %im.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 5, i32 7, i32 13, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 262144
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 0, i32 2, i32 8, i32 10>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 4, i32 6, i32 12, i32 14>
  %re.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 1, i32 3, i32 9, i32 11>
  %im.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 5, i32 7, i32 13, i32 15>
  %new.re.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg, <4 x float> %im.0.0, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.0.splat, <4 x float> %re.0.0, <4 x float> %new.im.0.0.)
  %new.re.0.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.1.splat, <4 x float> %re.0.1, <4 x float> %new.re.0.0.21)
  %new.re.0.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg24, <4 x float> %im.0.1, <4 x float> %new.re.0.0.23)
  %new.im.0.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.1.splat, <4 x float> %im.0.1, <4 x float> %new.im.0.0.22)
  %new.im.0.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.1.splat, <4 x float> %re.0.1, <4 x float> %new.im.0.0.26)
  %new.re.0.1. = fmul <4 x float> %re.mat.vec.4.splat, %re.0.0
  %new.re.0.1.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg28, <4 x float> %im.0.0, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %re.mat.vec.4.splat, %im.0.0
  %new.im.0.1.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.4.splat, <4 x float> %re.0.0, <4 x float> %new.im.0.1.)
  %new.re.0.1.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.5.splat, <4 x float> %re.0.1, <4 x float> %new.re.0.1.29)
  %new.re.0.1.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg32, <4 x float> %im.0.1, <4 x float> %new.re.0.1.31)
  %new.im.0.1.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.5.splat, <4 x float> %im.0.1, <4 x float> %new.im.0.1.30)
  %new.im.0.1.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.5.splat, <4 x float> %re.0.1, <4 x float> %new.im.0.1.34)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.25, <4 x float> %new.re.0.1.33, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.27, <4 x float> %new.im.0.1.35, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <4 x float> %re.mat.vec.10.splat, %re.1.0
  %new.re.1.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg36, <4 x float> %im.1.0, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %re.mat.vec.10.splat, %im.1.0
  %new.im.1.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.10.splat, <4 x float> %re.1.0, <4 x float> %new.im.1.0.)
  %new.re.1.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.11.splat, <4 x float> %re.1.1, <4 x float> %new.re.1.0.37)
  %new.re.1.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg40, <4 x float> %im.1.1, <4 x float> %new.re.1.0.39)
  %new.im.1.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.11.splat, <4 x float> %im.1.1, <4 x float> %new.im.1.0.38)
  %new.im.1.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.11.splat, <4 x float> %re.1.1, <4 x float> %new.im.1.0.42)
  %new.re.1.1. = fmul <4 x float> %re.mat.vec.14.splat, %re.1.0
  %new.re.1.1.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg44, <4 x float> %im.1.0, <4 x float> %new.re.1.1.)
  %new.im.1.1. = fmul <4 x float> %re.mat.vec.14.splat, %im.1.0
  %new.im.1.1.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.14.splat, <4 x float> %re.1.0, <4 x float> %new.im.1.1.)
  %new.re.1.1.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.15.splat, <4 x float> %re.1.1, <4 x float> %new.re.1.1.45)
  %new.re.1.1.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg48, <4 x float> %im.1.1, <4 x float> %new.re.1.1.47)
  %new.im.1.1.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.15.splat, <4 x float> %im.1.1, <4 x float> %new.im.1.1.46)
  %new.im.1.1.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.15.splat, <4 x float> %re.1.1, <4 x float> %new.im.1.1.50)
  %re.merged.0.052 = shufflevector <4 x float> %new.re.1.0.41, <4 x float> %new.re.1.1.49, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.053 = shufflevector <4 x float> %new.im.1.0.43, <4 x float> %new.im.1.1.51, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.1 = shufflevector <8 x float> %re.merged.0.052, <8 x float> %im.merged.0.053, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %taskid.next = add nsw i64 %taskid55, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
