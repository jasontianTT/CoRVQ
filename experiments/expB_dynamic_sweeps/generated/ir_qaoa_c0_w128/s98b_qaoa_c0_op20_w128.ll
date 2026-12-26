; ModuleID = 's98b_qaoa_c0_op20_w128Module'
source_filename = "s98b_qaoa_c0_op20_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op20_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond98 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond98, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid99 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid99, 511
  %tmp.taskid2 = shl i64 %taskid99, 2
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
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>
  %new.re.0.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>
  %new.im.0.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.0.0.4)
  %new.im.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.0.0.5)
  %new.re.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.0.0.6)
  %new.im.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>, <4 x float> %new.re.0.0.8)
  %new.re.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000>, <4 x float> %new.re.0.0.10)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>, <4 x float> %new.im.0.0.9)
  %new.im.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000>, <4 x float> %new.im.0.0.12)
  %new.re.0.1. = fmul <4 x float> %re.0.0, <float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000>
  %new.re.0.1.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000>, <4 x float> %new.re.0.1.)
  %new.im.0.1. = fmul <4 x float> %im.0.0, <float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000>
  %new.im.0.1.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000>, <4 x float> %new.im.0.1.)
  %new.re.0.1.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.re.0.1.14)
  %new.re.0.1.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000>, <4 x float> %new.re.0.1.16)
  %new.im.0.1.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.im.0.1.15)
  %new.im.0.1.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000>, <4 x float> %new.im.0.1.18)
  %new.re.0.1.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.re.0.1.17)
  %new.im.0.1.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.im.0.1.19)
  %new.re.0.1.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000>, <4 x float> %new.re.0.1.20)
  %new.re.0.1.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000>, <4 x float> %new.re.0.1.22)
  %new.im.0.1.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000>, <4 x float> %new.im.0.1.21)
  %new.im.0.1.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000>, <4 x float> %new.im.0.1.24)
  %re.merged.0.0 = shufflevector <4 x float> %new.re.0.0.11, <4 x float> %new.re.0.1.23, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.0 = shufflevector <4 x float> %new.im.0.0.13, <4 x float> %new.im.0.1.25, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.0 = shufflevector <8 x float> %re.merged.0.0, <8 x float> %im.merged.0.0, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 64
  %new.re.1.0. = fmul <4 x float> %re.1.0, <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>
  %new.re.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.1.0, <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>
  %new.im.1.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.1.0.26)
  %new.im.1.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.1.0.27)
  %new.re.1.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.1.0.28)
  %new.im.1.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.1.0.29)
  %new.re.1.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>, <4 x float> %new.re.1.0.30)
  %new.re.1.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000>, <4 x float> %new.re.1.0.32)
  %new.im.1.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>, <4 x float> %new.im.1.0.31)
  %new.im.1.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000>, <4 x float> %new.im.1.0.34)
  %new.re.1.1. = fmul <4 x float> %re.1.0, <float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000>
  %new.re.1.1.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000>, <4 x float> %new.re.1.1.)
  %new.im.1.1. = fmul <4 x float> %im.1.0, <float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000>
  %new.im.1.1.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000>, <4 x float> %new.im.1.1.)
  %new.re.1.1.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.re.1.1.36)
  %new.re.1.1.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000>, <4 x float> %new.re.1.1.38)
  %new.im.1.1.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.im.1.1.37)
  %new.im.1.1.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000>, <4 x float> %new.im.1.1.40)
  %new.re.1.1.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.re.1.1.39)
  %new.im.1.1.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.im.1.1.41)
  %new.re.1.1.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000>, <4 x float> %new.re.1.1.42)
  %new.re.1.1.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000>, <4 x float> %new.re.1.1.44)
  %new.im.1.1.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000>, <4 x float> %new.im.1.1.43)
  %new.im.1.1.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000>, <4 x float> %new.im.1.1.46)
  %re.merged.0.048 = shufflevector <4 x float> %new.re.1.0.33, <4 x float> %new.re.1.1.45, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.049 = shufflevector <4 x float> %new.im.1.0.35, <4 x float> %new.im.1.1.47, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.1 = shufflevector <8 x float> %re.merged.0.048, <8 x float> %im.merged.0.049, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 64
  %new.re.2.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000>, <4 x float> %new.re.0.1.)
  %new.im.2.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000>, <4 x float> %new.im.0.1.)
  %new.re.2.0.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.re.2.0.50)
  %new.im.2.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.im.2.0.51)
  %new.re.2.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.re.2.0.52)
  %new.re.2.0.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000>, <4 x float> %new.re.2.0.54)
  %new.im.2.0.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.im.2.0.53)
  %new.im.2.0.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000>, <4 x float> %new.im.2.0.56)
  %new.re.2.0.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000>, <4 x float> %new.re.2.0.55)
  %new.re.2.0.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000>, <4 x float> %new.re.2.0.58)
  %new.im.2.0.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000, float 0xBFB3BD6480000000>, <4 x float> %new.im.2.0.57)
  %new.im.2.0.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000>, <4 x float> %new.im.2.0.60)
  %new.re.2.1. = fmul <4 x float> %re.0.0, <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>
  %new.re.2.1.62 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000>, <4 x float> %new.re.2.1.)
  %new.im.2.1. = fmul <4 x float> %im.0.0, <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>
  %new.im.2.1.63 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000>, <4 x float> %new.im.2.1.)
  %new.re.2.1.64 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.1, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.2.1.62)
  %new.im.2.1.65 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.1, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.2.1.63)
  %new.re.2.1.66 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.2.1.64)
  %new.im.2.1.67 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.2.1.65)
  %new.re.2.1.68 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>, <4 x float> %new.re.2.1.66)
  %new.re.2.1.69 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000>, <4 x float> %new.re.2.1.68)
  %new.im.2.1.70 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.1, <4 x float> <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>, <4 x float> %new.im.2.1.67)
  %new.im.2.1.71 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.1, <4 x float> <float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000>, <4 x float> %new.im.2.1.70)
  %re.merged.0.072 = shufflevector <4 x float> %new.re.2.0.59, <4 x float> %new.re.2.1.69, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.073 = shufflevector <4 x float> %new.im.2.0.61, <4 x float> %new.im.2.1.71, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.2 = shufflevector <8 x float> %re.merged.0.072, <8 x float> %im.merged.0.073, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 64
  %new.re.3.0.74 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000, float 0x3FCECFDA40000000>, <4 x float> %new.re.1.1.)
  %new.im.3.0.75 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000, float 0xBFCECFDA40000000>, <4 x float> %new.im.1.1.)
  %new.re.3.0.76 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.re.3.0.74)
  %new.im.3.0.77 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000, float 0xBFB18F8980000000>, <4 x float> %new.im.3.0.75)
  %new.re.3.0.78 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.re.3.0.76)
  %new.re.3.0.79 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000, float 0x3E4EE209A0000000>, <4 x float> %new.re.3.0.78)
  %new.im.3.0.80 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000, float 0x3FEDCE0EC0000000>, <4 x float> %new.im.3.0.77)
  %new.im.3.0.81 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000, float 0xBE4EE209A0000000>, <4 x float> %new.im.3.0.80)
  %new.re.3.0.82 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000>, <4 x float> %new.re.3.0.79)
  %new.re.3.0.83 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000, float 0x3FCECFDA60000000>, <4 x float> %new.re.3.0.82)
  %new.im.3.0.84 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000, float 0x3FB3BD6480000000>, <4 x float> %new.im.3.0.81)
  %new.im.3.0.85 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000, float 0xBFCECFDA60000000>, <4 x float> %new.im.3.0.84)
  %new.re.3.1. = fmul <4 x float> %re.1.0, <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>
  %new.re.3.1.86 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000, float 0xBF956D9C20000000>, <4 x float> %new.re.3.1.)
  %new.im.3.1. = fmul <4 x float> %im.1.0, <float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000, float 0xBFB0B94040000000>
  %new.im.3.1.87 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000, float 0x3F956D9C20000000>, <4 x float> %new.im.3.1.)
  %new.re.3.1.88 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.1, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.3.1.86)
  %new.im.3.1.89 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.1, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.3.1.87)
  %new.re.3.1.90 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000, float 0x3FD02D5420000000>, <4 x float> %new.re.3.1.88)
  %new.im.3.1.91 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000, float 0xBFD02D5420000000>, <4 x float> %new.im.3.1.89)
  %new.re.3.1.92 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>, <4 x float> %new.re.3.1.90)
  %new.re.3.1.93 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000, float 0xBFD22F3AE0000000>, <4 x float> %new.re.3.1.92)
  %new.im.3.1.94 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.1, <4 x float> <float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000, float 0x3FEC625C20000000>, <4 x float> %new.im.3.1.91)
  %new.im.3.1.95 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.1, <4 x float> <float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000, float 0x3FD22F3AE0000000>, <4 x float> %new.im.3.1.94)
  %re.merged.0.096 = shufflevector <4 x float> %new.re.3.0.83, <4 x float> %new.re.3.1.93, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %im.merged.0.097 = shufflevector <4 x float> %new.im.3.0.85, <4 x float> %new.im.3.1.95, <8 x i32> <i32 0, i32 1, i32 4, i32 5, i32 2, i32 3, i32 6, i32 7>
  %amp.merged.hi.3 = shufflevector <8 x float> %re.merged.0.096, <8 x float> %im.merged.0.097, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 10, i32 11, i32 4, i32 5, i32 6, i32 7, i32 12, i32 13, i32 14, i32 15>
  store <16 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 64
  %taskid.next = add nsw i64 %taskid99, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
