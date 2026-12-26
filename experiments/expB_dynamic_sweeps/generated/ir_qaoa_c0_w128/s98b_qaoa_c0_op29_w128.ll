; ModuleID = 's98b_qaoa_c0_op29_w128Module'
source_filename = "s98b_qaoa_c0_op29_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op29_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %tmp.taskid = and i64 %taskid19, 511
  %tmp.taskid2 = shl i64 %taskid19, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, -1024
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %ptr.sv.begin = getelementptr <32 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <32 x float>, ptr %ptr.sv.begin, align 128
  %re.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 0, i32 2, i32 16, i32 18>
  %im.0.0 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 4, i32 6, i32 20, i32 22>
  %re.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 1, i32 3, i32 17, i32 19>
  %im.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <4 x i32> <i32 5, i32 7, i32 21, i32 23>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.1 = load <32 x float>, ptr %ptr.sv.hi.1, align 128
  %re.1.2 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <4 x i32> <i32 8, i32 10, i32 24, i32 26>
  %im.1.2 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <4 x i32> <i32 12, i32 14, i32 28, i32 30>
  %re.1.3 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <4 x i32> <i32 9, i32 11, i32 25, i32 27>
  %im.1.3 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <4 x i32> <i32 13, i32 15, i32 29, i32 31>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <4 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <4 x float> %re.0.1, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.0.1.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.1, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.0.1.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <4 x float> %new.im.0.1.)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.4, <4 x float> %new.re.0.1.6, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.5, <4 x float> %new.im.0.1.7, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27>
  %im.merged.0.1 = shufflevector <32 x float> %sv.full.hi.0, <32 x float> poison, <8 x i32> <i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %re.merged.1.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %re.merged.0.1, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %im.merged.1.0 = shufflevector <8 x float> %im.merged.0.0, <8 x float> %im.merged.0.1, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %amp.merged.hi.0 = shufflevector <16 x float> %re.merged.1.0, <16 x float> %im.merged.1.0, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 128
  %new.re.1.2. = fmul <4 x float> %re.1.2, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.1.2.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.2, <4 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <4 x float> %new.re.1.2.)
  %new.im.1.2. = fmul <4 x float> %im.1.2, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.1.2.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.2, <4 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <4 x float> %new.im.1.2.)
  %new.re.1.3. = fmul <4 x float> %re.1.3, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.1.3.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.3, <4 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <4 x float> %new.re.1.3.)
  %new.im.1.3. = fmul <4 x float> %im.1.3, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.1.3.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.3, <4 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <4 x float> %new.im.1.3.)
  %re.merged.0.012 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19>
  %im.merged.0.013 = shufflevector <32 x float> %sv.full.hi.1, <32 x float> poison, <8 x i32> <i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23>
  %re.merged.0.114 = shufflevector <4 x float> %new.re.1.2.8, <4 x float> %new.re.1.3.10, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.115 = shufflevector <4 x float> %new.im.1.2.9, <4 x float> %new.im.1.3.11, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.1.016 = shufflevector <8 x float> %re.merged.0.012, <8 x float> %re.merged.0.114, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %im.merged.1.017 = shufflevector <8 x float> %im.merged.0.013, <8 x float> %im.merged.0.115, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  %amp.merged.hi.1 = shufflevector <16 x float> %re.merged.1.016, <16 x float> %im.merged.1.017, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  store <32 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 128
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
