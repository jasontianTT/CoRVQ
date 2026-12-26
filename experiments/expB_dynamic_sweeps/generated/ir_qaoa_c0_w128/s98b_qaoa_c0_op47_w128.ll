; ModuleID = 's98b_qaoa_c0_op47_w128Module'
source_filename = "s98b_qaoa_c0_op47_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op47_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond15 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond15, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid16 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid16, 3
  %tmp.taskid2 = shl i64 %taskid16, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 248
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid16, 3
  %tmp.taskid6 = and i64 %tmp.taskid5, -1024
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 128
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 8192
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 8320
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 16384
  %sv.full.hi.4 = load <8 x float>, ptr %ptr.sv.hi.4, align 32
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 16512
  %sv.full.hi.5 = load <8 x float>, ptr %ptr.sv.hi.5, align 32
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 24576
  %sv.full.hi.6 = load <8 x float>, ptr %ptr.sv.hi.6, align 32
  %re.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 24704
  %sv.full.hi.7 = load <8 x float>, ptr %ptr.sv.hi.7, align 32
  %re.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.im.0.0.)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.7, <4 x float> %new.im.0.0.8, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.1.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.1.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.1.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.1.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.im.1.0.)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.9, <4 x float> %new.im.1.0.10, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %amp.merged.hi.2 = fmul <8 x float> %sv.full.hi.2, <float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %amp.merged.hi.3 = fmul <8 x float> %sv.full.hi.3, <float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %amp.merged.hi.4 = fmul <8 x float> %sv.full.hi.4, <float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000>
  store <8 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 32
  %amp.merged.hi.5 = fmul <8 x float> %sv.full.hi.5, <float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000, float 0x3FEFFFFFE0000000>
  store <8 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 32
  %new.re.6.0. = fmul <4 x float> %re.6.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.6.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <4 x float> %im.6.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.6.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.im.6.0.)
  %amp.merged.hi.6 = shufflevector <4 x float> %new.re.6.0.11, <4 x float> %new.im.6.0.12, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 32
  %new.re.7.0. = fmul <4 x float> %re.7.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.re.7.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000, float 0xBFE1CDB580000000>, <4 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <4 x float> %im.7.0, <float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000, float 0x3FEA9710E0000000>
  %new.im.7.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000, float 0x3FE1CDB580000000>, <4 x float> %new.im.7.0.)
  %amp.merged.hi.7 = shufflevector <4 x float> %new.re.7.0.13, <4 x float> %new.im.7.0.14, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 32
  %taskid.next = add nsw i64 %taskid16, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
