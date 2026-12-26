; ModuleID = 's98b_qaoa_rt_op19_w256Module'
source_filename = "s98b_qaoa_rt_op19_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op19_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.1 = getelementptr i8, ptr %p.mat.arg, i64 8
  %re.mat.elem.13 = load float, ptr %re.mat.elem.1, align 4
  %re.mat.vec.1.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.13, i64 0
  %re.mat.vec.1.splat = shufflevector <8 x float> %re.mat.vec.1.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.1 = getelementptr i8, ptr %p.mat.arg, i64 12
  %im.mat.elem.14 = load float, ptr %im.mat.elem.1, align 4
  %im.mat.vec.1.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.14, i64 0
  %im.mat.vec.1.splat = shufflevector <8 x float> %im.mat.vec.1.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.4 = getelementptr i8, ptr %p.mat.arg, i64 32
  %re.mat.elem.45 = load float, ptr %re.mat.elem.4, align 4
  %re.mat.vec.4.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.45, i64 0
  %re.mat.vec.4.splat = shufflevector <8 x float> %re.mat.vec.4.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.4 = getelementptr i8, ptr %p.mat.arg, i64 36
  %im.mat.elem.46 = load float, ptr %im.mat.elem.4, align 4
  %im.mat.vec.4.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.46, i64 0
  %im.mat.vec.4.splat = shufflevector <8 x float> %im.mat.vec.4.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 40
  %re.mat.elem.57 = load float, ptr %re.mat.elem.5, align 4
  %re.mat.vec.5.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.57, i64 0
  %re.mat.vec.5.splat = shufflevector <8 x float> %re.mat.vec.5.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.5 = getelementptr i8, ptr %p.mat.arg, i64 44
  %im.mat.elem.58 = load float, ptr %im.mat.elem.5, align 4
  %im.mat.vec.5.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.58, i64 0
  %im.mat.vec.5.splat = shufflevector <8 x float> %im.mat.vec.5.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 80
  %re.mat.elem.109 = load float, ptr %re.mat.elem.10, align 4
  %re.mat.vec.10.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.109, i64 0
  %re.mat.vec.10.splat = shufflevector <8 x float> %re.mat.vec.10.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.10 = getelementptr i8, ptr %p.mat.arg, i64 84
  %im.mat.elem.1010 = load float, ptr %im.mat.elem.10, align 4
  %im.mat.vec.10.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.1010, i64 0
  %im.mat.vec.10.splat = shufflevector <8 x float> %im.mat.vec.10.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.11 = getelementptr i8, ptr %p.mat.arg, i64 88
  %re.mat.elem.1111 = load float, ptr %re.mat.elem.11, align 4
  %re.mat.vec.11.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.1111, i64 0
  %re.mat.vec.11.splat = shufflevector <8 x float> %re.mat.vec.11.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.11 = getelementptr i8, ptr %p.mat.arg, i64 92
  %im.mat.elem.1112 = load float, ptr %im.mat.elem.11, align 4
  %im.mat.vec.11.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.1112, i64 0
  %im.mat.vec.11.splat = shufflevector <8 x float> %im.mat.vec.11.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.14 = getelementptr i8, ptr %p.mat.arg, i64 112
  %re.mat.elem.1413 = load float, ptr %re.mat.elem.14, align 4
  %re.mat.vec.14.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.1413, i64 0
  %re.mat.vec.14.splat = shufflevector <8 x float> %re.mat.vec.14.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.1414 = getelementptr i8, ptr %p.mat.arg, i64 116
  %im.mat.elem.1415 = load float, ptr %im.mat.elem.1414, align 4
  %im.mat.vec.14.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.1415, i64 0
  %im.mat.vec.14.splat = shufflevector <8 x float> %im.mat.vec.14.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 120
  %re.mat.elem.1516 = load float, ptr %re.mat.elem.15, align 4
  %re.mat.vec.15.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.1516, i64 0
  %re.mat.vec.15.splat = shufflevector <8 x float> %re.mat.vec.15.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.15 = getelementptr i8, ptr %p.mat.arg, i64 124
  %im.mat.elem.1517 = load float, ptr %im.mat.elem.15, align 4
  %im.mat.vec.15.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.1517, i64 0
  %im.mat.vec.15.splat = shufflevector <8 x float> %im.mat.vec.15.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %cond55 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond55, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg27 = fneg <8 x float> %im.mat.vec.1.splat
  %a.neg31 = fneg <8 x float> %im.mat.vec.4.splat
  %a.neg35 = fneg <8 x float> %im.mat.vec.5.splat
  %a.neg39 = fneg <8 x float> %im.mat.vec.10.splat
  %a.neg43 = fneg <8 x float> %im.mat.vec.11.splat
  %a.neg47 = fneg <8 x float> %im.mat.vec.14.splat
  %a.neg51 = fneg <8 x float> %im.mat.vec.15.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid56 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid56, 31
  %tmp.taskid19 = shl i64 %taskid56, 1
  %tmp.taskid20 = and i64 %tmp.taskid19, 960
  %tmp.idx.begin21 = or disjoint i64 %tmp.taskid20, %tmp.taskid
  %tmp.taskid22 = shl i64 %taskid56, 2
  %tmp.taskid23 = and i64 %tmp.taskid22, -2048
  %idx.begin = or disjoint i64 %tmp.idx.begin21, %tmp.taskid23
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 2048
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 67584
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.24 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.25 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %new.re.0.0.26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.1.splat, <8 x float> %re.1.0, <8 x float> %new.re.0.0.24)
  %new.re.0.0.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg27, <8 x float> %im.1.0, <8 x float> %new.re.0.0.26)
  %new.im.0.0.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.1.splat, <8 x float> %im.1.0, <8 x float> %new.im.0.0.25)
  %new.im.0.0.30 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.1.splat, <8 x float> %re.1.0, <8 x float> %new.im.0.0.29)
  %amp.merged.hi.0 = shufflevector <8 x float> %new.re.0.0.28, <8 x float> %new.im.0.0.30, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <8 x float> %re.mat.vec.4.splat, %re.0.0
  %new.re.1.0.32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg31, <8 x float> %im.0.0, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %re.mat.vec.4.splat, %im.0.0
  %new.im.1.0.33 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.4.splat, <8 x float> %re.0.0, <8 x float> %new.im.1.0.)
  %new.re.1.0.34 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.5.splat, <8 x float> %re.1.0, <8 x float> %new.re.1.0.32)
  %new.re.1.0.36 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg35, <8 x float> %im.1.0, <8 x float> %new.re.1.0.34)
  %new.im.1.0.37 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.5.splat, <8 x float> %im.1.0, <8 x float> %new.im.1.0.33)
  %new.im.1.0.38 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.5.splat, <8 x float> %re.1.0, <8 x float> %new.im.1.0.37)
  %amp.merged.hi.1 = shufflevector <8 x float> %new.re.1.0.36, <8 x float> %new.im.1.0.38, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0. = fmul <8 x float> %re.mat.vec.10.splat, %re.2.0
  %new.re.2.0.40 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg39, <8 x float> %im.2.0, <8 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <8 x float> %re.mat.vec.10.splat, %im.2.0
  %new.im.2.0.41 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.10.splat, <8 x float> %re.2.0, <8 x float> %new.im.2.0.)
  %new.re.2.0.42 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.11.splat, <8 x float> %re.3.0, <8 x float> %new.re.2.0.40)
  %new.re.2.0.44 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg43, <8 x float> %im.3.0, <8 x float> %new.re.2.0.42)
  %new.im.2.0.45 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.11.splat, <8 x float> %im.3.0, <8 x float> %new.im.2.0.41)
  %new.im.2.0.46 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.11.splat, <8 x float> %re.3.0, <8 x float> %new.im.2.0.45)
  %amp.merged.hi.2 = shufflevector <8 x float> %new.re.2.0.44, <8 x float> %new.im.2.0.46, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <8 x float> %re.mat.vec.14.splat, %re.2.0
  %new.re.3.0.48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg47, <8 x float> %im.2.0, <8 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <8 x float> %re.mat.vec.14.splat, %im.2.0
  %new.im.3.0.49 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.14.splat, <8 x float> %re.2.0, <8 x float> %new.im.3.0.)
  %new.re.3.0.50 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.15.splat, <8 x float> %re.3.0, <8 x float> %new.re.3.0.48)
  %new.re.3.0.52 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg51, <8 x float> %im.3.0, <8 x float> %new.re.3.0.50)
  %new.im.3.0.53 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.15.splat, <8 x float> %im.3.0, <8 x float> %new.im.3.0.49)
  %new.im.3.0.54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.15.splat, <8 x float> %re.3.0, <8 x float> %new.im.3.0.53)
  %amp.merged.hi.3 = shufflevector <8 x float> %new.re.3.0.52, <8 x float> %new.im.3.0.54, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %taskid.next = add nsw i64 %taskid56, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
