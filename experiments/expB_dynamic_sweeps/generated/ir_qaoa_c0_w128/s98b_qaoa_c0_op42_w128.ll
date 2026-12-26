; ModuleID = 's98b_qaoa_c0_op42_w128Module'
source_filename = "s98b_qaoa_c0_op42_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_qaoa_c0_op42_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond95 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond95, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid96 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid96, 255
  %tmp.taskid2 = shl i64 %taskid96, 1
  %tmp.taskid3 = and i64 %tmp.taskid2, 3584
  %tmp.idx.begin4 = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %tmp.taskid5 = shl i64 %taskid96, 3
  %tmp.taskid6 = and i64 %tmp.taskid5, -16384
  %idx.begin = or disjoint i64 %tmp.idx.begin4, %tmp.taskid6
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 8192
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 131072
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 139264
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 262144
  %sv.full.hi.4 = load <8 x float>, ptr %ptr.sv.hi.4, align 32
  %re.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 270336
  %sv.full.hi.5 = load <8 x float>, ptr %ptr.sv.hi.5, align 32
  %re.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 393216
  %sv.full.hi.6 = load <8 x float>, ptr %ptr.sv.hi.6, align 32
  %re.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 401408
  %sv.full.hi.7 = load <8 x float>, ptr %ptr.sv.hi.7, align 32
  %re.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = fmul <4 x float> %re.0.0, <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>
  %new.re.0.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000>, <4 x float> %new.re.0.0.)
  %new.im.0.0. = fmul <4 x float> %im.0.0, <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>
  %new.im.0.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000>, <4 x float> %new.im.0.0.)
  %new.re.0.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.re.0.0.7)
  %new.re.0.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000>, <4 x float> %new.re.0.0.9)
  %new.im.0.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.im.0.0.8)
  %new.im.0.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000>, <4 x float> %new.im.0.0.11)
  %new.re.0.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000>, <4 x float> %new.re.0.0.10)
  %new.im.0.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000>, <4 x float> %new.im.0.0.12)
  %new.re.0.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>, <4 x float> %new.re.0.0.13)
  %new.im.0.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>, <4 x float> %new.im.0.0.14)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0.15, <4 x float> %new.im.0.0.16, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = fmul <4 x float> %re.0.0, <float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000>
  %new.re.1.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000>, <4 x float> %new.re.1.0.)
  %new.im.1.0. = fmul <4 x float> %im.0.0, <float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000>
  %new.im.1.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000>, <4 x float> %new.im.1.0.)
  %new.re.1.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>, <4 x float> %new.re.1.0.17)
  %new.re.1.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000>, <4 x float> %new.re.1.0.19)
  %new.im.1.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>, <4 x float> %new.im.1.0.18)
  %new.im.1.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000>, <4 x float> %new.im.1.0.21)
  %new.re.1.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>, <4 x float> %new.re.1.0.20)
  %new.im.1.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>, <4 x float> %new.im.1.0.22)
  %new.re.1.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000>, <4 x float> %new.re.1.0.23)
  %new.im.1.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000>, <4 x float> %new.im.1.0.24)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0.25, <4 x float> %new.im.1.0.26, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000>, <4 x float> %new.re.1.0.)
  %new.im.2.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000>, <4 x float> %new.im.1.0.)
  %new.re.2.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>, <4 x float> %new.re.2.0.27)
  %new.re.2.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000>, <4 x float> %new.re.2.0.29)
  %new.im.2.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>, <4 x float> %new.im.2.0.28)
  %new.im.2.0.32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000>, <4 x float> %new.im.2.0.31)
  %new.re.2.0.33 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>, <4 x float> %new.re.2.0.30)
  %new.re.2.0.34 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000>, <4 x float> %new.re.2.0.33)
  %new.im.2.0.35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>, <4 x float> %new.im.2.0.32)
  %new.im.2.0.36 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000>, <4 x float> %new.im.2.0.35)
  %new.re.2.0.37 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000>, <4 x float> %new.re.2.0.34)
  %new.im.2.0.38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000>, <4 x float> %new.im.2.0.36)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.37, <4 x float> %new.im.2.0.38, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.0.0, <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>
  %new.re.3.0.39 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.0.0, <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>
  %new.im.3.0.40 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.41 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.re.3.0.39)
  %new.re.3.0.42 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000>, <4 x float> %new.re.3.0.41)
  %new.im.3.0.43 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.im.3.0.40)
  %new.im.3.0.44 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000>, <4 x float> %new.im.3.0.43)
  %new.re.3.0.45 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000>, <4 x float> %new.re.3.0.42)
  %new.im.3.0.46 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000>, <4 x float> %new.im.3.0.44)
  %new.re.3.0.47 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>, <4 x float> %new.re.3.0.45)
  %new.re.3.0.48 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000>, <4 x float> %new.re.3.0.47)
  %new.im.3.0.49 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>, <4 x float> %new.im.3.0.46)
  %new.im.3.0.50 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000>, <4 x float> %new.im.3.0.49)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.48, <4 x float> %new.im.3.0.50, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %new.re.4.0. = fmul <4 x float> %re.4.0, <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>
  %new.re.4.0.51 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000>, <4 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <4 x float> %im.4.0, <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>
  %new.im.4.0.52 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000>, <4 x float> %new.im.4.0.)
  %new.re.4.0.53 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000>, <4 x float> %new.re.4.0.51)
  %new.im.4.0.54 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000>, <4 x float> %new.im.4.0.52)
  %new.re.4.0.55 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.re.4.0.53)
  %new.re.4.0.56 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000>, <4 x float> %new.re.4.0.55)
  %new.im.4.0.57 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.im.4.0.54)
  %new.im.4.0.58 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000>, <4 x float> %new.im.4.0.57)
  %new.re.4.0.59 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>, <4 x float> %new.re.4.0.56)
  %new.re.4.0.60 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000>, <4 x float> %new.re.4.0.59)
  %new.im.4.0.61 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>, <4 x float> %new.im.4.0.58)
  %new.im.4.0.62 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000>, <4 x float> %new.im.4.0.61)
  %amp.merged.hi.4 = shufflevector <4 x float> %new.re.4.0.60, <4 x float> %new.im.4.0.62, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 32
  %new.re.5.0. = fmul <4 x float> %im.4.0, <float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000, float 0x3FD4DBD260000000>
  %new.im.5.0. = fmul <4 x float> %re.4.0, <float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000, float 0xBFD4DBD260000000>
  %new.re.5.0.63 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>, <4 x float> %new.re.5.0.)
  %new.re.5.0.64 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000, float 0x3E4E013340000000>, <4 x float> %new.re.5.0.63)
  %new.im.5.0.65 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000, float 0x3FEC224000000000>, <4 x float> %new.im.5.0.)
  %new.im.5.0.66 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000, float 0xBE4E013340000000>, <4 x float> %new.im.5.0.65)
  %new.re.5.0.67 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>, <4 x float> %new.re.5.0.64)
  %new.re.5.0.68 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000, float 0xBFA9C99080000000>, <4 x float> %new.re.5.0.67)
  %new.im.5.0.69 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000, float 0xBFBC1D3060000000>, <4 x float> %new.im.5.0.66)
  %new.im.5.0.70 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000, float 0x3FA9C99080000000>, <4 x float> %new.im.5.0.69)
  %new.re.5.0.71 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000>, <4 x float> %new.re.5.0.68)
  %new.re.5.0.72 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000, float 0x3FD2F5B740000000>, <4 x float> %new.re.5.0.71)
  %new.im.5.0.73 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000>, <4 x float> %new.im.5.0.70)
  %new.im.5.0.74 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000, float 0xBFD2F5B740000000>, <4 x float> %new.im.5.0.73)
  %amp.merged.hi.5 = shufflevector <4 x float> %new.re.5.0.72, <4 x float> %new.im.5.0.74, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 32
  %new.re.6.0. = fmul <4 x float> %im.4.0, <float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000>
  %new.im.6.0. = fmul <4 x float> %re.4.0, <float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000>
  %new.re.6.0.75 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>, <4 x float> %new.re.6.0.)
  %new.im.6.0.76 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>, <4 x float> %new.im.6.0.)
  %new.re.6.0.77 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>, <4 x float> %new.re.6.0.75)
  %new.re.6.0.78 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000>, <4 x float> %new.re.6.0.77)
  %new.im.6.0.79 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>, <4 x float> %new.im.6.0.76)
  %new.im.6.0.80 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000>, <4 x float> %new.im.6.0.79)
  %new.re.6.0.81 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000>, <4 x float> %new.re.6.0.78)
  %new.re.6.0.82 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000>, <4 x float> %new.re.6.0.81)
  %new.im.6.0.83 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000, float 0x3FC1640840000000>, <4 x float> %new.im.6.0.80)
  %new.im.6.0.84 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000>, <4 x float> %new.im.6.0.83)
  %amp.merged.hi.6 = shufflevector <4 x float> %new.re.6.0.82, <4 x float> %new.im.6.0.84, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 32
  %new.re.7.0. = fmul <4 x float> %re.4.0, <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>
  %new.im.7.0. = fmul <4 x float> %im.4.0, <float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000, float 0xBFBEEDFF60000000>
  %new.re.7.0.85 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000, float 0x3FD4DBD280000000>, <4 x float> %new.re.7.0.)
  %new.im.7.0.86 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000, float 0xBFD4DBD280000000>, <4 x float> %new.im.7.0.)
  %new.re.7.0.87 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.re.7.0.85)
  %new.re.7.0.88 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000, float 0x3FD2F5B720000000>, <4 x float> %new.re.7.0.87)
  %new.im.7.0.89 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000, float 0xBFC1640840000000>, <4 x float> %new.im.7.0.86)
  %new.im.7.0.90 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000, float 0xBFD2F5B720000000>, <4 x float> %new.im.7.0.89)
  %new.re.7.0.91 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>, <4 x float> %new.re.7.0.88)
  %new.re.7.0.92 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000, float 0xBFD774D100000000>, <4 x float> %new.re.7.0.91)
  %new.im.7.0.93 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000, float 0x3FE9929960000000>, <4 x float> %new.im.7.0.90)
  %new.im.7.0.94 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000, float 0x3FD774D100000000>, <4 x float> %new.im.7.0.93)
  %amp.merged.hi.7 = shufflevector <4 x float> %new.re.7.0.92, <4 x float> %new.im.7.0.94, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 32
  %taskid.next = add nsw i64 %taskid96, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
