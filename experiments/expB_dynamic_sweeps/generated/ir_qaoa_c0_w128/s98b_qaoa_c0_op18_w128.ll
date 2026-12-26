; ModuleID = 's98b_qaoa_c0_op18_w128Module'
source_filename = "s98b_qaoa_c0_op18_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op18_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond45 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond45, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid46 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid46, 1023
  %tmp.taskid2 = shl i64 %taskid46, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 2048
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid46, 2
  %tmp.taskid6 = and i64 %tmp.taskid5, -8192
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 0, i32 2, i32 8, i32 10>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 4, i32 6, i32 12, i32 14>
  %re.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 1, i32 3, i32 9, i32 11>
  %im.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 5, i32 7, i32 13, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 0, i32 2, i32 8, i32 10>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 4, i32 6, i32 12, i32 14>
  %re.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 1, i32 3, i32 9, i32 11>
  %im.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 5, i32 7, i32 13, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 262144
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 0, i32 2, i32 8, i32 10>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 4, i32 6, i32 12, i32 14>
  %re.2.1 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 1, i32 3, i32 9, i32 11>
  %im.2.1 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 5, i32 7, i32 13, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 327680
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 0, i32 2, i32 8, i32 10>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 4, i32 6, i32 12, i32 14>
  %re.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 1, i32 3, i32 9, i32 11>
  %im.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 5, i32 7, i32 13, i32 15>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000>, <4 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000>, <4 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000>, <4 x float> %new.im.0.0.11)
  %new.re.0.1. = fmul <4 x float> %re.0.0, <float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000>
  %new.re.0.1.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.0, <float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000>
  %new.im.0.1.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000>, <4 x float> %new.im.0.1.)
  %new.re.0.1.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>, <4 x float> %new.re.0.1.13)
  %new.re.0.1.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000>, <4 x float> %new.re.0.1.15)
  %new.im.0.1.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>, <4 x float> %new.im.0.1.14)
  %new.im.0.1.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000>, <4 x float> %new.im.0.1.17)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.10, <4 x float> %new.re.0.1.16, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.12, <4 x float> %new.im.0.1.18, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <4 x float> %re.1.0, <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>
  %new.im.1.0. = fmul <4 x float> %im.1.0, <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>
  %new.re.1.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000>, <4 x float> %new.im.1.0.)
  %new.re.1.1. = fmul <4 x float> %im.1.0, <float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000>
  %new.im.1.1. = fmul <4 x float> %re.1.0, <float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000>
  %new.re.1.1.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>, <4 x float> %new.re.1.1.)
  %new.im.1.1.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>, <4 x float> %new.im.1.1.)
  %re.merged.0.023 = shufflevector <4 x float> %new.re.1.0.19, <4 x float> %new.re.1.1.21, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.024 = shufflevector <4 x float> %new.im.1.0.20, <4 x float> %new.im.1.1.22, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.1 = shufflevector <8 x float> %re.merged.0.023, <8 x float> %im.merged.0.024, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0. = fmul <4 x float> %re.2.0, <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>
  %new.im.2.0. = fmul <4 x float> %im.2.0, <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>
  %new.re.2.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000>, <4 x float> %new.im.2.0.)
  %new.re.2.1. = fmul <4 x float> %im.2.0, <float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000, float 0x3FD0C31F00000000>
  %new.im.2.1. = fmul <4 x float> %re.2.0, <float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000, float 0xBFD0C31F00000000>
  %new.re.2.1.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>, <4 x float> %new.re.2.1.)
  %new.im.2.1.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000, float 0x3FEEE209A0000000>, <4 x float> %new.im.2.1.)
  %re.merged.0.029 = shufflevector <4 x float> %new.re.2.0.25, <4 x float> %new.re.2.1.27, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.030 = shufflevector <4 x float> %new.im.2.0.26, <4 x float> %new.im.2.1.28, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.2 = shufflevector <8 x float> %re.merged.0.029, <8 x float> %im.merged.0.030, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <4 x float> %re.3.0, <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>
  %new.re.3.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.3.0, <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>
  %new.im.3.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000>, <4 x float> %new.re.3.0.31)
  %new.re.3.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000>, <4 x float> %new.re.3.0.33)
  %new.im.3.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000, float 0x3FB4742C80000000>, <4 x float> %new.im.3.0.32)
  %new.im.3.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000>, <4 x float> %new.im.3.0.35)
  %new.re.3.1. = fmul <4 x float> %re.3.0, <float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000>
  %new.re.3.1.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000, float 0x3FCFED2840000000>, <4 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <4 x float> %im.3.0, <float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000, float 0xBFB4742C80000000>
  %new.im.3.1.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000, float 0xBFCFED2840000000>, <4 x float> %new.im.3.1.)
  %new.re.3.1.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>, <4 x float> %new.re.3.1.37)
  %new.re.3.1.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000, float 0xBFD2D79C20000000>, <4 x float> %new.re.3.1.39)
  %new.im.3.1.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000, float 0x3FED692F60000000>, <4 x float> %new.im.3.1.38)
  %new.im.3.1.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000, float 0x3FD2D79C20000000>, <4 x float> %new.im.3.1.41)
  %re.merged.0.043 = shufflevector <4 x float> %new.re.3.0.34, <4 x float> %new.re.3.1.40, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.044 = shufflevector <4 x float> %new.im.3.0.36, <4 x float> %new.im.3.1.42, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.3 = shufflevector <8 x float> %re.merged.0.043, <8 x float> %im.merged.0.044, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %taskid.next = add nsw i64 %taskid46, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
