; ModuleID = 's98b_qaoa_c0_op1_w128Module'
source_filename = "s98b_qaoa_c0_op1_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op1_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond62 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond62, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid63 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid63, 4095
  %tmp.taskid2 = shl i64 %taskid63, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, -8192
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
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
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>
  %new.im.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>, <4 x float> %new.re.0.0.4)
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.re.0.0.6)
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>, <4 x float> %new.im.0.0.5)
  %new.im.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.im.0.0.8)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.re.0.0.10)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.im.0.0.9)
  %new.im.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.im.0.0.12)
  %new.re.0.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>, <4 x float> %new.re.0.0.11)
  %new.re.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.re.0.0.14)
  %new.im.0.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>, <4 x float> %new.im.0.0.13)
  %new.im.0.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.im.0.0.16)
  %new.re.0.1. = fmul <4 x float> %re.0.0, <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>
  %new.re.0.1.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.0, <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>
  %new.im.0.1.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.im.0.1.)
  %new.re.0.1.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.re.0.1.18)
  %new.re.0.1.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.re.0.1.20)
  %new.im.0.1.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.im.0.1.19)
  %new.im.0.1.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.im.0.1.22)
  %new.re.0.1.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>, <4 x float> %new.re.0.1.21)
  %new.re.0.1.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.re.0.1.24)
  %new.im.0.1.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>, <4 x float> %new.im.0.1.23)
  %new.im.0.1.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.im.0.1.26)
  %new.re.0.1.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.re.0.1.25)
  %new.re.0.1.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.re.0.1.28)
  %new.im.0.1.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.im.0.1.27)
  %new.im.0.1.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.im.0.1.30)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.15, <4 x float> %new.re.0.1.29, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.17, <4 x float> %new.im.0.1.31, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.re.0.0.)
  %new.im.1.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.im.0.0.)
  %new.re.1.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>, <4 x float> %new.re.1.0.32)
  %new.re.1.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.re.1.0.34)
  %new.im.1.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>, <4 x float> %new.im.1.0.33)
  %new.im.1.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.im.1.0.36)
  %new.re.1.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000>, <4 x float> %new.re.1.0.35)
  %new.re.1.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.re.1.0.38)
  %new.im.1.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000>, <4 x float> %new.im.1.0.37)
  %new.im.1.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.im.1.0.40)
  %new.re.1.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>, <4 x float> %new.re.1.0.39)
  %new.re.1.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.re.1.0.42)
  %new.im.1.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>, <4 x float> %new.im.1.0.41)
  %new.im.1.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.im.1.0.44)
  %new.re.1.1. = fmul <4 x float> %re.0.0, <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>
  %new.re.1.1.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.re.1.1.)
  %new.im.1.1. = fmul <4 x float> %im.0.0, <float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000, float 0xBF869D8480000000>
  %new.im.1.1.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.im.1.1.)
  %new.re.1.1.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.re.1.1.46)
  %new.re.1.1.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.re.1.1.48)
  %new.im.1.1.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000, float 0x3FE6293800000000>, <4 x float> %new.im.1.1.47)
  %new.im.1.1.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.im.1.1.50)
  %new.re.1.1.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>, <4 x float> %new.re.1.1.49)
  %new.re.1.1.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000, float 0xBFC096BDA0000000>, <4 x float> %new.re.1.1.52)
  %new.im.1.1.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000, float 0x3F869D8480000000>, <4 x float> %new.im.1.1.51)
  %new.im.1.1.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000, float 0x3FC096BDA0000000>, <4 x float> %new.im.1.1.54)
  %new.re.1.1.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000>, <4 x float> %new.re.1.1.53)
  %new.re.1.1.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000, float 0x3FAE363680000000>, <4 x float> %new.re.1.1.56)
  %new.im.1.1.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000, float 0xBFE6293800000000>, <4 x float> %new.im.1.1.55)
  %new.im.1.1.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000, float 0xBFAE363680000000>, <4 x float> %new.im.1.1.58)
  %re.merged.0.060 = shufflevector <4 x float> %new.re.1.0.43, <4 x float> %new.re.1.1.57, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.061 = shufflevector <4 x float> %new.im.1.0.45, <4 x float> %new.im.1.1.59, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %amp.merged.hi.1 = shufflevector <8 x float> %re.merged.0.060, <8 x float> %im.merged.0.061, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %taskid.next = add nsw i64 %taskid63, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
