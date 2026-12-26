; ModuleID = 's98b_hub_c0_op33_w128Module'
source_filename = "s98b_hub_c0_op33_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_hub_c0_op33_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond57 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond57, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid58 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %ptr.sv.begin = getelementptr <64 x float>, ptr %p.sv.arg, i64 %taskid58
  %sv.full.hi.0 = load <64 x float>, ptr %ptr.sv.begin, align 256
  %re.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 0, i32 16, i32 32, i32 48>
  %im.0.0 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 4, i32 20, i32 36, i32 52>
  %re.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 1, i32 17, i32 33, i32 49>
  %im.0.1 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 5, i32 21, i32 37, i32 53>
  %re.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 2, i32 18, i32 34, i32 50>
  %im.0.2 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 6, i32 22, i32 38, i32 54>
  %re.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 3, i32 19, i32 35, i32 51>
  %im.0.3 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 7, i32 23, i32 39, i32 55>
  %re.0.4 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 8, i32 24, i32 40, i32 56>
  %im.0.4 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 12, i32 28, i32 44, i32 60>
  %re.0.5 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 9, i32 25, i32 41, i32 57>
  %im.0.5 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 13, i32 29, i32 45, i32 61>
  %re.0.6 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 10, i32 26, i32 42, i32 58>
  %im.0.6 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 14, i32 30, i32 46, i32 62>
  %re.0.7 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 11, i32 27, i32 43, i32 59>
  %im.0.7 = shufflevector <64 x float> %sv.full.hi.0, <64 x float> poison, <4 x i32> <i32 15, i32 31, i32 47, i32 63>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEFF635A0000000, float 0x3FEFF635A0000000, float 0x3FEFF635A0000000, float 0x3FEFF635A0000000>
  %new.re.0.0.1 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FA9066800000000, float 0x3FA9066800000000, float 0x3FA9066800000000, float 0x3FA9066800000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEFF635A0000000, float 0x3FEFF635A0000000, float 0x3FEFF635A0000000, float 0x3FEFF635A0000000>
  %new.im.0.0.2 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFA9066800000000, float 0xBFA9066800000000, float 0xBFA9066800000000, float 0xBFA9066800000000>, <4 x float> %new.im.0.0.)
  %new.re.0.1. = fmul <4 x float> %re.0.1, <float 0x3FE44DD6A0000000, float 0x3FE44DD6A0000000, float 0x3FE44DD6A0000000, float 0x3FE44DD6A0000000>
  %new.re.0.1.3 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FE2A47C20000000, float 0x3FE2A47C20000000, float 0x3FE2A47C20000000, float 0x3FE2A47C20000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.1, <float 0x3FE44DD6A0000000, float 0x3FE44DD6A0000000, float 0x3FE44DD6A0000000, float 0x3FE44DD6A0000000>
  %new.im.0.1.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFE2A47C20000000, float 0xBFE2A47C20000000, float 0xBFE2A47C20000000, float 0xBFE2A47C20000000>, <4 x float> %new.im.0.1.)
  %new.re.0.1.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFD5FC8260000000, float 0xBFD5FC8260000000, float 0xBFD5FC8260000000, float 0xBFD5FC8260000000>, <4 x float> %new.re.0.1.3)
  %new.re.0.1.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0x3FD7F22840000000, float 0x3FD7F22840000000, float 0x3FD7F22840000000, float 0x3FD7F22840000000>, <4 x float> %new.re.0.1.5)
  %new.im.0.1.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0xBFD5FC8260000000, float 0xBFD5FC8260000000, float 0xBFD5FC8260000000, float 0xBFD5FC8260000000>, <4 x float> %new.im.0.1.4)
  %new.im.0.1.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFD7F22840000000, float 0xBFD7F22840000000, float 0xBFD7F22840000000, float 0xBFD7F22840000000>, <4 x float> %new.im.0.1.7)
  %new.re.0.2. = fmul <4 x float> %re.0.1, <float 0xBFAC6EFAC0000000, float 0xBFAC6EFAC0000000, float 0xBFAC6EFAC0000000, float 0xBFAC6EFAC0000000>
  %new.re.0.2.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBFB66C9920000000, float 0xBFB66C9920000000, float 0xBFB66C9920000000, float 0xBFB66C9920000000>, <4 x float> %new.re.0.2.)
  %new.im.0.2. = fmul <4 x float> %im.0.1, <float 0xBFAC6EFAC0000000, float 0xBFAC6EFAC0000000, float 0xBFAC6EFAC0000000, float 0xBFAC6EFAC0000000>
  %new.im.0.2.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FB66C9920000000, float 0x3FB66C9920000000, float 0x3FB66C9920000000, float 0x3FB66C9920000000>, <4 x float> %new.im.0.2.)
  %new.re.0.2.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFC3038720000000, float 0xBFC3038720000000, float 0xBFC3038720000000, float 0xBFC3038720000000>, <4 x float> %new.re.0.2.9)
  %new.re.0.2.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0x3FB81BF040000000, float 0x3FB81BF040000000, float 0x3FB81BF040000000, float 0x3FB81BF040000000>, <4 x float> %new.re.0.2.11)
  %new.im.0.2.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0xBFC3038720000000, float 0xBFC3038720000000, float 0xBFC3038720000000, float 0xBFC3038720000000>, <4 x float> %new.im.0.2.10)
  %new.im.0.2.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFB81BF040000000, float 0xBFB81BF040000000, float 0xBFB81BF040000000, float 0xBFB81BF040000000>, <4 x float> %new.im.0.2.13)
  %new.re.0.2.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0x3FE656D0C0000000, float 0x3FE656D0C0000000, float 0x3FE656D0C0000000, float 0x3FE656D0C0000000>, <4 x float> %new.re.0.2.12)
  %new.re.0.2.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0x3FE5F5EEC0000000, float 0x3FE5F5EEC0000000, float 0x3FE5F5EEC0000000, float 0x3FE5F5EEC0000000>, <4 x float> %new.re.0.2.15)
  %new.im.0.2.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0x3FE656D0C0000000, float 0x3FE656D0C0000000, float 0x3FE656D0C0000000, float 0x3FE656D0C0000000>, <4 x float> %new.im.0.2.14)
  %new.im.0.2.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0xBFE5F5EEC0000000, float 0xBFE5F5EEC0000000, float 0xBFE5F5EEC0000000, float 0xBFE5F5EEC0000000>, <4 x float> %new.im.0.2.17)
  %new.re.0.3. = fmul <4 x float> %re.0.3, <float 0x3FE438A640000000, float 0x3FE438A640000000, float 0x3FE438A640000000, float 0x3FE438A640000000>
  %new.re.0.3.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.3, <4 x float> <float 0x3FD18B4620000000, float 0x3FD18B4620000000, float 0x3FD18B4620000000, float 0x3FD18B4620000000>, <4 x float> %new.re.0.3.)
  %new.im.0.3. = fmul <4 x float> %im.0.3, <float 0x3FE438A640000000, float 0x3FE438A640000000, float 0x3FE438A640000000, float 0x3FE438A640000000>
  %new.im.0.3.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.3, <4 x float> <float 0xBFD18B4620000000, float 0xBFD18B4620000000, float 0xBFD18B4620000000, float 0xBFD18B4620000000>, <4 x float> %new.im.0.3.)
  %new.re.0.3.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFD2E01500000000, float 0xBFD2E01500000000, float 0xBFD2E01500000000, float 0xBFD2E01500000000>, <4 x float> %new.re.0.3.19)
  %new.re.0.3.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0x3FE19D0B40000000, float 0x3FE19D0B40000000, float 0x3FE19D0B40000000, float 0x3FE19D0B40000000>, <4 x float> %new.re.0.3.21)
  %new.im.0.3.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0xBFD2E01500000000, float 0xBFD2E01500000000, float 0xBFD2E01500000000, float 0xBFD2E01500000000>, <4 x float> %new.im.0.3.20)
  %new.im.0.3.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFE19D0B40000000, float 0xBFE19D0B40000000, float 0xBFE19D0B40000000, float 0xBFE19D0B40000000>, <4 x float> %new.im.0.3.23)
  %new.re.0.3.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0xBFD4C5D0C0000000, float 0xBFD4C5D0C0000000, float 0xBFD4C5D0C0000000, float 0xBFD4C5D0C0000000>, <4 x float> %new.re.0.3.22)
  %new.re.0.3.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0xBFC642CB80000000, float 0xBFC642CB80000000, float 0xBFC642CB80000000, float 0xBFC642CB80000000>, <4 x float> %new.re.0.3.25)
  %new.im.0.3.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0xBFD4C5D0C0000000, float 0xBFD4C5D0C0000000, float 0xBFD4C5D0C0000000, float 0xBFD4C5D0C0000000>, <4 x float> %new.im.0.3.24)
  %new.im.0.3.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0x3FC642CB80000000, float 0x3FC642CB80000000, float 0x3FC642CB80000000, float 0x3FC642CB80000000>, <4 x float> %new.im.0.3.27)
  %new.re.0.4. = fmul <4 x float> %re.0.1, <float 0xBFDFAA1AA0000000, float 0xBFDFAA1AA0000000, float 0xBFDFAA1AA0000000, float 0xBFDFAA1AA0000000>
  %new.re.0.4.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBFA96F8480000000, float 0xBFA96F8480000000, float 0xBFA96F8480000000, float 0xBFA96F8480000000>, <4 x float> %new.re.0.4.)
  %new.im.0.4. = fmul <4 x float> %im.0.1, <float 0xBFDFAA1AA0000000, float 0xBFDFAA1AA0000000, float 0xBFDFAA1AA0000000, float 0xBFDFAA1AA0000000>
  %new.im.0.4.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FA96F8480000000, float 0x3FA96F8480000000, float 0x3FA96F8480000000, float 0x3FA96F8480000000>, <4 x float> %new.im.0.4.)
  %new.re.0.4.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFB5913300000000, float 0xBFB5913300000000, float 0xBFB5913300000000, float 0xBFB5913300000000>, <4 x float> %new.re.0.4.29)
  %new.re.0.4.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0x3FEAD944E0000000, float 0x3FEAD944E0000000, float 0x3FEAD944E0000000, float 0x3FEAD944E0000000>, <4 x float> %new.re.0.4.31)
  %new.im.0.4.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.2, <4 x float> <float 0xBFB5913300000000, float 0xBFB5913300000000, float 0xBFB5913300000000, float 0xBFB5913300000000>, <4 x float> %new.im.0.4.30)
  %new.im.0.4.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.2, <4 x float> <float 0xBFEAD944E0000000, float 0xBFEAD944E0000000, float 0xBFEAD944E0000000, float 0xBFEAD944E0000000>, <4 x float> %new.im.0.4.33)
  %new.re.0.4.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0xBFC9EB4DC0000000, float 0xBFC9EB4DC0000000, float 0xBFC9EB4DC0000000, float 0xBFC9EB4DC0000000>, <4 x float> %new.re.0.4.32)
  %new.re.0.4.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0x3F9ADC8680000000, float 0x3F9ADC8680000000, float 0x3F9ADC8680000000, float 0x3F9ADC8680000000>, <4 x float> %new.re.0.4.35)
  %new.im.0.4.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.4, <4 x float> <float 0xBFC9EB4DC0000000, float 0xBFC9EB4DC0000000, float 0xBFC9EB4DC0000000, float 0xBFC9EB4DC0000000>, <4 x float> %new.im.0.4.34)
  %new.im.0.4.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.4, <4 x float> <float 0xBF9ADC8680000000, float 0xBF9ADC8680000000, float 0xBF9ADC8680000000, float 0xBF9ADC8680000000>, <4 x float> %new.im.0.4.37)
  %new.re.0.5. = fmul <4 x float> %re.0.3, <float 0x3FA217D500000000, float 0x3FA217D500000000, float 0x3FA217D500000000, float 0x3FA217D500000000>
  %new.re.0.5.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.3, <4 x float> <float 0xBFE72BA680000000, float 0xBFE72BA680000000, float 0xBFE72BA680000000, float 0xBFE72BA680000000>, <4 x float> %new.re.0.5.)
  %new.im.0.5. = fmul <4 x float> %im.0.3, <float 0x3FA217D500000000, float 0x3FA217D500000000, float 0x3FA217D500000000, float 0x3FA217D500000000>
  %new.im.0.5.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.3, <4 x float> <float 0x3FE72BA680000000, float 0x3FE72BA680000000, float 0x3FE72BA680000000, float 0x3FE72BA680000000>, <4 x float> %new.im.0.5.)
  %new.re.0.5.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFE2D2B980000000, float 0xBFE2D2B980000000, float 0xBFE2D2B980000000, float 0xBFE2D2B980000000>, <4 x float> %new.re.0.5.39)
  %new.re.0.5.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0xBFB3E51200000000, float 0xBFB3E51200000000, float 0xBFB3E51200000000, float 0xBFB3E51200000000>, <4 x float> %new.re.0.5.41)
  %new.im.0.5.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0xBFE2D2B980000000, float 0xBFE2D2B980000000, float 0xBFE2D2B980000000, float 0xBFE2D2B980000000>, <4 x float> %new.im.0.5.40)
  %new.im.0.5.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0x3FB3E51200000000, float 0x3FB3E51200000000, float 0x3FB3E51200000000, float 0x3FB3E51200000000>, <4 x float> %new.im.0.5.43)
  %new.re.0.5.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0x3FA7769900000000, float 0x3FA7769900000000, float 0x3FA7769900000000, float 0x3FA7769900000000>, <4 x float> %new.re.0.5.42)
  %new.re.0.5.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0xBFD6330AC0000000, float 0xBFD6330AC0000000, float 0xBFD6330AC0000000, float 0xBFD6330AC0000000>, <4 x float> %new.re.0.5.45)
  %new.im.0.5.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0x3FA7769900000000, float 0x3FA7769900000000, float 0x3FA7769900000000, float 0x3FA7769900000000>, <4 x float> %new.im.0.5.44)
  %new.im.0.5.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0x3FD6330AC0000000, float 0x3FD6330AC0000000, float 0x3FD6330AC0000000, float 0x3FD6330AC0000000>, <4 x float> %new.im.0.5.47)
  %new.re.0.6. = fmul <4 x float> %re.0.5, <float 0xBFD76E1480000000, float 0xBFD76E1480000000, float 0xBFD76E1480000000, float 0xBFD76E1480000000>
  %new.re.0.6.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.5, <4 x float> <float 0x3FD6890D20000000, float 0x3FD6890D20000000, float 0x3FD6890D20000000, float 0x3FD6890D20000000>, <4 x float> %new.re.0.6.)
  %new.im.0.6. = fmul <4 x float> %im.0.5, <float 0xBFD76E1480000000, float 0xBFD76E1480000000, float 0xBFD76E1480000000, float 0xBFD76E1480000000>
  %new.im.0.6.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.5, <4 x float> <float 0xBFD6890D20000000, float 0xBFD6890D20000000, float 0xBFD6890D20000000, float 0xBFD6890D20000000>, <4 x float> %new.im.0.6.)
  %new.re.0.6.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0x3FE31BA720000000, float 0x3FE31BA720000000, float 0x3FE31BA720000000, float 0x3FE31BA720000000>, <4 x float> %new.re.0.6.49)
  %new.re.0.6.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0x3FE3DDD980000000, float 0x3FE3DDD980000000, float 0x3FE3DDD980000000, float 0x3FE3DDD980000000>, <4 x float> %new.re.0.6.51)
  %new.im.0.6.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.6, <4 x float> <float 0x3FE31BA720000000, float 0x3FE31BA720000000, float 0x3FE31BA720000000, float 0x3FE31BA720000000>, <4 x float> %new.im.0.6.50)
  %new.im.0.6.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.6, <4 x float> <float 0xBFE3DDD980000000, float 0xBFE3DDD980000000, float 0xBFE3DDD980000000, float 0xBFE3DDD980000000>, <4 x float> %new.im.0.6.53)
  %new.re.0.7. = fmul <4 x float> %re.0.7, <float 0xBFCC97ADC0000000, float 0xBFCC97ADC0000000, float 0xBFCC97ADC0000000, float 0xBFCC97ADC0000000>
  %new.re.0.7.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.7, <4 x float> <float 0xBFEF310080000000, float 0xBFEF310080000000, float 0xBFEF310080000000, float 0xBFEF310080000000>, <4 x float> %new.re.0.7.)
  %new.im.0.7. = fmul <4 x float> %im.0.7, <float 0xBFCC97ADC0000000, float 0xBFCC97ADC0000000, float 0xBFCC97ADC0000000, float 0xBFCC97ADC0000000>
  %new.im.0.7.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.7, <4 x float> <float 0x3FEF310080000000, float 0x3FEF310080000000, float 0x3FEF310080000000, float 0x3FEF310080000000>, <4 x float> %new.im.0.7.)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.1, <4 x float> %new.re.0.1.6, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.2, <4 x float> %new.im.0.1.8, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.0.1 = shufflevector <4 x float> %new.re.0.2.16, <4 x float> %new.re.0.3.26, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.1 = shufflevector <4 x float> %new.im.0.2.18, <4 x float> %new.im.0.3.28, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.0.2 = shufflevector <4 x float> %new.re.0.4.36, <4 x float> %new.re.0.5.46, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.2 = shufflevector <4 x float> %new.im.0.4.38, <4 x float> %new.im.0.5.48, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.0.3 = shufflevector <4 x float> %new.re.0.6.52, <4 x float> %new.re.0.7.55, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %im.merged.0.3 = shufflevector <4 x float> %new.im.0.6.54, <4 x float> %new.im.0.7.56, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>
  %re.merged.1.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %re.merged.0.1, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.1.0 = shufflevector <8 x float> %im.merged.0.0, <8 x float> %im.merged.0.1, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %re.merged.1.1 = shufflevector <8 x float> %re.merged.0.2, <8 x float> %re.merged.0.3, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %im.merged.1.1 = shufflevector <8 x float> %im.merged.0.2, <8 x float> %im.merged.0.3, <16 x i32> <i32 0, i32 1, i32 8, i32 9, i32 2, i32 3, i32 10, i32 11, i32 4, i32 5, i32 12, i32 13, i32 6, i32 7, i32 14, i32 15>
  %re.merged.2.0 = shufflevector <16 x float> %re.merged.1.0, <16 x float> %re.merged.1.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %im.merged.2.0 = shufflevector <16 x float> %im.merged.1.0, <16 x float> %im.merged.1.1, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 18, i32 19, i32 4, i32 5, i32 6, i32 7, i32 20, i32 21, i32 22, i32 23, i32 8, i32 9, i32 10, i32 11, i32 24, i32 25, i32 26, i32 27, i32 12, i32 13, i32 14, i32 15, i32 28, i32 29, i32 30, i32 31>
  %amp.merged.hi.0 = shufflevector <32 x float> %re.merged.2.0, <32 x float> %im.merged.2.0, <64 x i32> <i32 0, i32 1, i32 2, i32 3, i32 32, i32 33, i32 34, i32 35, i32 4, i32 5, i32 6, i32 7, i32 36, i32 37, i32 38, i32 39, i32 8, i32 9, i32 10, i32 11, i32 40, i32 41, i32 42, i32 43, i32 12, i32 13, i32 14, i32 15, i32 44, i32 45, i32 46, i32 47, i32 16, i32 17, i32 18, i32 19, i32 48, i32 49, i32 50, i32 51, i32 20, i32 21, i32 22, i32 23, i32 52, i32 53, i32 54, i32 55, i32 24, i32 25, i32 26, i32 27, i32 56, i32 57, i32 58, i32 59, i32 28, i32 29, i32 30, i32 31, i32 60, i32 61, i32 62, i32 63>
  store <64 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 256
  %taskid.next = add nsw i64 %taskid58, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
