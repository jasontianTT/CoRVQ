; ModuleID = 's98b_qaoa_rt_op14_w128Module'
source_filename = "s98b_qaoa_rt_op14_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op14_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %cond26 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond26, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <4 x float> %im.mat.vec.0.splat
  %a.neg17 = fneg <4 x float> %im.mat.vec.5.splat
  %a.neg20 = fneg <4 x float> %im.mat.vec.10.splat
  %a.neg23 = fneg <4 x float> %im.mat.vec.15.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid27 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid27, 1
  %tmp.taskid10 = shl i64 %taskid27, 1
  %tmp.taskid11 = and i64 %tmp.taskid10, 60
  %tmp.idx.begin12 = or disjoint i64 %tmp.taskid11, %tmp.taskid
  %tmp.taskid13 = shl i64 %taskid27, 2
  %tmp.taskid14 = and i64 %tmp.taskid13, -128
  %idx.begin = or disjoint i64 %tmp.idx.begin12, %tmp.taskid14
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 64
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 2048
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 2112
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg, <4 x float> %im.0.0, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.0.splat, <4 x float> %re.0.0, <4 x float> %new.im.0.0.)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.15, <4 x float> %new.im.0.0.16, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.mat.vec.5.splat, %re.1.0
  %new.re.1.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg17, <4 x float> %im.1.0, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %re.mat.vec.5.splat, %im.1.0
  %new.im.1.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.5.splat, <4 x float> %re.1.0, <4 x float> %new.im.1.0.)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.18, <4 x float> %new.im.1.0.19, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.mat.vec.10.splat, %re.2.0
  %new.re.2.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg20, <4 x float> %im.2.0, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %re.mat.vec.10.splat, %im.2.0
  %new.im.2.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.10.splat, <4 x float> %re.2.0, <4 x float> %new.im.2.0.)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.21, <4 x float> %new.im.2.0.22, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.mat.vec.15.splat, %re.3.0
  %new.re.3.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg23, <4 x float> %im.3.0, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %re.mat.vec.15.splat, %im.3.0
  %new.im.3.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.15.splat, <4 x float> %re.3.0, <4 x float> %new.im.3.0.)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.24, <4 x float> %new.im.3.0.25, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %taskid.next = add nsw i64 %taskid27, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
