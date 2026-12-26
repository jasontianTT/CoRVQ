; ModuleID = 's98b_hub_rt_op14_w256Module'
source_filename = "s98b_hub_rt_op14_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_hub_rt_op14_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %im.mat.elem.18 = getelementptr i8, ptr %p.mat.arg, i64 148
  %im.mat.elem.186 = load float, ptr %im.mat.elem.18, align 4
  %im.mat.vec.18.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.186, i64 0
  %im.mat.vec.18.splat = shufflevector <8 x float> %im.mat.vec.18.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.20 = getelementptr i8, ptr %p.mat.arg, i64 160
  %re.mat.elem.207 = load float, ptr %re.mat.elem.20, align 4
  %re.mat.vec.20.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.207, i64 0
  %re.mat.vec.20.splat = shufflevector <8 x float> %re.mat.vec.20.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.20 = getelementptr i8, ptr %p.mat.arg, i64 164
  %im.mat.elem.208 = load float, ptr %im.mat.elem.20, align 4
  %im.mat.vec.20.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.208, i64 0
  %im.mat.vec.20.splat = shufflevector <8 x float> %im.mat.vec.20.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 216
  %re.mat.elem.279 = load float, ptr %re.mat.elem.27, align 4
  %re.mat.vec.27.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.279, i64 0
  %re.mat.vec.27.splat = shufflevector <8 x float> %re.mat.vec.27.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.27 = getelementptr i8, ptr %p.mat.arg, i64 220
  %im.mat.elem.2710 = load float, ptr %im.mat.elem.27, align 4
  %im.mat.vec.27.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.2710, i64 0
  %im.mat.vec.27.splat = shufflevector <8 x float> %im.mat.vec.27.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.29 = getelementptr i8, ptr %p.mat.arg, i64 232
  %re.mat.elem.2911 = load float, ptr %re.mat.elem.29, align 4
  %re.mat.vec.29.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.2911, i64 0
  %re.mat.vec.29.splat = shufflevector <8 x float> %re.mat.vec.29.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.29 = getelementptr i8, ptr %p.mat.arg, i64 236
  %im.mat.elem.2912 = load float, ptr %im.mat.elem.29, align 4
  %im.mat.vec.29.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.2912, i64 0
  %im.mat.vec.29.splat = shufflevector <8 x float> %im.mat.vec.29.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.34 = getelementptr i8, ptr %p.mat.arg, i64 272
  %re.mat.elem.3413 = load float, ptr %re.mat.elem.34, align 4
  %re.mat.vec.34.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.3413, i64 0
  %re.mat.vec.34.splat = shufflevector <8 x float> %re.mat.vec.34.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.34 = getelementptr i8, ptr %p.mat.arg, i64 276
  %im.mat.elem.3414 = load float, ptr %im.mat.elem.34, align 4
  %im.mat.vec.34.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.3414, i64 0
  %im.mat.vec.34.splat = shufflevector <8 x float> %im.mat.vec.34.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 288
  %re.mat.elem.3615 = load float, ptr %re.mat.elem.36, align 4
  %re.mat.vec.36.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.3615, i64 0
  %re.mat.vec.36.splat = shufflevector <8 x float> %re.mat.vec.36.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.36 = getelementptr i8, ptr %p.mat.arg, i64 292
  %im.mat.elem.3616 = load float, ptr %im.mat.elem.36, align 4
  %im.mat.vec.36.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.3616, i64 0
  %im.mat.vec.36.splat = shufflevector <8 x float> %im.mat.vec.36.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.43 = getelementptr i8, ptr %p.mat.arg, i64 344
  %re.mat.elem.4317 = load float, ptr %re.mat.elem.43, align 4
  %re.mat.vec.43.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.4317, i64 0
  %re.mat.vec.43.splat = shufflevector <8 x float> %re.mat.vec.43.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.43 = getelementptr i8, ptr %p.mat.arg, i64 348
  %im.mat.elem.4318 = load float, ptr %im.mat.elem.43, align 4
  %im.mat.vec.43.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.4318, i64 0
  %im.mat.vec.43.splat = shufflevector <8 x float> %im.mat.vec.43.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 360
  %re.mat.elem.4519 = load float, ptr %re.mat.elem.45, align 4
  %re.mat.vec.45.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.4519, i64 0
  %re.mat.vec.45.splat = shufflevector <8 x float> %re.mat.vec.45.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.45 = getelementptr i8, ptr %p.mat.arg, i64 364
  %im.mat.elem.4520 = load float, ptr %im.mat.elem.45, align 4
  %im.mat.vec.45.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.4520, i64 0
  %im.mat.vec.45.splat = shufflevector <8 x float> %im.mat.vec.45.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 432
  %re.mat.elem.5421 = load float, ptr %re.mat.elem.54, align 4
  %re.mat.vec.54.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.5421, i64 0
  %re.mat.vec.54.splat = shufflevector <8 x float> %re.mat.vec.54.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.54 = getelementptr i8, ptr %p.mat.arg, i64 436
  %im.mat.elem.5422 = load float, ptr %im.mat.elem.54, align 4
  %im.mat.vec.54.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.5422, i64 0
  %im.mat.vec.54.splat = shufflevector <8 x float> %im.mat.vec.54.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %re.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 504
  %re.mat.elem.6323 = load float, ptr %re.mat.elem.63, align 4
  %re.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %re.mat.elem.6323, i64 0
  %re.mat.vec.63.splat = shufflevector <8 x float> %re.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %im.mat.elem.63 = getelementptr i8, ptr %p.mat.arg, i64 508
  %im.mat.elem.6324 = load float, ptr %im.mat.elem.63, align 4
  %im.mat.vec.63.splatinsert = insertelement <8 x float> poison, float %im.mat.elem.6324, i64 0
  %im.mat.vec.63.splat = shufflevector <8 x float> %im.mat.vec.63.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %cond71 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond71, label %loop.body.lr.ph, label %ret

loop.body.lr.ph:                                  ; preds = %entry
  %a.neg = fneg <8 x float> %im.mat.vec.0.splat
  %a.neg30 = fneg <8 x float> %im.mat.vec.9.splat
  %a.neg33 = fneg <8 x float> %im.mat.vec.18.splat
  %a.neg37 = fneg <8 x float> %im.mat.vec.20.splat
  %a.neg41 = fneg <8 x float> %im.mat.vec.27.splat
  %a.neg45 = fneg <8 x float> %im.mat.vec.29.splat
  %a.neg49 = fneg <8 x float> %im.mat.vec.34.splat
  %a.neg53 = fneg <8 x float> %im.mat.vec.36.splat
  %a.neg57 = fneg <8 x float> %im.mat.vec.43.splat
  %a.neg61 = fneg <8 x float> %im.mat.vec.45.splat
  %a.neg65 = fneg <8 x float> %im.mat.vec.54.splat
  %a.neg68 = fneg <8 x float> %im.mat.vec.63.splat
  br label %loop.body

loop.body:                                        ; preds = %loop.body.lr.ph, %loop.body
  %taskid72 = phi i64 [ %ctr.begin, %loop.body.lr.ph ], [ %taskid.next, %loop.body ]
  %tmp.taskid = and i64 %taskid72, 1023
  %tmp.taskid26 = shl i64 %taskid72, 3
  %tmp.taskid27 = and i64 %tmp.taskid26, -8192
  %idx.begin = or disjoint i64 %tmp.taskid27, %tmp.taskid
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 131072
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 196608
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 262144
  %sv.full.hi.4 = load <16 x float>, ptr %ptr.sv.hi.4, align 64
  %re.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 327680
  %sv.full.hi.5 = load <16 x float>, ptr %ptr.sv.hi.5, align 64
  %re.5.0 = shufflevector <16 x float> %sv.full.hi.5, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.5.0 = shufflevector <16 x float> %sv.full.hi.5, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 393216
  %sv.full.hi.6 = load <16 x float>, ptr %ptr.sv.hi.6, align 64
  %re.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 458752
  %sv.full.hi.7 = load <16 x float>, ptr %ptr.sv.hi.7, align 64
  %re.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %new.re.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %re.0.0
  %new.re.0.0.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg, <8 x float> %im.0.0, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %re.mat.vec.0.splat, %im.0.0
  %new.im.0.0.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.0.splat, <8 x float> %re.0.0, <8 x float> %new.im.0.0.)
  %amp.merged.hi.0 = shufflevector <8 x float> %new.re.0.0.28, <8 x float> %new.im.0.0.29, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <8 x float> %re.mat.vec.9.splat, %re.1.0
  %new.re.1.0.31 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg30, <8 x float> %im.1.0, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %re.mat.vec.9.splat, %im.1.0
  %new.im.1.0.32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.9.splat, <8 x float> %re.1.0, <8 x float> %new.im.1.0.)
  %amp.merged.hi.1 = shufflevector <8 x float> %new.re.1.0.31, <8 x float> %new.im.1.0.32, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0. = fmul <8 x float> %re.mat.vec.18.splat, %re.2.0
  %new.re.2.0.34 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg33, <8 x float> %im.2.0, <8 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <8 x float> %re.mat.vec.18.splat, %im.2.0
  %new.im.2.0.35 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.18.splat, <8 x float> %re.2.0, <8 x float> %new.im.2.0.)
  %new.re.2.0.36 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.20.splat, <8 x float> %re.4.0, <8 x float> %new.re.2.0.34)
  %new.re.2.0.38 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg37, <8 x float> %im.4.0, <8 x float> %new.re.2.0.36)
  %new.im.2.0.39 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.20.splat, <8 x float> %im.4.0, <8 x float> %new.im.2.0.35)
  %new.im.2.0.40 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.20.splat, <8 x float> %re.4.0, <8 x float> %new.im.2.0.39)
  %amp.merged.hi.2 = shufflevector <8 x float> %new.re.2.0.38, <8 x float> %new.im.2.0.40, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <8 x float> %re.mat.vec.27.splat, %re.3.0
  %new.re.3.0.42 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg41, <8 x float> %im.3.0, <8 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <8 x float> %re.mat.vec.27.splat, %im.3.0
  %new.im.3.0.43 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.27.splat, <8 x float> %re.3.0, <8 x float> %new.im.3.0.)
  %new.re.3.0.44 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.29.splat, <8 x float> %re.5.0, <8 x float> %new.re.3.0.42)
  %new.re.3.0.46 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg45, <8 x float> %im.5.0, <8 x float> %new.re.3.0.44)
  %new.im.3.0.47 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.29.splat, <8 x float> %im.5.0, <8 x float> %new.im.3.0.43)
  %new.im.3.0.48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.29.splat, <8 x float> %re.5.0, <8 x float> %new.im.3.0.47)
  %amp.merged.hi.3 = shufflevector <8 x float> %new.re.3.0.46, <8 x float> %new.im.3.0.48, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %new.re.4.0. = fmul <8 x float> %re.mat.vec.34.splat, %re.2.0
  %new.re.4.0.50 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg49, <8 x float> %im.2.0, <8 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <8 x float> %re.mat.vec.34.splat, %im.2.0
  %new.im.4.0.51 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.34.splat, <8 x float> %re.2.0, <8 x float> %new.im.4.0.)
  %new.re.4.0.52 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.36.splat, <8 x float> %re.4.0, <8 x float> %new.re.4.0.50)
  %new.re.4.0.54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg53, <8 x float> %im.4.0, <8 x float> %new.re.4.0.52)
  %new.im.4.0.55 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.36.splat, <8 x float> %im.4.0, <8 x float> %new.im.4.0.51)
  %new.im.4.0.56 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.36.splat, <8 x float> %re.4.0, <8 x float> %new.im.4.0.55)
  %amp.merged.hi.4 = shufflevector <8 x float> %new.re.4.0.54, <8 x float> %new.im.4.0.56, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 64
  %new.re.5.0. = fmul <8 x float> %re.mat.vec.43.splat, %re.3.0
  %new.re.5.0.58 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg57, <8 x float> %im.3.0, <8 x float> %new.re.5.0.)
  %new.im.5.0. = fmul <8 x float> %re.mat.vec.43.splat, %im.3.0
  %new.im.5.0.59 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.43.splat, <8 x float> %re.3.0, <8 x float> %new.im.5.0.)
  %new.re.5.0.60 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.45.splat, <8 x float> %re.5.0, <8 x float> %new.re.5.0.58)
  %new.re.5.0.62 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg61, <8 x float> %im.5.0, <8 x float> %new.re.5.0.60)
  %new.im.5.0.63 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.mat.vec.45.splat, <8 x float> %im.5.0, <8 x float> %new.im.5.0.59)
  %new.im.5.0.64 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.45.splat, <8 x float> %re.5.0, <8 x float> %new.im.5.0.63)
  %amp.merged.hi.5 = shufflevector <8 x float> %new.re.5.0.62, <8 x float> %new.im.5.0.64, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 64
  %new.re.6.0. = fmul <8 x float> %re.mat.vec.54.splat, %re.6.0
  %new.re.6.0.66 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg65, <8 x float> %im.6.0, <8 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <8 x float> %re.mat.vec.54.splat, %im.6.0
  %new.im.6.0.67 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.54.splat, <8 x float> %re.6.0, <8 x float> %new.im.6.0.)
  %amp.merged.hi.6 = shufflevector <8 x float> %new.re.6.0.66, <8 x float> %new.im.6.0.67, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 64
  %new.re.7.0. = fmul <8 x float> %re.mat.vec.63.splat, %re.7.0
  %new.re.7.0.69 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %a.neg68, <8 x float> %im.7.0, <8 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <8 x float> %re.mat.vec.63.splat, %im.7.0
  %new.im.7.0.70 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.mat.vec.63.splat, <8 x float> %re.7.0, <8 x float> %new.im.7.0.)
  %amp.merged.hi.7 = shufflevector <8 x float> %new.re.7.0.69, <8 x float> %new.im.7.0.70, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 64
  %taskid.next = add nsw i64 %taskid72, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
