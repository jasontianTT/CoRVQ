; ModuleID = 's98b_qaoa_c0_op46_w128Module'
source_filename = "s98b_qaoa_c0_op46_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op46_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond90 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond90, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid91 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid91, 511
  %tmp.taskid2 = shl i64 %taskid91, 2
  %tmp.taskid3 = and i64 %tmp.taskid2, -2048
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.0.1 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 32768
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.1.1 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.2.1 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.2.1 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 98304
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 0, i32 1, i32 8, i32 9>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 4, i32 5, i32 12, i32 13>
  %re.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 2, i32 3, i32 10, i32 11>
  %im.3.1 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <4 x i32> <i32 6, i32 7, i32 14, i32 15>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>
  %new.im.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000>, <4 x float> %new.re.0.0.4)
  %new.im.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000>, <4 x float> %new.im.0.0.5)
  %new.re.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000>, <4 x float> %new.re.0.0.6)
  %new.im.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000>, <4 x float> %new.im.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>, <4 x float> %new.re.0.0.8)
  %new.re.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000>, <4 x float> %new.re.0.0.10)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>, <4 x float> %new.im.0.0.9)
  %new.im.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000>, <4 x float> %new.im.0.0.12)
  %new.re.0.1. = fmul <4 x float> %re.0.0, <float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000>
  %new.re.0.1.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.0, <float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000>
  %new.im.0.1.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000>, <4 x float> %new.im.0.1.)
  %new.re.0.1.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.re.0.1.14)
  %new.im.0.1.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.im.0.1.15)
  %new.re.0.1.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.re.0.1.16)
  %new.im.0.1.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.im.0.1.17)
  %new.re.0.1.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000>, <4 x float> %new.re.0.1.18)
  %new.re.0.1.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000>, <4 x float> %new.re.0.1.20)
  %new.im.0.1.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000>, <4 x float> %new.im.0.1.19)
  %new.im.0.1.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000>, <4 x float> %new.im.0.1.22)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.11, <4 x float> %new.re.0.1.21, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.13, <4 x float> %new.im.0.1.23, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <4 x float> %re.1.0, <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>
  %new.re.1.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.1.0, <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>
  %new.im.1.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000>, <4 x float> %new.re.1.0.24)
  %new.im.1.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000>, <4 x float> %new.im.1.0.25)
  %new.re.1.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000>, <4 x float> %new.re.1.0.26)
  %new.im.1.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000>, <4 x float> %new.im.1.0.27)
  %new.re.1.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>, <4 x float> %new.re.1.0.28)
  %new.re.1.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000>, <4 x float> %new.re.1.0.30)
  %new.im.1.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>, <4 x float> %new.im.1.0.29)
  %new.im.1.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000>, <4 x float> %new.im.1.0.32)
  %new.re.1.1. = fmul <4 x float> %re.1.0, <float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000>
  %new.re.1.1.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000>, <4 x float> %new.re.1.1.)
  %new.im.1.1. = fmul <4 x float> %im.1.0, <float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000>
  %new.im.1.1.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000>, <4 x float> %new.im.1.1.)
  %new.re.1.1.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.re.1.1.34)
  %new.im.1.1.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.im.1.1.35)
  %new.re.1.1.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.re.1.1.36)
  %new.im.1.1.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.im.1.1.37)
  %new.re.1.1.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000>, <4 x float> %new.re.1.1.38)
  %new.re.1.1.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000>, <4 x float> %new.re.1.1.40)
  %new.im.1.1.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000>, <4 x float> %new.im.1.1.39)
  %new.im.1.1.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000>, <4 x float> %new.im.1.1.42)
  %re.merged.0.044 = shufflevector <4 x float> %new.re.1.0.31, <4 x float> %new.re.1.1.41, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.045 = shufflevector <4 x float> %new.im.1.0.33, <4 x float> %new.im.1.1.43, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.1 = shufflevector <8 x float> %re.merged.0.044, <8 x float> %im.merged.0.045, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0. = fmul <4 x float> %re.0.0, <float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000>
  %new.re.2.0.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.0.0, <float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000, float 0x3FCBAB5580000000>
  %new.im.2.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.re.2.0.46)
  %new.im.2.0.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.im.2.0.47)
  %new.re.2.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.re.2.0.48)
  %new.im.2.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.im.2.0.49)
  %new.re.2.0.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000>, <4 x float> %new.re.2.0.50)
  %new.re.2.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000>, <4 x float> %new.re.2.0.52)
  %new.im.2.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000, float 0xBFCBAB5560000000>, <4 x float> %new.im.2.0.51)
  %new.im.2.0.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000>, <4 x float> %new.im.2.0.54)
  %new.re.2.1. = fmul <4 x float> %re.0.0, <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>
  %new.re.2.1.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000>, <4 x float> %new.re.2.1.)
  %new.im.2.1. = fmul <4 x float> %im.0.0, <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>
  %new.im.2.1.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000>, <4 x float> %new.im.2.1.)
  %new.re.2.1.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000>, <4 x float> %new.re.2.1.56)
  %new.im.2.1.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000>, <4 x float> %new.im.2.1.57)
  %new.re.2.1.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000>, <4 x float> %new.re.2.1.58)
  %new.im.2.1.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000>, <4 x float> %new.im.2.1.59)
  %new.re.2.1.62 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>, <4 x float> %new.re.2.1.60)
  %new.re.2.1.63 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000>, <4 x float> %new.re.2.1.62)
  %new.im.2.1.64 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>, <4 x float> %new.im.2.1.61)
  %new.im.2.1.65 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000>, <4 x float> %new.im.2.1.64)
  %re.merged.0.066 = shufflevector <4 x float> %new.re.2.0.53, <4 x float> %new.re.2.1.63, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.067 = shufflevector <4 x float> %new.im.2.0.55, <4 x float> %new.im.2.1.65, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.2 = shufflevector <8 x float> %re.merged.0.066, <8 x float> %im.merged.0.067, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <4 x float> %re.1.0, <float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000>
  %new.re.3.0.68 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000, float 0x3FD4A99420000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.1.0, <float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000, float 0xBFCBAB5580000000>
  %new.im.3.0.69 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000, float 0xBFD4A99420000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.70 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.re.3.0.68)
  %new.im.3.0.71 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000, float 0xBFC7B7B680000000>, <4 x float> %new.im.3.0.69)
  %new.re.3.0.72 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.re.3.0.70)
  %new.im.3.0.73 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000, float 0x3FEA121240000000>, <4 x float> %new.im.3.0.71)
  %new.re.3.0.74 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000>, <4 x float> %new.re.3.0.72)
  %new.re.3.0.75 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000, float 0x3FD4A99400000000>, <4 x float> %new.re.3.0.74)
  %new.im.3.0.76 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000, float 0x3FCBAB5560000000>, <4 x float> %new.im.3.0.73)
  %new.im.3.0.77 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000, float 0xBFD4A99400000000>, <4 x float> %new.im.3.0.76)
  %new.re.3.1. = fmul <4 x float> %re.1.0, <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>
  %new.re.3.1.78 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000, float 0xBFBA6420E0000000>, <4 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <4 x float> %im.1.0, <float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000, float 0xBFC3B53BA0000000>
  %new.im.3.1.79 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000, float 0x3FBA6420E0000000>, <4 x float> %new.im.3.1.)
  %new.re.3.1.80 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000, float 0x3FD8DDC560000000>, <4 x float> %new.re.3.1.78)
  %new.im.3.1.81 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000, float 0xBFD8DDC560000000>, <4 x float> %new.im.3.1.79)
  %new.re.3.1.82 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000, float 0x3FD8DDC580000000>, <4 x float> %new.re.3.1.80)
  %new.im.3.1.83 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000, float 0xBFD8DDC580000000>, <4 x float> %new.im.3.1.81)
  %new.re.3.1.84 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>, <4 x float> %new.re.3.1.82)
  %new.re.3.1.85 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000, float 0xBFDD0262E0000000>, <4 x float> %new.re.3.1.84)
  %new.im.3.1.86 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000, float 0x3FE5A9C1E0000000>, <4 x float> %new.im.3.1.83)
  %new.im.3.1.87 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000, float 0x3FDD0262E0000000>, <4 x float> %new.im.3.1.86)
  %re.merged.0.088 = shufflevector <4 x float> %new.re.3.0.75, <4 x float> %new.re.3.1.85, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.089 = shufflevector <4 x float> %new.im.3.0.77, <4 x float> %new.im.3.1.87, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.3 = shufflevector <8 x float> %re.merged.0.088, <8 x float> %im.merged.0.089, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %taskid.next = add nsw i64 %taskid91, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
