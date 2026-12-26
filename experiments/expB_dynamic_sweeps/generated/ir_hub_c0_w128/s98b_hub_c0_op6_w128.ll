; ModuleID = 's98b_hub_c0_op6_w128Module'
source_filename = "s98b_hub_c0_op6_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_hub_c0_op6_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond52 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond52, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid53 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid53, 4095
  %tmp.taskid2 = shl i64 %taskid53, 2
  %tmp.taskid3 = and i64 %tmp.taskid2, -16384
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 131072
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 262144
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 393216
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000>
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000>, <4 x float> %new.re.0.0.)
  %new.re.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000>, <4 x float> %new.re.0.0.4)
  %new.im.0.0.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000>, <4 x float> %new.im.0.0.)
  %new.im.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000>, <4 x float> %new.im.0.0.6)
  %new.re.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000>, <4 x float> %new.re.0.0.5)
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000>, <4 x float> %new.re.0.0.8)
  %new.im.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000>, <4 x float> %new.im.0.0.7)
  %new.im.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000>, <4 x float> %new.im.0.0.10)
  %new.re.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFDC3D9400000000, float 0xBFDC3D9400000000, float 0xBFDC3D9400000000, float 0xBFDC3D9400000000>, <4 x float> %new.re.0.0.9)
  %new.re.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFEA4D85E0000000, float 0xBFEA4D85E0000000, float 0xBFEA4D85E0000000, float 0xBFEA4D85E0000000>, <4 x float> %new.re.0.0.12)
  %new.im.0.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFDC3D9400000000, float 0xBFDC3D9400000000, float 0xBFDC3D9400000000, float 0xBFDC3D9400000000>, <4 x float> %new.im.0.0.11)
  %new.im.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FEA4D85E0000000, float 0x3FEA4D85E0000000, float 0x3FEA4D85E0000000, float 0x3FEA4D85E0000000>, <4 x float> %new.im.0.0.14)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.13, <4 x float> %new.im.0.0.15, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.0.0, <float 0x3FC88E5F20000000, float 0x3FC88E5F20000000, float 0x3FC88E5F20000000, float 0x3FC88E5F20000000>
  %new.re.1.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.0.0, <float 0x3FC88E5F20000000, float 0x3FC88E5F20000000, float 0x3FC88E5F20000000, float 0x3FC88E5F20000000>
  %new.im.1.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000>, <4 x float> %new.re.1.0.16)
  %new.im.1.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000>, <4 x float> %new.im.1.0.17)
  %new.re.1.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000>, <4 x float> %new.re.1.0.18)
  %new.re.1.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FCB734E80000000, float 0x3FCB734E80000000, float 0x3FCB734E80000000, float 0x3FCB734E80000000>, <4 x float> %new.re.1.0.20)
  %new.im.1.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000>, <4 x float> %new.im.1.0.19)
  %new.im.1.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFCB734E80000000, float 0xBFCB734E80000000, float 0xBFCB734E80000000, float 0xBFCB734E80000000>, <4 x float> %new.im.1.0.22)
  %new.re.1.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000>, <4 x float> %new.re.1.0.21)
  %new.re.1.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000>, <4 x float> %new.re.1.0.24)
  %new.im.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000>, <4 x float> %new.im.1.0.23)
  %new.im.1.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000>, <4 x float> %new.im.1.0.26)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.25, <4 x float> %new.im.1.0.27, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.0.0, <float 0x3FB163CFE0000000, float 0x3FB163CFE0000000, float 0x3FB163CFE0000000, float 0x3FB163CFE0000000>
  %new.re.2.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.0.0, <float 0x3FB163CFE0000000, float 0x3FB163CFE0000000, float 0x3FB163CFE0000000, float 0x3FB163CFE0000000>
  %new.im.2.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000>, <4 x float> %new.re.2.0.28)
  %new.re.2.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFCB734E80000000, float 0xBFCB734E80000000, float 0xBFCB734E80000000, float 0xBFCB734E80000000>, <4 x float> %new.re.2.0.30)
  %new.im.2.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000, float 0xBFED0DC800000000>, <4 x float> %new.im.2.0.29)
  %new.im.2.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FCB734E80000000, float 0x3FCB734E80000000, float 0x3FCB734E80000000, float 0x3FCB734E80000000>, <4 x float> %new.im.2.0.32)
  %new.re.2.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000>, <4 x float> %new.re.2.0.31)
  %new.im.2.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000, float 0x3FAC986080000000>, <4 x float> %new.im.2.0.33)
  %new.re.2.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000>, <4 x float> %new.re.2.0.34)
  %new.re.2.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000>, <4 x float> %new.re.2.0.36)
  %new.im.2.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000>, <4 x float> %new.im.2.0.35)
  %new.im.2.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000>, <4 x float> %new.im.2.0.38)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.37, <4 x float> %new.im.2.0.39, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.0.0, <float 0x3FDC3D9400000000, float 0x3FDC3D9400000000, float 0x3FDC3D9400000000, float 0x3FDC3D9400000000>
  %new.re.3.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFEA4D85E0000000, float 0xBFEA4D85E0000000, float 0xBFEA4D85E0000000, float 0xBFEA4D85E0000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.0.0, <float 0x3FDC3D9400000000, float 0x3FDC3D9400000000, float 0x3FDC3D9400000000, float 0x3FDC3D9400000000>
  %new.im.3.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FEA4D85E0000000, float 0x3FEA4D85E0000000, float 0x3FEA4D85E0000000, float 0x3FEA4D85E0000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000>, <4 x float> %new.re.3.0.40)
  %new.re.3.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000, float 0xBFC34F6FC0000000>, <4 x float> %new.re.3.0.42)
  %new.im.3.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000, float 0xBFB163CFE0000000>, <4 x float> %new.im.3.0.41)
  %new.im.3.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000, float 0x3FC34F6FC0000000>, <4 x float> %new.im.3.0.44)
  %new.re.3.0.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000>, <4 x float> %new.re.3.0.43)
  %new.re.3.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000, float 0xBFCFF779C0000000>, <4 x float> %new.re.3.0.46)
  %new.im.3.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000, float 0xBFC88E5F20000000>, <4 x float> %new.im.3.0.45)
  %new.im.3.0.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000, float 0x3FCFF779C0000000>, <4 x float> %new.im.3.0.48)
  %new.re.3.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFAC986080000000, float 0xBFAC986080000000, float 0xBFAC986080000000, float 0xBFAC986080000000>, <4 x float> %new.re.3.0.47)
  %new.im.3.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFAC986080000000, float 0xBFAC986080000000, float 0xBFAC986080000000, float 0xBFAC986080000000>, <4 x float> %new.im.3.0.49)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.50, <4 x float> %new.im.3.0.51, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %taskid.next = add nsw i64 %taskid53, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
