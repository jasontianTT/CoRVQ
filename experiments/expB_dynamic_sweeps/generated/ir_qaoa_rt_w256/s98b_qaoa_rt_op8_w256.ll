; ModuleID = 's98b_qaoa_rt_op8_w256Module'
source_filename = "s98b_qaoa_rt_op8_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_rt_op8_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %re.mat.elem.4 = getelementptr i8, ptr %p.mat.arg, i64 32
  %re.mat.elem.43 = load float, ptr %re.mat.elem.4, align 4
  %re.mat.vec.4.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.43, i64 0
  %re.mat.vec.4.splat = shufflevector <8 x float> %re.mat.vec.4.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.4 = getelementptr i8, ptr %p.mat.arg, i64 36
  %im.mat.elem.44 = load float, ptr %im.mat.elem.4, align 4
  %im.mat.vec.4.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.44, i64 0
  %im.mat.vec.4.splat = shufflevector <8 x float> %im.mat.vec.4.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.9 = getelementptr i8, ptr %p.mat.arg, i64 72
  %re.mat.elem.95 = load float, ptr %re.mat.elem.9, align 4
  %re.mat.vec.9.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.95, i64 0
  %re.mat.elem.13 = getelementptr i8, ptr %p.mat.arg, i64 104
  %re.mat.elem.136 = load float, ptr %re.mat.elem.13, align 4
  %re.mat.vec.13.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.136, i64 0
  %re.mat.elem.18 = getelementptr i8, ptr %p.mat.arg, i64 144
  %re.mat.elem.187 = load float, ptr %re.mat.elem.18, align 4
  %re.mat.vec.18.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.187, i64 0
  %re.mat.elem.22 = getelementptr i8, ptr %p.mat.arg, i64 176
  %re.mat.elem.228 = load float, ptr %re.mat.elem.22, align 4
  %re.mat.vec.22.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.228, i64 0
  %re.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 216
  %re.mat.elem.279 = load float, ptr %re.mat.elem.27, align 4
  %re.mat.vec.27.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.279, i64 0
  %re.mat.vec.27.splat = shufflevector <8 x float> %re.mat.vec.27.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 220
  %im.mat.elem.2710 = load float, ptr %im.mat.elem.27, align 4
  %im.mat.vec.27.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.2710, i64 0
  %im.mat.vec.27.splat = shufflevector <8 x float> %im.mat.vec.27.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.31 = getelementptr i8, ptr %p.mat.arg, i64 248
  %re.mat.elem.3111 = load float, ptr %re.mat.elem.31, align 4
  %re.mat.vec.31.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.3111, i64 0
  %re.mat.vec.31.splat = shufflevector <8 x float> %re.mat.vec.31.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.31 = getelementptr i8, ptr %p.mat.arg, i64 252
  %im.mat.elem.3112 = load float, ptr %im.mat.elem.31, align 4
  %im.mat.vec.31.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.3112, i64 0
  %im.mat.vec.31.splat = shufflevector <8 x float> %im.mat.vec.31.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.32 = getelementptr i8, ptr %p.mat.arg, i64 256
  %re.mat.elem.3213 = load float, ptr %re.mat.elem.32, align 4
  %re.mat.vec.32.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.3213, i64 0
  %re.mat.vec.32.splat = shufflevector <8 x float> %re.mat.vec.32.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.32 = getelementptr i8, ptr %p.mat.arg, i64 260
  %im.mat.elem.3214 = load float, ptr %im.mat.elem.32, align 4
  %im.mat.vec.32.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.3214, i64 0
  %im.mat.vec.32.splat = shufflevector <8 x float> %im.mat.vec.32.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 288
  %re.mat.elem.3615 = load float, ptr %re.mat.elem.36, align 4
  %re.mat.vec.36.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.3615, i64 0
  %re.mat.vec.36.splat = shufflevector <8 x float> %re.mat.vec.36.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 292
  %im.mat.elem.3616 = load float, ptr %im.mat.elem.36, align 4
  %im.mat.vec.36.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.3616, i64 0
  %im.mat.vec.36.splat = shufflevector <8 x float> %im.mat.vec.36.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.41 = getelementptr i8, ptr %p.mat.arg, i64 328
  %re.mat.elem.4117 = load float, ptr %re.mat.elem.41, align 4
  %re.mat.vec.41.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.4117, i64 0
  %re.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 360
  %re.mat.elem.4518 = load float, ptr %re.mat.elem.45, align 4
  %re.mat.vec.45.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.4518, i64 0
  %re.mat.elem.50 = getelementptr i8, ptr %p.mat.arg, i64 400
  %re.mat.elem.5019 = load float, ptr %re.mat.elem.50, align 4
  %re.mat.vec.50.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.5019, i64 0
  %re.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 432
  %re.mat.elem.5420 = load float, ptr %re.mat.elem.54, align 4
  %re.mat.vec.54.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.5420, i64 0
  %re.mat.elem.59 = getelementptr i8, ptr %p.mat.arg, i64 472
  %re.mat.elem.5921 = load float, ptr %re.mat.elem.59, align 4
  %re.mat.vec.59.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.5921, i64 0
  %re.mat.vec.59.splat = shufflevector <8 x float> %re.mat.vec.59.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.59 = getelementptr i8, ptr %p.mat.arg, i64 476
  %im.mat.elem.5922 = load float, ptr %im.mat.elem.59, align 4
  %im.mat.vec.59.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.5922, i64 0
  %im.mat.vec.59.splat = shufflevector <8 x float> %im.mat.vec.59.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 504
  %re.mat.elem.6323 = load float, ptr %re.mat.elem.63, align 4
  %re.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.6323, i64 0
  %re.mat.vec.63.splat = shufflevector <8 x float> %re.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 508
  %im.mat.elem.6324 = load float, ptr %im.mat.elem.63, align 4
  %im.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.6324, i64 0
  %im.mat.vec.63.splat = shufflevector <8 x float> %im.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %cond67 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond67, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg31 = fneg <8 x float> %im.mat.vec.4.splat
  %a.neg39 = fneg <8 x float> %im.mat.vec.27.splat
  %a.neg43 = fneg <8 x float> %im.mat.vec.31.splat
  %a.neg47 = fneg <8 x float> %im.mat.vec.32.splat
  %a.neg51 = fneg <8 x float> %im.mat.vec.36.splat
  %a.neg59 = fneg <8 x float> %im.mat.vec.59.splat
  %a.neg63 = fneg <8 x float> %im.mat.vec.63.splat
  %0 = shufflevector <8 x float> %re.mat.vec.13.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %1 = shufflevector <8 x float> %re.mat.vec.9.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %2 = shufflevector <8 x float> %re.mat.vec.22.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %3 = shufflevector <8 x float> %re.mat.vec.18.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %4 = shufflevector <8 x float> %re.mat.vec.45.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %5 = shufflevector <8 x float> %re.mat.vec.41.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %6 = shufflevector <8 x float> %re.mat.vec.54.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  %7 = shufflevector <8 x float> %re.mat.vec.50.splatinsert, <8 x float> poison, <16 x i32> zeroinitializer
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid68 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid68, 3
  %tmp.taskid26 = shl i64 %taskid68, 3
  %tmp.taskid27 = and i64 %tmp.taskid26, -32
  %idx.begin = or disjoint i64 %tmp.taskid27, %tmp.taskid
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 256
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 512
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 768
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.4 = load <16 x float>, ptr %ptr.sv.hi.4, align 64
  %re.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 1280
  %sv.full.hi.5 = load <16 x float>, ptr %ptr.sv.hi.5, align 64
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 1536
  %sv.full.hi.6 = load <16 x float>, ptr %ptr.sv.hi.6, align 64
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 1792
  %sv.full.hi.7 = load <16 x float>, ptr %ptr.sv.hi.7, align 64
  %re.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %new.re.0.0.30 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.4.splat, <8 x float> %re.4.0, <8 x float> %new.re.0.0.28)
  %new.re.0.0.32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg31, <8 x float> %im.4.0, <8 x float> %new.re.0.0.30)
  %new.im.0.0.33 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.4.splat, <8 x float> %im.4.0, <8 x float> %new.im.0.0.29)
  %new.im.0.0.34 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.4.splat, <8 x float> %re.4.0, <8 x float> %new.im.0.0.33)
  %amp.merged.hi.0 = shufflevector <8 x float> %new.re.0.0.32, <8 x float> %new.im.0.0.34, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %8 = fmul <16 x float> %1, %sv.full.hi.1
  %amp.merged.hi.1 = tail call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %0, <16 x float> %sv.full.hi.5, <16 x float> %8)
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %9 = fmul <16 x float> %3, %sv.full.hi.2
  %amp.merged.hi.2 = tail call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %2, <16 x float> %sv.full.hi.6, <16 x float> %9)
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <8 x float> %re.mat.vec.27.splat, %re.3.0
  %new.re.3.0.40 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg39, <8 x float> %im.3.0, <8 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <8 x float> %re.mat.vec.27.splat, %im.3.0
  %new.im.3.0.41 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.27.splat, <8 x float> %re.3.0, <8 x float> %new.im.3.0.)
  %new.re.3.0.42 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.31.splat, <8 x float> %re.7.0, <8 x float> %new.re.3.0.40)
  %new.re.3.0.44 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg43, <8 x float> %im.7.0, <8 x float> %new.re.3.0.42)
  %new.im.3.0.45 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.31.splat, <8 x float> %im.7.0, <8 x float> %new.im.3.0.41)
  %new.im.3.0.46 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.31.splat, <8 x float> %re.7.0, <8 x float> %new.im.3.0.45)
  %amp.merged.hi.3 = shufflevector <8 x float> %new.re.3.0.44, <8 x float> %new.im.3.0.46, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %new.re.4.0. = fmul <8 x float> %re.mat.vec.32.splat, %re.0.0
  %new.re.4.0.48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg47, <8 x float> %im.0.0, <8 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <8 x float> %re.mat.vec.32.splat, %im.0.0
  %new.im.4.0.49 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.32.splat, <8 x float> %re.0.0, <8 x float> %new.im.4.0.)
  %new.re.4.0.50 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.36.splat, <8 x float> %re.4.0, <8 x float> %new.re.4.0.48)
  %new.re.4.0.52 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg51, <8 x float> %im.4.0, <8 x float> %new.re.4.0.50)
  %new.im.4.0.53 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.36.splat, <8 x float> %im.4.0, <8 x float> %new.im.4.0.49)
  %new.im.4.0.54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.36.splat, <8 x float> %re.4.0, <8 x float> %new.im.4.0.53)
  %amp.merged.hi.4 = shufflevector <8 x float> %new.re.4.0.52, <8 x float> %new.im.4.0.54, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 64
  %10 = fmul <16 x float> %5, %sv.full.hi.1
  %amp.merged.hi.5 = tail call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %4, <16 x float> %sv.full.hi.5, <16 x float> %10)
  store <16 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 64
  %11 = fmul <16 x float> %7, %sv.full.hi.2
  %amp.merged.hi.6 = tail call <16 x float> @llvm.fmuladd.v16f32(<16 x float> %6, <16 x float> %sv.full.hi.6, <16 x float> %11)
  store <16 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 64
  %new.re.7.0. = fmul <8 x float> %re.mat.vec.59.splat, %re.3.0
  %new.re.7.0.60 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg59, <8 x float> %im.3.0, <8 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <8 x float> %re.mat.vec.59.splat, %im.3.0
  %new.im.7.0.61 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.59.splat, <8 x float> %re.3.0, <8 x float> %new.im.7.0.)
  %new.re.7.0.62 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.63.splat, <8 x float> %re.7.0, <8 x float> %new.re.7.0.60)
  %new.re.7.0.64 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg63, <8 x float> %im.7.0, <8 x float> %new.re.7.0.62)
  %new.im.7.0.65 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.63.splat, <8 x float> %im.7.0, <8 x float> %new.im.7.0.61)
  %new.im.7.0.66 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.63.splat, <8 x float> %re.7.0, <8 x float> %new.im.7.0.65)
  %amp.merged.hi.7 = shufflevector <8 x float> %new.re.7.0.64, <8 x float> %new.im.7.0.66, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 64
  %taskid.next = add nsw i64 %taskid68, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.fmuladd.v16f32(<16 x float>, <16 x float>, <16 x float>) #2

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
