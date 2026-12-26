; ModuleID = 's98b_qaoa_c0_op13_w128Module'
source_filename = "s98b_qaoa_c0_op13_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op13_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond119 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond119, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid120 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = shl i64 %taskid120, 1
  %tmp.taskid1 = and i64 %tmp.taskid, 62
  %tmp.taskid2 = shl i64 %taskid120, 2
  %tmp.taskid3 = and i64 %tmp.taskid2, 1920
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid1, %tmp.taskid3
  %tmp.taskid5 = shl i64 %taskid120, 3
  %tmp.taskid6 = and i64 %tmp.taskid5, -4096
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 32
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 2048
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 2080
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 65536
  %sv.full.hi.4 = load <8 x float>, ptr %ptr.sv.hi.4, align 32
  %re.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 65568
  %sv.full.hi.5 = load <8 x float>, ptr %ptr.sv.hi.5, align 32
  %re.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 67584
  %sv.full.hi.6 = load <8 x float>, ptr %ptr.sv.hi.6, align 32
  %re.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 67616
  %sv.full.hi.7 = load <8 x float>, ptr %ptr.sv.hi.7, align 32
  %re.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000>, <4 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000>, <4 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000>, <4 x float> %new.im.0.0.11)
  %new.re.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000>, <4 x float> %new.re.0.0.10)
  %new.re.0.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000>, <4 x float> %new.re.0.0.13)
  %new.im.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000>, <4 x float> %new.im.0.0.12)
  %new.im.0.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000>, <4 x float> %new.im.0.0.15)
  %new.re.0.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>, <4 x float> %new.re.0.0.14)
  %new.re.0.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000>, <4 x float> %new.re.0.0.17)
  %new.im.0.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>, <4 x float> %new.im.0.0.16)
  %new.im.0.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000>, <4 x float> %new.im.0.0.19)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.18, <4 x float> %new.im.0.0.20, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.0.0, <float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000>
  %new.re.1.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.0.0, <float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000>
  %new.im.1.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>, <4 x float> %new.re.1.0.21)
  %new.re.1.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000>, <4 x float> %new.re.1.0.23)
  %new.im.1.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>, <4 x float> %new.im.1.0.22)
  %new.im.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000>, <4 x float> %new.im.1.0.25)
  %new.re.1.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>, <4 x float> %new.re.1.0.24)
  %new.re.1.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000>, <4 x float> %new.re.1.0.27)
  %new.im.1.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>, <4 x float> %new.im.1.0.26)
  %new.im.1.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000>, <4 x float> %new.im.1.0.29)
  %new.re.1.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000>, <4 x float> %new.re.1.0.28)
  %new.re.1.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000>, <4 x float> %new.re.1.0.31)
  %new.im.1.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000>, <4 x float> %new.im.1.0.30)
  %new.im.1.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000>, <4 x float> %new.im.1.0.33)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.32, <4 x float> %new.im.1.0.34, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.0.0, <float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000>
  %new.re.2.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.0.0, <float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000>
  %new.im.2.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>, <4 x float> %new.re.2.0.35)
  %new.re.2.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000>, <4 x float> %new.re.2.0.37)
  %new.im.2.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>, <4 x float> %new.im.2.0.36)
  %new.im.2.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000>, <4 x float> %new.im.2.0.39)
  %new.re.2.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>, <4 x float> %new.re.2.0.38)
  %new.re.2.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000>, <4 x float> %new.re.2.0.41)
  %new.im.2.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>, <4 x float> %new.im.2.0.40)
  %new.im.2.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000>, <4 x float> %new.im.2.0.43)
  %new.re.2.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000>, <4 x float> %new.re.2.0.42)
  %new.re.2.0.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000>, <4 x float> %new.re.2.0.45)
  %new.im.2.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000>, <4 x float> %new.im.2.0.44)
  %new.im.2.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000>, <4 x float> %new.im.2.0.47)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.46, <4 x float> %new.im.2.0.48, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.0.0, <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>
  %new.re.3.0.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.0.0, <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>
  %new.im.3.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000>, <4 x float> %new.re.3.0.49)
  %new.re.3.0.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000>, <4 x float> %new.re.3.0.51)
  %new.im.3.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000>, <4 x float> %new.im.3.0.50)
  %new.im.3.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000>, <4 x float> %new.im.3.0.53)
  %new.re.3.0.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000>, <4 x float> %new.re.3.0.52)
  %new.re.3.0.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000>, <4 x float> %new.re.3.0.55)
  %new.im.3.0.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000>, <4 x float> %new.im.3.0.54)
  %new.im.3.0.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000>, <4 x float> %new.im.3.0.57)
  %new.re.3.0.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>, <4 x float> %new.re.3.0.56)
  %new.re.3.0.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000>, <4 x float> %new.re.3.0.59)
  %new.im.3.0.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>, <4 x float> %new.im.3.0.58)
  %new.im.3.0.62 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000>, <4 x float> %new.im.3.0.61)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.60, <4 x float> %new.im.3.0.62, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %new.re.4.0. = fmul <4 x float> %re.4.0, <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>
  %new.re.4.0.63 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000>, <4 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <4 x float> %im.4.0, <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>
  %new.im.4.0.64 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000>, <4 x float> %new.im.4.0.)
  %new.re.4.0.65 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000>, <4 x float> %new.re.4.0.63)
  %new.re.4.0.66 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000>, <4 x float> %new.re.4.0.65)
  %new.im.4.0.67 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000, float 0xBFAF54D840000000>, <4 x float> %new.im.4.0.64)
  %new.im.4.0.68 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000>, <4 x float> %new.im.4.0.67)
  %new.re.4.0.69 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000>, <4 x float> %new.re.4.0.66)
  %new.re.4.0.70 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000>, <4 x float> %new.re.4.0.69)
  %new.im.4.0.71 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000, float 0x3FA59B02A0000000>, <4 x float> %new.im.4.0.68)
  %new.im.4.0.72 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000>, <4 x float> %new.im.4.0.71)
  %new.re.4.0.73 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>, <4 x float> %new.re.4.0.70)
  %new.re.4.0.74 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000>, <4 x float> %new.re.4.0.73)
  %new.im.4.0.75 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>, <4 x float> %new.im.4.0.72)
  %new.im.4.0.76 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000>, <4 x float> %new.im.4.0.75)
  %amp.merged.hi.4 = shufflevector <4 x float> %new.re.4.0.74, <4 x float> %new.im.4.0.76, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 32
  %new.re.5.0. = fmul <4 x float> %re.4.0, <float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000>
  %new.re.5.0.77 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000>, <4 x float> %new.re.5.0.)
  %new.im.5.0. = fmul <4 x float> %im.4.0, <float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000, float 0x3F927030A0000000>
  %new.im.5.0.78 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000>, <4 x float> %new.im.5.0.)
  %new.re.5.0.79 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>, <4 x float> %new.re.5.0.77)
  %new.re.5.0.80 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000>, <4 x float> %new.re.5.0.79)
  %new.im.5.0.81 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>, <4 x float> %new.im.5.0.78)
  %new.im.5.0.82 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000>, <4 x float> %new.im.5.0.81)
  %new.re.5.0.83 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>, <4 x float> %new.re.5.0.80)
  %new.re.5.0.84 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000>, <4 x float> %new.re.5.0.83)
  %new.im.5.0.85 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>, <4 x float> %new.im.5.0.82)
  %new.im.5.0.86 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000>, <4 x float> %new.im.5.0.85)
  %new.re.5.0.87 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000>, <4 x float> %new.re.5.0.84)
  %new.re.5.0.88 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000>, <4 x float> %new.re.5.0.87)
  %new.im.5.0.89 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000, float 0xBF896DE440000000>, <4 x float> %new.im.5.0.86)
  %new.im.5.0.90 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000>, <4 x float> %new.im.5.0.89)
  %amp.merged.hi.5 = shufflevector <4 x float> %new.re.5.0.88, <4 x float> %new.im.5.0.90, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 32
  %new.re.6.0. = fmul <4 x float> %re.4.0, <float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000>
  %new.re.6.0.91 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000, float 0x3FC6126BE0000000>, <4 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <4 x float> %im.4.0, <float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000, float 0xBFA59B02A0000000>
  %new.im.6.0.92 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000, float 0xBFC6126BE0000000>, <4 x float> %new.im.6.0.)
  %new.re.6.0.93 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>, <4 x float> %new.re.6.0.91)
  %new.re.6.0.94 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000, float 0x3F6B9AAF00000000>, <4 x float> %new.re.6.0.93)
  %new.im.6.0.95 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000, float 0xBFA89B3B00000000>, <4 x float> %new.im.6.0.92)
  %new.im.6.0.96 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000, float 0xBF6B9AAF00000000>, <4 x float> %new.im.6.0.95)
  %new.re.6.0.97 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>, <4 x float> %new.re.6.0.94)
  %new.re.6.0.98 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000, float 0x3FB0FC47E0000000>, <4 x float> %new.re.6.0.97)
  %new.im.6.0.99 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000, float 0x3FEE4819A0000000>, <4 x float> %new.im.6.0.96)
  %new.im.6.0.100 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000, float 0xBFB0FC47E0000000>, <4 x float> %new.im.6.0.99)
  %new.re.6.0.101 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000>, <4 x float> %new.re.6.0.98)
  %new.re.6.0.102 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000, float 0x3FD0010160000000>, <4 x float> %new.re.6.0.101)
  %new.im.6.0.103 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000, float 0x3FAF54D840000000>, <4 x float> %new.im.6.0.100)
  %new.im.6.0.104 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000, float 0xBFD0010160000000>, <4 x float> %new.im.6.0.103)
  %amp.merged.hi.6 = shufflevector <4 x float> %new.re.6.0.102, <4 x float> %new.im.6.0.104, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 32
  %new.re.7.0. = fmul <4 x float> %re.4.0, <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>
  %new.re.7.0.105 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000, float 0xBF87741400000000>, <4 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <4 x float> %im.4.0, <float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000, float 0xBFA7F5B3E0000000>
  %new.im.7.0.106 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000, float 0x3F87741400000000>, <4 x float> %new.im.7.0.)
  %new.re.7.0.107 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000>, <4 x float> %new.re.7.0.105)
  %new.re.7.0.108 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000, float 0x3FC6AAE820000000>, <4 x float> %new.re.7.0.107)
  %new.im.7.0.109 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000, float 0x3F896DE440000000>, <4 x float> %new.im.7.0.106)
  %new.im.7.0.110 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000, float 0xBFC6AAE820000000>, <4 x float> %new.im.7.0.109)
  %new.re.7.0.111 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000>, <4 x float> %new.re.7.0.108)
  %new.re.7.0.112 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000, float 0x3FD06F91C0000000>, <4 x float> %new.re.7.0.111)
  %new.im.7.0.113 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000, float 0xBF927030A0000000>, <4 x float> %new.im.7.0.110)
  %new.im.7.0.114 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000, float 0xBFD06F91C0000000>, <4 x float> %new.im.7.0.113)
  %new.re.7.0.115 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>, <4 x float> %new.re.7.0.112)
  %new.re.7.0.116 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000, float 0xBFCCDCDFA0000000>, <4 x float> %new.re.7.0.115)
  %new.im.7.0.117 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000, float 0x3FED7C6520000000>, <4 x float> %new.im.7.0.114)
  %new.im.7.0.118 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000, float 0x3FCCDCDFA0000000>, <4 x float> %new.im.7.0.117)
  %amp.merged.hi.7 = shufflevector <4 x float> %new.re.7.0.116, <4 x float> %new.im.7.0.118, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 32
  %taskid.next = add nsw i64 %taskid120, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
