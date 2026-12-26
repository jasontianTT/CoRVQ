; ModuleID = 's98b_qaoa_c0_op49_w256Module'
source_filename = "s98b_qaoa_c0_op49_w256Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op49_w256(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond39 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond39, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid40 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid40, 7
  %tmp.taskid2 = shl i64 %taskid40, 2
  %tmp.taskid3 = and i64 %tmp.taskid2, 32
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid40, 3
  %tmp.taskid6 = and i64 %tmp.taskid5, -128
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <16 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <16 x float>, ptr %ptr.sv.begin, align 64
  %re.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.0.0 = shufflevector <16 x float> %sv.full.hi.0, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 512
  %sv.full.hi.1 = load <16 x float>, ptr %ptr.sv.hi.1, align 64
  %re.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.1.0 = shufflevector <16 x float> %sv.full.hi.1, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.2 = load <16 x float>, ptr %ptr.sv.hi.2, align 64
  %re.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.2.0 = shufflevector <16 x float> %sv.full.hi.2, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 1536
  %sv.full.hi.3 = load <16 x float>, ptr %ptr.sv.hi.3, align 64
  %re.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.3.0 = shufflevector <16 x float> %sv.full.hi.3, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 4096
  %sv.full.hi.4 = load <16 x float>, ptr %ptr.sv.hi.4, align 64
  %re.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.4.0 = shufflevector <16 x float> %sv.full.hi.4, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 4608
  %sv.full.hi.5 = load <16 x float>, ptr %ptr.sv.hi.5, align 64
  %re.5.0 = shufflevector <16 x float> %sv.full.hi.5, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.5.0 = shufflevector <16 x float> %sv.full.hi.5, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 5120
  %sv.full.hi.6 = load <16 x float>, ptr %ptr.sv.hi.6, align 64
  %re.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.6.0 = shufflevector <16 x float> %sv.full.hi.6, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 5632
  %sv.full.hi.7 = load <16 x float>, ptr %ptr.sv.hi.7, align 64
  %re.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %im.7.0 = shufflevector <16 x float> %sv.full.hi.7, <16 x float> poison, <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %new.re.0.0. = fmul <8 x float> %re.0.0, <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>
  %new.re.0.0.7 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000>, <8 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <8 x float> %im.0.0, <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>
  %new.im.0.0.8 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000>, <8 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000>, <8 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000>, <8 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000>, <8 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000>, <8 x float> %new.im.0.0.11)
  %amp.merged.hi.0 = shufflevector <8 x float> %new.re.0.0.10, <8 x float> %new.im.0.0.12, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <8 x float> %re.0.0, <float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000>
  %new.re.1.0.13 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.0.0, <8 x float> <float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000>, <8 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <8 x float> %im.0.0, <float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000>
  %new.im.1.0.14 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.0.0, <8 x float> <float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000>, <8 x float> %new.im.1.0.)
  %new.re.1.0.15 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>, <8 x float> %new.re.1.0.13)
  %new.re.1.0.16 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000>, <8 x float> %new.re.1.0.15)
  %new.im.1.0.17 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.1.0, <8 x float> <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>, <8 x float> %new.im.1.0.14)
  %new.im.1.0.18 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.1.0, <8 x float> <float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000>, <8 x float> %new.im.1.0.17)
  %amp.merged.hi.1 = shufflevector <8 x float> %new.re.1.0.16, <8 x float> %new.im.1.0.18, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0. = fmul <8 x float> %re.2.0, <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>
  %new.im.2.0. = fmul <8 x float> %im.2.0, <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>
  %new.re.2.0.19 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000>, <8 x float> %new.re.2.0.)
  %new.im.2.0.20 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000>, <8 x float> %new.im.2.0.)
  %amp.merged.hi.2 = shufflevector <8 x float> %new.re.2.0.19, <8 x float> %new.im.2.0.20, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0. = fmul <8 x float> %im.2.0, <float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000>
  %new.im.3.0. = fmul <8 x float> %re.2.0, <float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000>
  %new.re.3.0.21 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.3.0, <8 x float> <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>, <8 x float> %new.re.3.0.)
  %new.im.3.0.22 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.3.0, <8 x float> <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>, <8 x float> %new.im.3.0.)
  %amp.merged.hi.3 = shufflevector <8 x float> %new.re.3.0.21, <8 x float> %new.im.3.0.22, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %new.re.4.0. = fmul <8 x float> %re.4.0, <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>
  %new.im.4.0. = fmul <8 x float> %im.4.0, <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>
  %new.re.4.0.23 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.5.0, <8 x float> <float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000>, <8 x float> %new.re.4.0.)
  %new.im.4.0.24 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.5.0, <8 x float> <float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000>, <8 x float> %new.im.4.0.)
  %amp.merged.hi.4 = shufflevector <8 x float> %new.re.4.0.23, <8 x float> %new.im.4.0.24, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 64
  %new.re.5.0. = fmul <8 x float> %im.4.0, <float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000, float 0x3FDB8C9F00000000>
  %new.im.5.0. = fmul <8 x float> %re.4.0, <float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000, float 0xBFDB8C9F00000000>
  %new.re.5.0.25 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.5.0, <8 x float> <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>, <8 x float> %new.re.5.0.)
  %new.im.5.0.26 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.5.0, <8 x float> <float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000, float 0x3FECE22FA0000000>, <8 x float> %new.im.5.0.)
  %amp.merged.hi.5 = shufflevector <8 x float> %new.re.5.0.25, <8 x float> %new.im.5.0.26, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 64
  %new.re.6.0. = fmul <8 x float> %re.6.0, <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>
  %new.re.6.0.27 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.6.0, <8 x float> <float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000>, <8 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <8 x float> %im.6.0, <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>
  %new.im.6.0.28 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.6.0, <8 x float> <float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000>, <8 x float> %new.im.6.0.)
  %new.re.6.0.29 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000>, <8 x float> %new.re.6.0.27)
  %new.re.6.0.30 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000>, <8 x float> %new.re.6.0.29)
  %new.im.6.0.31 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000, float 0x3FCEA79B40000000>, <8 x float> %new.im.6.0.28)
  %new.im.6.0.32 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000>, <8 x float> %new.im.6.0.31)
  %amp.merged.hi.6 = shufflevector <8 x float> %new.re.6.0.30, <8 x float> %new.im.6.0.32, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 64
  %new.re.7.0. = fmul <8 x float> %re.6.0, <float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000>
  %new.re.7.0.33 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.6.0, <8 x float> <float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000, float 0x3FD6E44F60000000>, <8 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <8 x float> %im.6.0, <float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000, float 0xBFCEA79B40000000>
  %new.im.7.0.34 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.6.0, <8 x float> <float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000, float 0xBFD6E44F60000000>, <8 x float> %new.im.7.0.)
  %new.re.7.0.35 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>, <8 x float> %new.re.7.0.33)
  %new.re.7.0.36 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000, float 0xBFE011D640000000>, <8 x float> %new.re.7.0.35)
  %new.im.7.0.37 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %im.7.0, <8 x float> <float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000, float 0x3FE8002160000000>, <8 x float> %new.im.7.0.34)
  %new.im.7.0.38 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %re.7.0, <8 x float> <float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000, float 0x3FE011D640000000>, <8 x float> %new.im.7.0.37)
  %amp.merged.hi.7 = shufflevector <8 x float> %new.re.7.0.36, <8 x float> %new.im.7.0.38, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 64
  %taskid.next = add nsw i64 %taskid40, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
