; ModuleID = 's98b_hub_c0_op10_w128Module'
source_filename = "s98b_hub_c0_op10_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_hub_c0_op10_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond33 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond33, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid34 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %ptr.sv.begin = getelementptr <64 x float>, ptr %p.sv.arg, i64 %taskid34
  %sv.full.hi.0 = load <64 x float>, ptr %ptr.sv.begin, align 256
  %re.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 0, i32 1, i32 32, i32 33>
  %im.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 4, i32 5, i32 36, i32 37>
  %re.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 2, i32 3, i32 34, i32 35>
  %im.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 6, i32 7, i32 38, i32 39>
  %re.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 8, i32 9, i32 40, i32 41>
  %im.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 12, i32 13, i32 44, i32 45>
  %re.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 10, i32 11, i32 42, i32 43>
  %im.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 14, i32 15, i32 46, i32 47>
  %re.0.4 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 16, i32 17, i32 48, i32 49>
  %im.0.4 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 20, i32 21, i32 52, i32 53>
  %re.0.5 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 18, i32 19, i32 50, i32 51>
  %im.0.5 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 22, i32 23, i32 54, i32 55>
  %re.0.6 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 24, i32 25, i32 56, i32 57>
  %im.0.6 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 28, i32 29, i32 60, i32 61>
  %re.0.7 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 26, i32 27, i32 58, i32 59>
  %im.0.7 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 30, i32 31, i32 62, i32 63>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000>
  %new.re.0.0.1 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FBA799800000000, float 0x3FBA799800000000, float 0x3FBA799800000000, float 0x3FBA799800000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000>
  %new.im.0.0.2 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFBA799800000000, float 0xBFBA799800000000, float 0xBFBA799800000000, float 0xBFBA799800000000>, <4 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <4 x float> %re.0.1, <float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000>
  %new.re.0.1.3 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FBA799800000000, float 0x3FBA799800000000, float 0x3FBA799800000000, float 0x3FBA799800000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.1, <float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000, float 0x3FEFD41320000000>
  %new.im.0.1.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFBA799800000000, float 0xBFBA799800000000, float 0xBFBA799800000000, float 0xBFBA799800000000>, <4 x float> %new.im.0.1.)
  %new.re.0.2. = fmul <4 x float> %re.0.2, <float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000>
  %new.re.0.2.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0x3FD16884E0000000, float 0x3FD16884E0000000, float 0x3FD16884E0000000, float 0x3FD16884E0000000>, <4 x float> %new.re.0.2.)
  %new.im.0.2. = fmul <4 x float> %im.0.2, <float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000>
  %new.im.0.2.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFD16884E0000000, float 0xBFD16884E0000000, float 0xBFD16884E0000000, float 0xBFD16884E0000000>, <4 x float> %new.im.0.2.)
  %new.re.0.2.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0xBFE467FC20000000, float 0xBFE467FC20000000, float 0xBFE467FC20000000, float 0xBFE467FC20000000>, <4 x float> %new.re.0.2.5)
  %new.re.0.2.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0x3FE7091920000000, float 0x3FE7091920000000, float 0x3FE7091920000000, float 0x3FE7091920000000>, <4 x float> %new.re.0.2.7)
  %new.im.0.2.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0xBFE467FC20000000, float 0xBFE467FC20000000, float 0xBFE467FC20000000, float 0xBFE467FC20000000>, <4 x float> %new.im.0.2.6)
  %new.im.0.2.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0xBFE7091920000000, float 0xBFE7091920000000, float 0xBFE7091920000000, float 0xBFE7091920000000>, <4 x float> %new.im.0.2.9)
  %new.re.0.3. = fmul <4 x float> %re.0.3, <float 0x3FCE7E5D00000000, float 0x3FCE7E5D00000000, float 0x3FCE7E5D00000000, float 0x3FCE7E5D00000000>
  %new.re.0.3.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.3, <4 x float> <float 0xBF99200A00000000, float 0xBF99200A00000000, float 0xBF99200A00000000, float 0xBF99200A00000000>, <4 x float> %new.re.0.3.)
  %new.im.0.3. = fmul <4 x float> %im.0.3, <float 0x3FCE7E5D00000000, float 0x3FCE7E5D00000000, float 0x3FCE7E5D00000000, float 0x3FCE7E5D00000000>
  %new.im.0.3.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.3, <4 x float> <float 0x3F99200A00000000, float 0x3F99200A00000000, float 0x3F99200A00000000, float 0x3F99200A00000000>, <4 x float> %new.im.0.3.)
  %new.re.0.3.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFE7FB3F00000000, float 0xBFE7FB3F00000000, float 0xBFE7FB3F00000000, float 0xBFE7FB3F00000000>, <4 x float> %new.re.0.3.11)
  %new.re.0.3.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0x3FE3C09EE0000000, float 0x3FE3C09EE0000000, float 0x3FE3C09EE0000000, float 0x3FE3C09EE0000000>, <4 x float> %new.re.0.3.13)
  %new.im.0.3.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0xBFE7FB3F00000000, float 0xBFE7FB3F00000000, float 0xBFE7FB3F00000000, float 0xBFE7FB3F00000000>, <4 x float> %new.im.0.3.12)
  %new.im.0.3.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFE3C09EE0000000, float 0xBFE3C09EE0000000, float 0xBFE3C09EE0000000, float 0xBFE3C09EE0000000>, <4 x float> %new.im.0.3.15)
  %new.re.0.4. = fmul <4 x float> %re.0.2, <float 0x3FE467FC20000000, float 0x3FE467FC20000000, float 0x3FE467FC20000000, float 0x3FE467FC20000000>
  %new.re.0.4.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0x3FE7091920000000, float 0x3FE7091920000000, float 0x3FE7091920000000, float 0x3FE7091920000000>, <4 x float> %new.re.0.4.)
  %new.im.0.4. = fmul <4 x float> %im.0.2, <float 0x3FE467FC20000000, float 0x3FE467FC20000000, float 0x3FE467FC20000000, float 0x3FE467FC20000000>
  %new.im.0.4.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFE7091920000000, float 0xBFE7091920000000, float 0xBFE7091920000000, float 0xBFE7091920000000>, <4 x float> %new.im.0.4.)
  %new.re.0.4.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000>, <4 x float> %new.re.0.4.17)
  %new.re.0.4.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0xBFD16884E0000000, float 0xBFD16884E0000000, float 0xBFD16884E0000000, float 0xBFD16884E0000000>, <4 x float> %new.re.0.4.19)
  %new.im.0.4.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000, float 0xBFA172E240000000>, <4 x float> %new.im.0.4.18)
  %new.im.0.4.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0x3FD16884E0000000, float 0x3FD16884E0000000, float 0x3FD16884E0000000, float 0x3FD16884E0000000>, <4 x float> %new.im.0.4.21)
  %new.re.0.5. = fmul <4 x float> %re.0.3, <float 0xBFE6868C80000000, float 0xBFE6868C80000000, float 0xBFE6868C80000000, float 0xBFE6868C80000000>
  %new.re.0.5.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.3, <4 x float> <float 0x3FE565D5C0000000, float 0x3FE565D5C0000000, float 0x3FE565D5C0000000, float 0x3FE565D5C0000000>, <4 x float> %new.re.0.5.)
  %new.im.0.5. = fmul <4 x float> %im.0.3, <float 0xBFE6868C80000000, float 0xBFE6868C80000000, float 0xBFE6868C80000000, float 0xBFE6868C80000000>
  %new.im.0.5.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.3, <4 x float> <float 0xBFE565D5C0000000, float 0xBFE565D5C0000000, float 0xBFE565D5C0000000, float 0xBFE565D5C0000000>, <4 x float> %new.im.0.5.)
  %new.re.0.5.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFAB524E80000000, float 0xBFAB524E80000000, float 0xBFAB524E80000000, float 0xBFAB524E80000000>, <4 x float> %new.re.0.5.23)
  %new.re.0.5.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0x3FCDE25FC0000000, float 0x3FCDE25FC0000000, float 0x3FCDE25FC0000000, float 0x3FCDE25FC0000000>, <4 x float> %new.re.0.5.25)
  %new.im.0.5.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0xBFAB524E80000000, float 0xBFAB524E80000000, float 0xBFAB524E80000000, float 0xBFAB524E80000000>, <4 x float> %new.im.0.5.24)
  %new.im.0.5.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFCDE25FC0000000, float 0xBFCDE25FC0000000, float 0xBFCDE25FC0000000, float 0xBFCDE25FC0000000>, <4 x float> %new.im.0.5.27)
  %new.re.0.6. = fmul <4 x float> %re.0.6, <float 0xBFE53DDAC0000000, float 0xBFE53DDAC0000000, float 0xBFE53DDAC0000000, float 0xBFE53DDAC0000000>
  %new.re.0.6.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0x3FE7EEE040000000, float 0x3FE7EEE040000000, float 0x3FE7EEE040000000, float 0x3FE7EEE040000000>, <4 x float> %new.re.0.6.)
  %new.im.0.6. = fmul <4 x float> %im.0.6, <float 0xBFE53DDAC0000000, float 0xBFE53DDAC0000000, float 0xBFE53DDAC0000000, float 0xBFE53DDAC0000000>
  %new.im.0.6.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0xBFE7EEE040000000, float 0xBFE7EEE040000000, float 0xBFE7EEE040000000, float 0xBFE7EEE040000000>, <4 x float> %new.im.0.6.)
  %new.re.0.7. = fmul <4 x float> %re.0.7, <float 0xBFE52B2280000000, float 0xBFE52B2280000000, float 0xBFE52B2280000000, float 0xBFE52B2280000000>
  %new.re.0.7.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.7, <4 x float> <float 0xBFE7FF7080000000, float 0xBFE7FF7080000000, float 0xBFE7FF7080000000, float 0xBFE7FF7080000000>, <4 x float> %new.re.0.7.)
  %new.im.0.7. = fmul <4 x float> %im.0.7, <float 0xBFE52B2280000000, float 0xBFE52B2280000000, float 0xBFE52B2280000000, float 0xBFE52B2280000000>
  %new.im.0.7.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.7, <4 x float> <float 0x3FE7FF7080000000, float 0x3FE7FF7080000000, float 0x3FE7FF7080000000, float 0x3FE7FF7080000000>, <4 x float> %new.im.0.7.)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.1, <4 x float> %new.re.0.1.3, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.2, <4 x float> %new.im.0.1.4, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %re.merged.0.1 = shufflevector <4 x float> %new.re.0.2.8, <4 x float> %new.re.0.3.14, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.1 = shufflevector <4 x float> %new.im.0.2.10, <4 x float> %new.im.0.3.16, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %re.merged.0.2 = shufflevector <4 x float> %new.re.0.4.20, <4 x float> %new.re.0.5.26, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.2 = shufflevector <4 x float> %new.im.0.4.22, <4 x float> %new.im.0.5.28, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %re.merged.0.3 = shufflevector <4 x float> %new.re.0.6.29, <4 x float> %new.re.0.7.31, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.3 = shufflevector <4 x float> %new.im.0.6.30, <4 x float> %new.im.0.7.32, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %re.merged.1.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %re.merged.0.1, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %im.merged.1.0 = shufflevector <8 x float> %im.merged.0.0, <8 x float> %im.merged.0.1, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %re.merged.1.1 = shufflevector <8 x float> %re.merged.0.2, <8 x float> %re.merged.0.3, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %im.merged.1.1 = shufflevector <8 x float> %im.merged.0.2, <8 x float> %im.merged.0.3, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %re.merged.2.0 = shufflevector <16 x float> %re.merged.1.0, <16 x float> %re.merged.1.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  %im.merged.2.0 = shufflevector <16 x float> %im.merged.1.0, <16 x float> %im.merged.1.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.0 = shufflevector <32 x float> %re.merged.2.0, <32 x float> %im.merged.2.0, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 32, i32 33, i32 34, i32 35, i32 4, i32 5, i32 6, i32 7, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 40, i32 41, i32 42, i32 43, i32 12, i32 13, i32 14, i32 15, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 48, i32 49, i32 50, i32 51, i32 20, i32 21, i32 22, i32 23, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 56, i32 57, i32 58, i32 59, i32 28, i32 29, i32 30, i32 31, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 256
  %taskid.next = add nsw i64 %taskid34, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
