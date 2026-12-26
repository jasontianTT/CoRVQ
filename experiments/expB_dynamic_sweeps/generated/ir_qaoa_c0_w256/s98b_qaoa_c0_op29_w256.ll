; ModuleID = 's98b_qaoa_c0_op29_w256Module'
source_filename = "s98b_qaoa_c0_op29_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op29_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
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
  %tmp.taskid = and i64 %taskid19, 255
  %tmp.taskid2 = shl i64 %taskid19, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, -512
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %ptr.sv.begin = getelementptr <64 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <64 x float>, ptr %ptr.sv.begin, align 256
  %re.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 0, i32 2, i32 16, i32 18, i32 32, i32 34, i32 48, i32 50>
  %im.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 8, i32 10, i32 24, i32 26, i32 40, i32 42, i32 56, i32 58>
  %re.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 1, i32 3, i32 17, i32 19, i32 33, i32 35, i32 49, i32 51>
  %im.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <8 x i32> <i32 9, i32 11, i32 25, i32 27, i32 41, i32 43, i32 57, i32 59>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.1 = load <64 x float>, ptr %ptr.sv.hi.1, align 256
  %re.1.2 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 4, i32 6, i32 20, i32 22, i32 36, i32 38, i32 52, i32 54>
  %im.1.2 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 12, i32 14, i32 28, i32 30, i32 44, i32 46, i32 60, i32 62>
  %re.1.3 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 5, i32 7, i32 21, i32 23, i32 37, i32 39, i32 53, i32 55>
  %im.1.3 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <8 x i32> <i32 13, i32 15, i32 29, i32 31, i32 45, i32 47, i32 61, i32 63>
  %new.re.0.0. = fmul <8 x float> %re.0.0, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.0.0.4 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %im.0.0, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.0.0.5 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <8 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <8 x float> %re.0.1, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.0.1.6 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.1, <8 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <8 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <8 x float> %im.0.1, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.0.1.7 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.1, <8 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <8 x float> %new.im.0.1.)
  %re.merged.0.0 = shufflevector <8 x float> %new.re.0.0.4, <8 x float> %new.re.0.1.6, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.0 = shufflevector <8 x float> %new.im.0.0.5, <8 x float> %new.im.0.1.7, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <16 x i32> <i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 36, i32 37, i32 38, i32 39, i32 52, i32 53, i32 54, i32 55>
  %im.merged.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <16 x i32> <i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31, i32 44, i32 45, i32 46, i32 47, i32 60, i32 61, i32 62, i32 63>
  %re.merged.1.0 = shufflevector <16 x float> %re.merged.0.0, <16 x float> %re.merged.0.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %im.merged.1.0 = shufflevector <16 x float> %im.merged.0.0, <16 x float> %im.merged.0.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.0 = shufflevector <32 x float> %re.merged.1.0, <32 x float> %im.merged.1.0, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 256
  %new.re.1.2. = fmul <8 x float> %re.1.2, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.1.2.8 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.2, <8 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <8 x float> %new.re.1.2.)
  %new.im.1.2. = fmul <8 x float> %im.1.2, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.1.2.9 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.2, <8 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <8 x float> %new.im.1.2.)
  %new.re.1.3. = fmul <8 x float> %re.1.3, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.re.1.3.10 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.3, <8 x float> <float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000, float 0xBFDAAE02E0000000>, <8 x float> %new.re.1.3.)
  %new.im.1.3. = fmul <8 x float> %im.1.3, <float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000, float 0x3FED163F40000000>
  %new.im.1.3.11 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.3, <8 x float> <float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000, float 0x3FDAAE02E0000000>, <8 x float> %new.im.1.3.)
  %re.merged.0.012 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 32, i32 33, i32 34, i32 35, i32 48, i32 49, i32 50, i32 51>
  %im.merged.0.013 = shufflevector <64 x float> %sv.full.hi.1, <64 x float> poison, <16 x i32> <i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 40, i32 41, i32 42, i32 43, i32 56, i32 57, i32 58, i32 59>
  %re.merged.0.114 = shufflevector <8 x float> %new.re.1.2.8, <8 x float> %new.re.1.3.10, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %im.merged.0.115 = shufflevector <8 x float> %new.im.1.2.9, <8 x float> %new.im.1.3.11, <16 x i32> <i32 0, i32 8, i32 1, i32 9, i32 2, i32 10, i32 3, i32 11, i32 4, i32 12, i32 5, i32 13, i32 6, i32 14, i32 7, i32 15>
  %re.merged.1.016 = shufflevector <16 x float> %re.merged.0.012, <16 x float> %re.merged.0.114, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %im.merged.1.017 = shufflevector <16 x float> %im.merged.0.013, <16 x float> %im.merged.0.115, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.1 = shufflevector <32 x float> %re.merged.1.016, <32 x float> %im.merged.1.017, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 256
  %taskid.next = add nsw i64 %taskid19, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
