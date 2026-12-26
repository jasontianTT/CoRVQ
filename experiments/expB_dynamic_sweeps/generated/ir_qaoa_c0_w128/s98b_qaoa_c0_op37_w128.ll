; ModuleID = 's98b_qaoa_c0_op37_w128Module'
source_filename = "s98b_qaoa_c0_op37_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op37_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond18 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond18, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid19 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid19, 3
  %tmp.taskid2 = shl i64 %taskid19, 2
  %tmp.taskid3 = and i64 %tmp.taskid2, -16
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 256
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 512
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 768
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <4 x float> %re.0.1, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.0.1.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.1, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.0.1.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.im.0.1.)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.4, <4 x float> %new.re.0.1.6, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.5, <4 x float> %new.im.0.1.7, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %amp.merged.hi.1 = fmul <16 x float> %sv.full.hi.1, <float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %amp.merged.hi.2 = fmul <16 x float> %sv.full.hi.2, <float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <4 x float> %re.3.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.3.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.3.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.3.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.im.3.0.)
  %new.re.3.1. = fmul <4 x float> %re.3.1, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.3.1.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <4 x float> %im.3.1, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.3.1.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.im.3.1.)
  %re.merged.0.016 = shufflevector <4 x float> %new.re.3.0.12, <4 x float> %new.re.3.1.14, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.017 = shufflevector <4 x float> %new.im.3.0.13, <4 x float> %new.im.3.1.15, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.3 = shufflevector <8 x float> %re.merged.0.016, <8 x float> %im.merged.0.017, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %taskid.next = add nsw i64 %taskid19, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
