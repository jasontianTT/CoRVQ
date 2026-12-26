; ModuleID = 's98b_qaoa_c0_op38_w256Module'
source_filename = "s98b_qaoa_c0_op38_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op38_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond58 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond58, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid59 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid59, 3
  %tmp.taskid2 = shl i64 %taskid59, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 8
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid59, 2
  %tmp.taskid6 = and i64 %tmp.taskid5, 224
  %tmp.idx.begin7 = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %tmp.taskid8 = shl i64 %taskid59, 3
  %tmp.taskid9 = and i64 %tmp.taskid8, -512
  %idx.begin = or disjoint i64 %tmp.idx.begin7, %tmp.taskid9
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 256
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 1280
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 16384
  %sv.full.hi.4 = load <16 x float>, ptr %ptr.sv.hi.4, align 64
  %re.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 16640
  %sv.full.hi.5 = load <16 x float>, ptr %ptr.sv.hi.5, align 64
  %re.5.0 = shufflevector <16 x float> %sv.full.hi.5, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.5.0 = shufflevector <16 x float> %sv.full.hi.5, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 17408
  %sv.full.hi.6 = load <16 x float>, ptr %ptr.sv.hi.6, align 64
  %re.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 17664
  %sv.full.hi.7 = load <16 x float>, ptr %ptr.sv.hi.7, align 64
  %re.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %new.re.0.0. = fmul <8 x float> %re.0.0, <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>
  %new.re.0.0.10 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000>, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %im.0.0, <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>
  %new.im.0.0.11 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000>, <8 x float> %new.im.0.0.)
  %new.re.0.0.12 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.0, <8 x float> <float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000>, <8 x float> %new.re.0.0.10)
  %new.re.0.0.13 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.0, <8 x float> <float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000>, <8 x float> %new.re.0.0.12)
  %new.im.0.0.14 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.0, <8 x float> <float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000>, <8 x float> %new.im.0.0.11)
  %new.im.0.0.15 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.0, <8 x float> <float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000>, <8 x float> %new.im.0.0.14)
  %amp.merged.hi.0 = shufflevector <8 x float> %new.re.0.0.13, <8 x float> %new.im.0.0.15, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <8 x float> %re.1.0, <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>
  %new.re.1.0.16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000>, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %im.1.0, <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>
  %new.im.1.0.17 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000>, <8 x float> %new.im.1.0.)
  %new.re.1.0.18 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000>, <8 x float> %new.re.1.0.16)
  %new.re.1.0.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000>, <8 x float> %new.re.1.0.18)
  %new.im.1.0.20 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000>, <8 x float> %new.im.1.0.17)
  %new.im.1.0.21 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000>, <8 x float> %new.im.1.0.20)
  %amp.merged.hi.1 = shufflevector <8 x float> %new.re.1.0.19, <8 x float> %new.im.1.0.21, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0. = fmul <8 x float> %re.0.0, <float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000>
  %new.re.2.0.22 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000>, <8 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <8 x float> %im.0.0, <float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000>
  %new.im.2.0.23 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000>, <8 x float> %new.im.2.0.)
  %new.re.2.0.24 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.0, <8 x float> <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>, <8 x float> %new.re.2.0.22)
  %new.re.2.0.25 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.0, <8 x float> <float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000>, <8 x float> %new.re.2.0.24)
  %new.im.2.0.26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.2.0, <8 x float> <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>, <8 x float> %new.im.2.0.23)
  %new.im.2.0.27 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.2.0, <8 x float> <float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000>, <8 x float> %new.im.2.0.26)
  %amp.merged.hi.2 = shufflevector <8 x float> %new.re.2.0.25, <8 x float> %new.im.2.0.27, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <8 x float> %re.1.0, <float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000>
  %new.re.3.0.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000>, <8 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <8 x float> %im.1.0, <float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000>
  %new.im.3.0.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000>, <8 x float> %new.im.3.0.)
  %new.re.3.0.30 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>, <8 x float> %new.re.3.0.28)
  %new.re.3.0.31 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000>, <8 x float> %new.re.3.0.30)
  %new.im.3.0.32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>, <8 x float> %new.im.3.0.29)
  %new.im.3.0.33 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000>, <8 x float> %new.im.3.0.32)
  %amp.merged.hi.3 = shufflevector <8 x float> %new.re.3.0.31, <8 x float> %new.im.3.0.33, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %new.re.4.0. = fmul <8 x float> %re.4.0, <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>
  %new.re.4.0.34 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.4.0, <8 x float> <float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000>, <8 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <8 x float> %im.4.0, <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>
  %new.im.4.0.35 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.4.0, <8 x float> <float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000>, <8 x float> %new.im.4.0.)
  %new.re.4.0.36 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.6.0, <8 x float> <float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000>, <8 x float> %new.re.4.0.34)
  %new.re.4.0.37 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.6.0, <8 x float> <float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000>, <8 x float> %new.re.4.0.36)
  %new.im.4.0.38 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.6.0, <8 x float> <float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000, float 0x3FC5B842E0000000>, <8 x float> %new.im.4.0.35)
  %new.im.4.0.39 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.6.0, <8 x float> <float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000>, <8 x float> %new.im.4.0.38)
  %amp.merged.hi.4 = shufflevector <8 x float> %new.re.4.0.37, <8 x float> %new.im.4.0.39, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 64
  %new.re.5.0. = fmul <8 x float> %re.5.0, <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>
  %new.re.5.0.40 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.5.0, <8 x float> <float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000>, <8 x float> %new.re.5.0.)
  %new.im.5.0. = fmul <8 x float> %im.5.0, <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>
  %new.im.5.0.41 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.5.0, <8 x float> <float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000>, <8 x float> %new.im.5.0.)
  %new.re.5.0.42 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000>, <8 x float> %new.re.5.0.40)
  %new.re.5.0.43 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000>, <8 x float> %new.re.5.0.42)
  %new.im.5.0.44 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000, float 0xBF9C71B900000000>, <8 x float> %new.im.5.0.41)
  %new.im.5.0.45 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000>, <8 x float> %new.im.5.0.44)
  %amp.merged.hi.5 = shufflevector <8 x float> %new.re.5.0.43, <8 x float> %new.im.5.0.45, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 64
  %new.re.6.0. = fmul <8 x float> %re.4.0, <float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000>
  %new.re.6.0.46 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.4.0, <8 x float> <float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000, float 0x3FD36A35E0000000>, <8 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <8 x float> %im.4.0, <float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000, float 0xBFC5B842E0000000>
  %new.im.6.0.47 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.4.0, <8 x float> <float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000, float 0xBFD36A35E0000000>, <8 x float> %new.im.6.0.)
  %new.re.6.0.48 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.6.0, <8 x float> <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>, <8 x float> %new.re.6.0.46)
  %new.re.6.0.49 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.6.0, <8 x float> <float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000, float 0x3FB32EB940000000>, <8 x float> %new.re.6.0.48)
  %new.im.6.0.50 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.6.0, <8 x float> <float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000, float 0x3FEDE8A220000000>, <8 x float> %new.im.6.0.47)
  %new.im.6.0.51 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.6.0, <8 x float> <float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000, float 0xBFB32EB940000000>, <8 x float> %new.im.6.0.50)
  %amp.merged.hi.6 = shufflevector <8 x float> %new.re.6.0.49, <8 x float> %new.im.6.0.51, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 64
  %new.re.7.0. = fmul <8 x float> %re.5.0, <float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000>
  %new.re.7.0.52 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.5.0, <8 x float> <float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000, float 0x3FD62CB4E0000000>, <8 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <8 x float> %im.5.0, <float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000, float 0x3F9C71B900000000>
  %new.im.7.0.53 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.5.0, <8 x float> <float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000, float 0xBFD62CB4E0000000>, <8 x float> %new.im.7.0.)
  %new.re.7.0.54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>, <8 x float> %new.re.7.0.52)
  %new.re.7.0.55 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000, float 0xBFDD4B9300000000>, <8 x float> %new.re.7.0.54)
  %new.im.7.0.56 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000, float 0x3FEA2FB9A0000000>, <8 x float> %new.im.7.0.53)
  %new.im.7.0.57 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000, float 0x3FDD4B9300000000>, <8 x float> %new.im.7.0.56)
  %amp.merged.hi.7 = shufflevector <8 x float> %new.re.7.0.55, <8 x float> %new.im.7.0.57, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 64
  %taskid.next = add nsw i64 %taskid59, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
