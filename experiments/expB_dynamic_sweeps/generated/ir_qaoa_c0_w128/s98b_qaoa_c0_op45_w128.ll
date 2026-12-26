; ModuleID = 's98b_qaoa_c0_op45_w128Module'
source_filename = "s98b_qaoa_c0_op45_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op45_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond31 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond31, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid32 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid32, 63
  %tmp.taskid2 = shl i64 %taskid32, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 1920
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid32, 2
  %tmp.taskid6 = and i64 %tmp.taskid5, -4096
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 2048
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 67584
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000>, <4 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000>, <4 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000>, <4 x float> %new.im.0.0.11)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.10, <4 x float> %new.im.0.0.12, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.0.0, <float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000>
  %new.re.1.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.0.0, <float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000>
  %new.im.1.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>, <4 x float> %new.re.1.0.13)
  %new.re.1.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000>, <4 x float> %new.re.1.0.15)
  %new.im.1.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>, <4 x float> %new.im.1.0.14)
  %new.im.1.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000>, <4 x float> %new.im.1.0.17)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.16, <4 x float> %new.im.1.0.18, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.2.0, <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>
  %new.re.2.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.2.0, <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>
  %new.im.2.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000>, <4 x float> %new.re.2.0.19)
  %new.re.2.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000>, <4 x float> %new.re.2.0.21)
  %new.im.2.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000, float 0x3FC004F4C0000000>, <4 x float> %new.im.2.0.20)
  %new.im.2.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000>, <4 x float> %new.im.2.0.23)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.22, <4 x float> %new.im.2.0.24, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.2.0, <float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000>
  %new.re.3.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000, float 0x3FDA5BF6A0000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.2.0, <float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000, float 0xBFC004F4C0000000>
  %new.im.3.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000, float 0xBFDA5BF6A0000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>, <4 x float> %new.re.3.0.25)
  %new.re.3.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000, float 0xBFD0CB91C0000000>, <4 x float> %new.re.3.0.27)
  %new.im.3.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000, float 0x3FEBA2C600000000>, <4 x float> %new.im.3.0.26)
  %new.im.3.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000, float 0x3FD0CB91C0000000>, <4 x float> %new.im.3.0.29)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.28, <4 x float> %new.im.3.0.30, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %taskid.next = add nsw i64 %taskid32, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
