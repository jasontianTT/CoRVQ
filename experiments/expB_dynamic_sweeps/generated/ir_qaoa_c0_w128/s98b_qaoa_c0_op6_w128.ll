; ModuleID = 's98b_qaoa_c0_op6_w128Module'
source_filename = "s98b_qaoa_c0_op6_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op6_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond116 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond116, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid117 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = shl i64 %taskid117, 2
  %tmp.taskid1 = and i64 %tmp.taskid, 124
  %tmp.taskid2 = shl i64 %taskid117, 3
  %tmp.taskid3 = and i64 %tmp.taskid2, -256
  %idx.begin = or disjoint i64 %tmp.taskid1, %tmp.taskid3
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 32
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 64
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 96
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 4096
  %sv.full.hi.4 = load <8 x float>, ptr %ptr.sv.hi.4, align 32
  %re.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 4128
  %sv.full.hi.5 = load <8 x float>, ptr %ptr.sv.hi.5, align 32
  %re.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 4160
  %sv.full.hi.6 = load <8 x float>, ptr %ptr.sv.hi.6, align 32
  %re.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 4192
  %sv.full.hi.7 = load <8 x float>, ptr %ptr.sv.hi.7, align 32
  %re.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>
  %new.im.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>, <4 x float> %new.re.0.0.4)
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.re.0.0.6)
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>, <4 x float> %new.im.0.0.5)
  %new.im.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.im.0.0.8)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.re.0.0.10)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.im.0.0.9)
  %new.im.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.im.0.0.12)
  %new.re.0.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>, <4 x float> %new.re.0.0.11)
  %new.re.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.re.0.0.14)
  %new.im.0.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>, <4 x float> %new.im.0.0.13)
  %new.im.0.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.im.0.0.16)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.15, <4 x float> %new.im.0.0.17, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.1.0, <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>
  %new.re.1.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.1.0, <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>
  %new.im.1.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>, <4 x float> %new.re.1.0.18)
  %new.re.1.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.re.1.0.20)
  %new.im.1.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>, <4 x float> %new.im.1.0.19)
  %new.im.1.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.im.1.0.22)
  %new.re.1.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.re.1.0.21)
  %new.re.1.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.re.1.0.24)
  %new.im.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.im.1.0.23)
  %new.im.1.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.im.1.0.26)
  %new.re.1.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>, <4 x float> %new.re.1.0.25)
  %new.re.1.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.re.1.0.28)
  %new.im.1.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>, <4 x float> %new.im.1.0.27)
  %new.im.1.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.im.1.0.30)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.29, <4 x float> %new.im.1.0.31, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.0.0, <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>
  %new.re.2.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.0.0, <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>
  %new.im.2.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.re.2.0.32)
  %new.re.2.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.re.2.0.34)
  %new.im.2.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.im.2.0.33)
  %new.im.2.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.im.2.0.36)
  %new.re.2.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>, <4 x float> %new.re.2.0.35)
  %new.re.2.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.re.2.0.38)
  %new.im.2.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>, <4 x float> %new.im.2.0.37)
  %new.im.2.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.im.2.0.40)
  %new.re.2.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.re.2.0.39)
  %new.re.2.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.re.2.0.42)
  %new.im.2.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.im.2.0.41)
  %new.im.2.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.im.2.0.44)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.43, <4 x float> %new.im.2.0.45, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.1.0, <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>
  %new.re.3.0.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.1.0, <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>
  %new.im.3.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.re.3.0.46)
  %new.re.3.0.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.re.3.0.48)
  %new.im.3.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.im.3.0.47)
  %new.im.3.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.im.3.0.50)
  %new.re.3.0.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>, <4 x float> %new.re.3.0.49)
  %new.re.3.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.re.3.0.52)
  %new.im.3.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>, <4 x float> %new.im.3.0.51)
  %new.im.3.0.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.im.3.0.54)
  %new.re.3.0.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.re.3.0.53)
  %new.re.3.0.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.re.3.0.56)
  %new.im.3.0.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.im.3.0.55)
  %new.im.3.0.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.im.3.0.58)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.57, <4 x float> %new.im.3.0.59, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %new.re.4.0. = fmul <4 x float> %re.0.0, <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>
  %new.re.4.0.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <4 x float> %im.0.0, <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>
  %new.im.4.0.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.im.4.0.)
  %new.re.4.0.62 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>, <4 x float> %new.re.4.0.60)
  %new.re.4.0.63 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.re.4.0.62)
  %new.im.4.0.64 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>, <4 x float> %new.im.4.0.61)
  %new.im.4.0.65 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.im.4.0.64)
  %new.re.4.0.66 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000>, <4 x float> %new.re.4.0.63)
  %new.re.4.0.67 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.re.4.0.66)
  %new.im.4.0.68 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000>, <4 x float> %new.im.4.0.65)
  %new.im.4.0.69 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.im.4.0.68)
  %new.re.4.0.70 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>, <4 x float> %new.re.4.0.67)
  %new.re.4.0.71 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.re.4.0.70)
  %new.im.4.0.72 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>, <4 x float> %new.im.4.0.69)
  %new.im.4.0.73 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.im.4.0.72)
  %amp.merged.hi.4 = shufflevector <4 x float> %new.re.4.0.71, <4 x float> %new.im.4.0.73, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 32
  %new.re.5.0. = fmul <4 x float> %re.1.0, <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>
  %new.re.5.0.74 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.re.5.0.)
  %new.im.5.0. = fmul <4 x float> %im.1.0, <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>
  %new.im.5.0.75 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.im.5.0.)
  %new.re.5.0.76 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>, <4 x float> %new.re.5.0.74)
  %new.re.5.0.77 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.re.5.0.76)
  %new.im.5.0.78 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>, <4 x float> %new.im.5.0.75)
  %new.im.5.0.79 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.im.5.0.78)
  %new.re.5.0.80 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000>, <4 x float> %new.re.5.0.77)
  %new.re.5.0.81 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.re.5.0.80)
  %new.im.5.0.82 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000>, <4 x float> %new.im.5.0.79)
  %new.im.5.0.83 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.im.5.0.82)
  %new.re.5.0.84 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>, <4 x float> %new.re.5.0.81)
  %new.re.5.0.85 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.re.5.0.84)
  %new.im.5.0.86 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>, <4 x float> %new.im.5.0.83)
  %new.im.5.0.87 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.im.5.0.86)
  %amp.merged.hi.5 = shufflevector <4 x float> %new.re.5.0.85, <4 x float> %new.im.5.0.87, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 32
  %new.re.6.0. = fmul <4 x float> %re.0.0, <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>
  %new.re.6.0.88 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <4 x float> %im.0.0, <float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000, float 0xBF9FA8F400000000>
  %new.im.6.0.89 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.im.6.0.)
  %new.re.6.0.90 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.re.6.0.88)
  %new.re.6.0.91 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.re.6.0.90)
  %new.im.6.0.92 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000, float 0x3FE62FD4C0000000>, <4 x float> %new.im.6.0.89)
  %new.im.6.0.93 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.im.6.0.92)
  %new.re.6.0.94 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>, <4 x float> %new.re.6.0.91)
  %new.re.6.0.95 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000, float 0xBFC02BF780000000>, <4 x float> %new.re.6.0.94)
  %new.im.6.0.96 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000, float 0x3F9FA8F400000000>, <4 x float> %new.im.6.0.93)
  %new.im.6.0.97 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000, float 0x3FC02BF780000000>, <4 x float> %new.im.6.0.96)
  %new.re.6.0.98 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000>, <4 x float> %new.re.6.0.95)
  %new.re.6.0.99 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000, float 0xBFA8E3D260000000>, <4 x float> %new.re.6.0.98)
  %new.im.6.0.100 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000, float 0xBFE62FD4C0000000>, <4 x float> %new.im.6.0.97)
  %new.im.6.0.101 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000, float 0x3FA8E3D260000000>, <4 x float> %new.im.6.0.100)
  %amp.merged.hi.6 = shufflevector <4 x float> %new.re.6.0.99, <4 x float> %new.im.6.0.101, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 32
  %new.re.7.0. = fmul <4 x float> %re.1.0, <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>
  %new.re.7.0.102 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <4 x float> %im.1.0, <float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000, float 0x3F82A1AF80000000>
  %new.im.7.0.103 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.im.7.0.)
  %new.re.7.0.104 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.re.7.0.102)
  %new.re.7.0.105 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.re.7.0.104)
  %new.im.7.0.106 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000, float 0x3FE59A9480000000>, <4 x float> %new.im.7.0.103)
  %new.im.7.0.107 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.im.7.0.106)
  %new.re.7.0.108 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>, <4 x float> %new.re.7.0.105)
  %new.re.7.0.109 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000, float 0xBFC09BB0C0000000>, <4 x float> %new.re.7.0.108)
  %new.im.7.0.110 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000, float 0xBF82A1AF80000000>, <4 x float> %new.im.7.0.107)
  %new.im.7.0.111 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000, float 0x3FC09BB0C0000000>, <4 x float> %new.im.7.0.110)
  %new.re.7.0.112 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000>, <4 x float> %new.re.7.0.109)
  %new.re.7.0.113 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000, float 0x3FC525B380000000>, <4 x float> %new.re.7.0.112)
  %new.im.7.0.114 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000, float 0xBFE59A9480000000>, <4 x float> %new.im.7.0.111)
  %new.im.7.0.115 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000, float 0xBFC525B380000000>, <4 x float> %new.im.7.0.114)
  %amp.merged.hi.7 = shufflevector <4 x float> %new.re.7.0.113, <4 x float> %new.im.7.0.115, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 32
  %taskid.next = add nsw i64 %taskid117, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
