; ModuleID = 's98b_qaoa_rt_op49_w128Module'
source_filename = "s98b_qaoa_rt_op49_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op49_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.8 = getelementptr i8, ptr %p.mat.arg, i64 64
  %re.mat.elem.85 = load float, ptr %re.mat.elem.8, align 4
  %re.mat.vec.8.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.85, i64 0
  %re.mat.vec.8.splat = shufflevector <4 x float> %re.mat.vec.8.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.8 = getelementptr i8, ptr %p.mat.arg, i64 68
  %im.mat.elem.86 = load float, ptr %im.mat.elem.8, align 4
  %im.mat.vec.8.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.86, i64 0
  %im.mat.vec.8.splat = shufflevector <4 x float> %im.mat.vec.8.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.9 = getelementptr i8, ptr %p.mat.arg, i64 72
  %re.mat.elem.97 = load float, ptr %re.mat.elem.9, align 4
  %re.mat.vec.9.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.97, i64 0
  %re.mat.vec.9.splat = shufflevector <4 x float> %re.mat.vec.9.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.9 = getelementptr i8, ptr %p.mat.arg, i64 76
  %im.mat.elem.98 = load float, ptr %im.mat.elem.9, align 4
  %im.mat.vec.9.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.98, i64 0
  %im.mat.vec.9.splat = shufflevector <4 x float> %im.mat.vec.9.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.18 = getelementptr i8, ptr %p.mat.arg, i64 144
  %re.mat.elem.189 = load float, ptr %re.mat.elem.18, align 4
  %re.mat.vec.18.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.189, i64 0
  %re.mat.vec.18.splat = shufflevector <4 x float> %re.mat.vec.18.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.19 = getelementptr i8, ptr %p.mat.arg, i64 156
  %im.mat.elem.1910 = load float, ptr %im.mat.elem.19, align 4
  %im.mat.vec.19.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.1910, i64 0
  %im.mat.vec.19.splat = shufflevector <4 x float> %im.mat.vec.19.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.26 = getelementptr i8, ptr %p.mat.arg, i64 212
  %im.mat.elem.2611 = load float, ptr %im.mat.elem.26, align 4
  %im.mat.vec.26.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.2611, i64 0
  %im.mat.vec.26.splat = shufflevector <4 x float> %im.mat.vec.26.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 216
  %re.mat.elem.2712 = load float, ptr %re.mat.elem.27, align 4
  %re.mat.vec.27.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.2712, i64 0
  %re.mat.vec.27.splat = shufflevector <4 x float> %re.mat.vec.27.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 288
  %re.mat.elem.3613 = load float, ptr %re.mat.elem.36, align 4
  %re.mat.vec.36.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.3613, i64 0
  %re.mat.vec.36.splat = shufflevector <4 x float> %re.mat.vec.36.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.37 = getelementptr i8, ptr %p.mat.arg, i64 300
  %im.mat.elem.3714 = load float, ptr %im.mat.elem.37, align 4
  %im.mat.vec.37.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.3714, i64 0
  %im.mat.vec.37.splat = shufflevector <4 x float> %im.mat.vec.37.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.44 = getelementptr i8, ptr %p.mat.arg, i64 356
  %im.mat.elem.4415 = load float, ptr %im.mat.elem.44, align 4
  %im.mat.vec.44.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.4415, i64 0
  %im.mat.vec.44.splat = shufflevector <4 x float> %im.mat.vec.44.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 360
  %re.mat.elem.4516 = load float, ptr %re.mat.elem.45, align 4
  %re.mat.vec.45.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.4516, i64 0
  %re.mat.vec.45.splat = shufflevector <4 x float> %re.mat.vec.45.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 432
  %re.mat.elem.5417 = load float, ptr %re.mat.elem.54, align 4
  %re.mat.vec.54.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.5417, i64 0
  %re.mat.vec.54.splat = shufflevector <4 x float> %re.mat.vec.54.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 436
  %im.mat.elem.5418 = load float, ptr %im.mat.elem.54, align 4
  %im.mat.vec.54.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.5418, i64 0
  %im.mat.vec.54.splat = shufflevector <4 x float> %im.mat.vec.54.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.55 = getelementptr i8, ptr %p.mat.arg, i64 440
  %re.mat.elem.5519 = load float, ptr %re.mat.elem.55, align 4
  %re.mat.vec.55.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.5519, i64 0
  %re.mat.vec.55.splat = shufflevector <4 x float> %re.mat.vec.55.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.55 = getelementptr i8, ptr %p.mat.arg, i64 444
  %im.mat.elem.5520 = load float, ptr %im.mat.elem.55, align 4
  %im.mat.vec.55.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.5520, i64 0
  %im.mat.vec.55.splat = shufflevector <4 x float> %im.mat.vec.55.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.62 = getelementptr i8, ptr %p.mat.arg, i64 496
  %re.mat.elem.6221 = load float, ptr %re.mat.elem.62, align 4
  %re.mat.vec.62.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.6221, i64 0
  %re.mat.vec.62.splat = shufflevector <4 x float> %re.mat.vec.62.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.62 = getelementptr i8, ptr %p.mat.arg, i64 500
  %im.mat.elem.6222 = load float, ptr %im.mat.elem.62, align 4
  %im.mat.vec.62.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.6222, i64 0
  %im.mat.vec.62.splat = shufflevector <4 x float> %im.mat.vec.62.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %re.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 504
  %re.mat.elem.6323 = load float, ptr %re.mat.elem.63, align 4
  %re.mat.vec.63.splatinsert = insertelement <4 x float> poison, float %re.mat.elem.6323, i64 0
  %re.mat.vec.63.splat = shufflevector <4 x float> %re.mat.vec.63.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %im.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 508
  %im.mat.elem.6324 = load float, ptr %im.mat.elem.63, align 4
  %im.mat.vec.63.splatinsert = insertelement <4 x float> poison, float %im.mat.elem.6324, i64 0
  %im.mat.vec.63.splat = shufflevector <4 x float> %im.mat.vec.63.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %cond74 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond74, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <4 x float> %im.mat.vec.0.splat
  %a.neg34 = fneg <4 x float> %im.mat.vec.1.splat
  %a.neg38 = fneg <4 x float> %im.mat.vec.8.splat
  %a.neg42 = fneg <4 x float> %im.mat.vec.9.splat
  %a.neg46 = fneg <4 x float> %im.mat.vec.19.splat
  %a.neg49 = fneg <4 x float> %im.mat.vec.26.splat
  %a.neg52 = fneg <4 x float> %im.mat.vec.37.splat
  %a.neg55 = fneg <4 x float> %im.mat.vec.44.splat
  %a.neg58 = fneg <4 x float> %im.mat.vec.54.splat
  %a.neg62 = fneg <4 x float> %im.mat.vec.55.splat
  %a.neg66 = fneg <4 x float> %im.mat.vec.62.splat
  %a.neg70 = fneg <4 x float> %im.mat.vec.63.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid75 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid75, 15
  %tmp.taskid26 = shl i64 %taskid75, 2
  %tmp.taskid27 = and i64 %tmp.taskid26, 64
  %tmp.idx.begin28 = or disjoint i64 %tmp.taskid27, %tmp.taskid
  %tmp.taskid29 = shl i64 %taskid75, 3
  %tmp.taskid30 = and i64 %tmp.taskid29, -256
  %idx.begin = or disjoint i64 %tmp.idx.begin28, %tmp.taskid30
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 512
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 1536
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 4096
  %sv.full.hi.4 = load <8 x float>, ptr %ptr.sv.hi.4, align 32
  %re.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 4608
  %sv.full.hi.5 = load <8 x float>, ptr %ptr.sv.hi.5, align 32
  %re.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 5120
  %sv.full.hi.6 = load <8 x float>, ptr %ptr.sv.hi.6, align 32
  %re.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 5632
  %sv.full.hi.7 = load <8 x float>, ptr %ptr.sv.hi.7, align 32
  %re.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg, <4 x float> %im.0.0, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.0.splat, <4 x float> %re.0.0, <4 x float> %new.im.0.0.)
  %new.re.0.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.1.splat, <4 x float> %re.1.0, <4 x float> %new.re.0.0.31)
  %new.re.0.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg34, <4 x float> %im.1.0, <4 x float> %new.re.0.0.33)
  %new.im.0.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.1.splat, <4 x float> %im.1.0, <4 x float> %new.im.0.0.32)
  %new.im.0.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.1.splat, <4 x float> %re.1.0, <4 x float> %new.im.0.0.36)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.35, <4 x float> %new.im.0.0.37, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.mat.vec.8.splat, %re.0.0
  %new.re.1.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg38, <4 x float> %im.0.0, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %re.mat.vec.8.splat, %im.0.0
  %new.im.1.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.8.splat, <4 x float> %re.0.0, <4 x float> %new.im.1.0.)
  %new.re.1.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.9.splat, <4 x float> %re.1.0, <4 x float> %new.re.1.0.39)
  %new.re.1.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg42, <4 x float> %im.1.0, <4 x float> %new.re.1.0.41)
  %new.im.1.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.9.splat, <4 x float> %im.1.0, <4 x float> %new.im.1.0.40)
  %new.im.1.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.9.splat, <4 x float> %re.1.0, <4 x float> %new.im.1.0.44)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.43, <4 x float> %new.im.1.0.45, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.mat.vec.18.splat, %re.2.0
  %new.im.2.0. = fmul <4 x float> %re.mat.vec.18.splat, %im.2.0
  %new.re.2.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg46, <4 x float> %im.3.0, <4 x float> %new.re.2.0.)
  %new.im.2.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.19.splat, <4 x float> %re.3.0, <4 x float> %new.im.2.0.)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.47, <4 x float> %new.im.2.0.48, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %im.2.0, %a.neg49
  %new.im.3.0. = fmul <4 x float> %im.mat.vec.26.splat, %re.2.0
  %new.re.3.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.27.splat, <4 x float> %re.3.0, <4 x float> %new.re.3.0.)
  %new.im.3.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.27.splat, <4 x float> %im.3.0, <4 x float> %new.im.3.0.)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.50, <4 x float> %new.im.3.0.51, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %new.re.4.0. = fmul <4 x float> %re.mat.vec.36.splat, %re.4.0
  %new.im.4.0. = fmul <4 x float> %re.mat.vec.36.splat, %im.4.0
  %new.re.4.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg52, <4 x float> %im.5.0, <4 x float> %new.re.4.0.)
  %new.im.4.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.37.splat, <4 x float> %re.5.0, <4 x float> %new.im.4.0.)
  %amp.merged.hi.4 = shufflevector <4 x float> %new.re.4.0.53, <4 x float> %new.im.4.0.54, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 32
  %new.re.5.0. = fmul <4 x float> %im.4.0, %a.neg55
  %new.im.5.0. = fmul <4 x float> %im.mat.vec.44.splat, %re.4.0
  %new.re.5.0.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.45.splat, <4 x float> %re.5.0, <4 x float> %new.re.5.0.)
  %new.im.5.0.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.45.splat, <4 x float> %im.5.0, <4 x float> %new.im.5.0.)
  %amp.merged.hi.5 = shufflevector <4 x float> %new.re.5.0.56, <4 x float> %new.im.5.0.57, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 32
  %new.re.6.0. = fmul <4 x float> %re.mat.vec.54.splat, %re.6.0
  %new.re.6.0.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg58, <4 x float> %im.6.0, <4 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <4 x float> %re.mat.vec.54.splat, %im.6.0
  %new.im.6.0.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.54.splat, <4 x float> %re.6.0, <4 x float> %new.im.6.0.)
  %new.re.6.0.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.55.splat, <4 x float> %re.7.0, <4 x float> %new.re.6.0.59)
  %new.re.6.0.63 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg62, <4 x float> %im.7.0, <4 x float> %new.re.6.0.61)
  %new.im.6.0.64 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.55.splat, <4 x float> %im.7.0, <4 x float> %new.im.6.0.60)
  %new.im.6.0.65 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.55.splat, <4 x float> %re.7.0, <4 x float> %new.im.6.0.64)
  %amp.merged.hi.6 = shufflevector <4 x float> %new.re.6.0.63, <4 x float> %new.im.6.0.65, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 32
  %new.re.7.0. = fmul <4 x float> %re.mat.vec.62.splat, %re.6.0
  %new.re.7.0.67 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg66, <4 x float> %im.6.0, <4 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <4 x float> %re.mat.vec.62.splat, %im.6.0
  %new.im.7.0.68 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.62.splat, <4 x float> %re.6.0, <4 x float> %new.im.7.0.)
  %new.re.7.0.69 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.63.splat, <4 x float> %re.7.0, <4 x float> %new.re.7.0.67)
  %new.re.7.0.71 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %a.neg70, <4 x float> %im.7.0, <4 x float> %new.re.7.0.69)
  %new.im.7.0.72 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.mat.vec.63.splat, <4 x float> %im.7.0, <4 x float> %new.im.7.0.68)
  %new.im.7.0.73 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.mat.vec.63.splat, <4 x float> %re.7.0, <4 x float> %new.im.7.0.72)
  %amp.merged.hi.7 = shufflevector <4 x float> %new.re.7.0.71, <4 x float> %new.im.7.0.73, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 32
  %taskid.next = add nsw i64 %taskid75, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
