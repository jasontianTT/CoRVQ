; ModuleID = 's98b_qaoa_c0_op12_w256Module'
source_filename = "s98b_qaoa_c0_op12_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op12_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond61 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond61, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid62 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid62, 3
  %tmp.taskid2 = shl i64 %taskid62, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 24
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid62, 2
  %tmp.taskid6 = and i64 %tmp.taskid5, -64
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <32 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <32 x float>, ptr %ptr.sv.begin, align 128
  %re.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 512
  %sv.full.hi.1 = load <32 x float>, ptr %ptr.sv.hi.1, align 128
  %re.1.0 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.1.0 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.1.1 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.1.1 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 4096
  %sv.full.hi.2 = load <32 x float>, ptr %ptr.sv.hi.2, align 128
  %re.2.0 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.2.0 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.2.1 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.2.1 = shufflevector <32 x float> %sv.full.hi.2, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 4608
  %sv.full.hi.3 = load <32 x float>, ptr %ptr.sv.hi.3, align 128
  %re.3.0 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 16, i32 17, i32 20, i32 21>
  %im.3.0 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 12, i32 13, i32 24, i32 25, i32 28, i32 29>
  %re.3.1 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 2, i32 3, i32 6, i32 7, i32 18, i32 19, i32 22, i32 23>
  %im.3.1 = shufflevector <32 x float> %sv.full.hi.3, <32 x float> poison, <8 x i32> <i32 10, i32 11, i32 14, i32 15, i32 26, i32 27, i32 30, i32 31>
  %new.re.0.0. = fmul <8 x float> %re.0.0, <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>
  %new.re.0.0.7 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000>, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %im.0.0, <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>
  %new.im.0.0.8 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000>, <8 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000>, <8 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000>, <8 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000>, <8 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000>, <8 x float> %new.im.0.0.11)
  %new.re.0.1. = fmul <8 x float> %re.0.1, <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>
  %new.re.0.1.13 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.1, <8 x float> <float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000>, <8 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <8 x float> %im.0.1, <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>
  %new.im.0.1.14 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.1, <8 x float> <float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000>, <8 x float> %new.im.0.1.)
  %new.re.0.1.15 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.1, <8 x float> <float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000>, <8 x float> %new.re.0.1.13)
  %new.re.0.1.16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.1, <8 x float> <float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000>, <8 x float> %new.re.0.1.15)
  %new.im.0.1.17 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.1, <8 x float> <float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000>, <8 x float> %new.im.0.1.14)
  %new.im.0.1.18 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.1, <8 x float> <float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000>, <8 x float> %new.im.0.1.17)
  %re.merged.0.0 = shufflevector <8 x float> %new.re.0.0.10, <8 x float> %new.re.0.1.16, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.0 = shufflevector <8 x float> %new.im.0.0.12, <8 x float> %new.im.0.1.18, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.0 = shufflevector <16 x float> %re.merged.0.0, <16 x float> %im.merged.0.0, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 128
  %new.re.1.0. = fmul <8 x float> %re.0.0, <float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000>
  %new.re.1.0.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000>, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %im.0.0, <float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000>
  %new.im.1.0.20 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000>, <8 x float> %new.im.1.0.)
  %new.re.1.0.21 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>, <8 x float> %new.re.1.0.19)
  %new.re.1.0.22 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000>, <8 x float> %new.re.1.0.21)
  %new.im.1.0.23 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>, <8 x float> %new.im.1.0.20)
  %new.im.1.0.24 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000>, <8 x float> %new.im.1.0.23)
  %new.re.1.1. = fmul <8 x float> %re.0.1, <float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000>
  %new.re.1.1.25 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.1, <8 x float> <float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000>, <8 x float> %new.re.1.1.)
  %new.im.1.1. = fmul <8 x float> %im.0.1, <float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000>
  %new.im.1.1.26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.1, <8 x float> <float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000>, <8 x float> %new.im.1.1.)
  %new.re.1.1.27 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.1, <8 x float> <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>, <8 x float> %new.re.1.1.25)
  %new.re.1.1.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.1, <8 x float> <float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000>, <8 x float> %new.re.1.1.27)
  %new.im.1.1.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.1, <8 x float> <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>, <8 x float> %new.im.1.1.26)
  %new.im.1.1.30 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.1, <8 x float> <float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000>, <8 x float> %new.im.1.1.29)
  %re.merged.0.031 = shufflevector <8 x float> %new.re.1.0.22, <8 x float> %new.re.1.1.28, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.032 = shufflevector <8 x float> %new.im.1.0.24, <8 x float> %new.im.1.1.30, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.1 = shufflevector <16 x float> %re.merged.0.031, <16 x float> %im.merged.0.032, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 128
  %new.re.2.0. = fmul <8 x float> %re.2.0, <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>
  %new.re.2.0.33 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.0, <8 x float> <float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000>, <8 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <8 x float> %im.2.0, <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>
  %new.im.2.0.34 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.0, <8 x float> <float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000>, <8 x float> %new.im.2.0.)
  %new.re.2.0.35 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000>, <8 x float> %new.re.2.0.33)
  %new.re.2.0.36 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000>, <8 x float> %new.re.2.0.35)
  %new.im.2.0.37 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000, float 0x3FA6631140000000>, <8 x float> %new.im.2.0.34)
  %new.im.2.0.38 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000>, <8 x float> %new.im.2.0.37)
  %new.re.2.1. = fmul <8 x float> %re.2.1, <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>
  %new.re.2.1.39 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.1, <8 x float> <float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000>, <8 x float> %new.re.2.1.)
  %new.im.2.1. = fmul <8 x float> %im.2.1, <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>
  %new.im.2.1.40 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.1, <8 x float> <float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000>, <8 x float> %new.im.2.1.)
  %new.re.2.1.41 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.1, <8 x float> <float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000>, <8 x float> %new.re.2.1.39)
  %new.re.2.1.42 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.1, <8 x float> <float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000>, <8 x float> %new.re.2.1.41)
  %new.im.2.1.43 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.1, <8 x float> <float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000, float 0xBF8A595AE0000000>, <8 x float> %new.im.2.1.40)
  %new.im.2.1.44 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.1, <8 x float> <float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000>, <8 x float> %new.im.2.1.43)
  %re.merged.0.045 = shufflevector <8 x float> %new.re.2.0.36, <8 x float> %new.re.2.1.42, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.046 = shufflevector <8 x float> %new.im.2.0.38, <8 x float> %new.im.2.1.44, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.2 = shufflevector <16 x float> %re.merged.0.045, <16 x float> %im.merged.0.046, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 128
  %new.re.3.0. = fmul <8 x float> %re.2.0, <float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000>
  %new.re.3.0.47 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.0, <8 x float> <float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000, float 0x3FC6DECC40000000>, <8 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <8 x float> %im.2.0, <float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000, float 0xBFA6631140000000>
  %new.im.3.0.48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.0, <8 x float> <float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000, float 0xBFC6DECC40000000>, <8 x float> %new.im.3.0.)
  %new.re.3.0.49 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>, <8 x float> %new.re.3.0.47)
  %new.re.3.0.50 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000, float 0x3FB1998F00000000>, <8 x float> %new.re.3.0.49)
  %new.im.3.0.51 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000, float 0x3FEF607EA0000000>, <8 x float> %new.im.3.0.48)
  %new.im.3.0.52 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000, float 0xBFB1998F00000000>, <8 x float> %new.im.3.0.51)
  %new.re.3.1. = fmul <8 x float> %re.2.1, <float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000>
  %new.re.3.1.53 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.1, <8 x float> <float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000, float 0x3FC77CCC80000000>, <8 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <8 x float> %im.2.1, <float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000, float 0x3F8A595AE0000000>
  %new.im.3.1.54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.1, <8 x float> <float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000, float 0xBFC77CCC80000000>, <8 x float> %new.im.3.1.)
  %new.re.3.1.55 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.1, <8 x float> <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>, <8 x float> %new.re.3.1.53)
  %new.re.3.1.56 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.1, <8 x float> <float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000, float 0xBFCDE82140000000>, <8 x float> %new.re.3.1.55)
  %new.im.3.1.57 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.1, <8 x float> <float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000, float 0x3FEE8D6BE0000000>, <8 x float> %new.im.3.1.54)
  %new.im.3.1.58 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.1, <8 x float> <float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000, float 0x3FCDE82140000000>, <8 x float> %new.im.3.1.57)
  %re.merged.0.059 = shufflevector <8 x float> %new.re.3.0.50, <8 x float> %new.re.3.1.56, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.0.060 = shufflevector <8 x float> %new.im.3.0.52, <8 x float> %new.im.3.1.58, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %amp.merged.hi.3 = shufflevector <16 x float> %re.merged.0.059, <16 x float> %im.merged.0.060, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 128
  %taskid.next = add nsw i64 %taskid62, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
