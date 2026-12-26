; ModuleID = 's98b_qaoa_c0_op11_w128Module'
source_filename = "s98b_qaoa_c0_op11_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op11_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond21 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond21, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid22 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid22, 3
  %tmp.taskid2 = shl i64 %taskid22, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 8
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid22, 2
  %tmp.taskid6 = and i64 %tmp.taskid5, -32
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 256
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.2.1 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.2.1 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 1280
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000>, <4 x float> %new.im.0.0.)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.7, <4 x float> %re.0.1, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.8, <4 x float> %im.0.1, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <4 x float> %re.1.0, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.re.1.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.1.0, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.im.1.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000>, <4 x float> %new.im.1.0.)
  %re.merged.0.011 = shufflevector <4 x float> %new.re.1.0.9, <4 x float> %re.1.1, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.012 = shufflevector <4 x float> %new.im.1.0.10, <4 x float> %im.1.1, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.1 = shufflevector <8 x float> %re.merged.0.011, <8 x float> %im.merged.0.012, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.1. = fmul <4 x float> %re.2.1, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.re.2.1.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000>, <4 x float> %new.re.2.1.)
  %new.im.2.1. = fmul <4 x float> %im.2.1, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.im.2.1.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000>, <4 x float> %new.im.2.1.)
  %re.merged.0.015 = shufflevector <4 x float> %re.2.0, <4 x float> %new.re.2.1.13, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.016 = shufflevector <4 x float> %im.2.0, <4 x float> %new.im.2.1.14, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.2 = shufflevector <8 x float> %re.merged.0.015, <8 x float> %im.merged.0.016, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.1. = fmul <4 x float> %re.3.1, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.re.3.1.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000, float 0xBFD38614A0000000>, <4 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <4 x float> %im.3.1, <float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000, float 0x3FEE798440000000>
  %new.im.3.1.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000, float 0x3FD38614A0000000>, <4 x float> %new.im.3.1.)
  %re.merged.0.019 = shufflevector <4 x float> %re.3.0, <4 x float> %new.re.3.1.17, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.020 = shufflevector <4 x float> %im.3.0, <4 x float> %new.im.3.1.18, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.3 = shufflevector <8 x float> %re.merged.0.019, <8 x float> %im.merged.0.020, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %taskid.next = add nsw i64 %taskid22, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
