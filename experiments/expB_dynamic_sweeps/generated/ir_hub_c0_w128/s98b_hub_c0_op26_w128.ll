; ModuleID = 's98b_hub_c0_op26_w128Module'
source_filename = "s98b_hub_c0_op26_w128Module"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define void @s98b_hub_c0_op26_w128(ptr nocapture readonly %func.arg) local_unnamed_addr #0 {
entry:
  %p.sv.arg = load ptr, ptr %func.arg, align 8
  %p.p.ctr.begin = getelementptr i8, ptr %func.arg, i64 8
  %p.ctr.begin = load ptr, ptr %p.p.ctr.begin, align 8
  %ctr.begin = load i64, ptr %p.ctr.begin, align 4
  %p.p.ctr.end = getelementptr i8, ptr %func.arg, i64 16
  %p.ctr.end = load ptr, ptr %p.p.ctr.end, align 8
  %ctr.end = load i64, ptr %p.ctr.end, align 4
  %cond32 = icmp slt i64 %ctr.begin, %ctr.end
  br i1 %cond32, label %loop.body, label %ret

loop.body:                                        ; preds = %entry, %loop.body
  %taskid33 = phi i64 [ %taskid.next, %loop.body ], [ %ctr.begin, %entry ]
  %tmp.taskid = and i64 %taskid33, 31
  %tmp.taskid2 = shl i64 %taskid33, 3
  %tmp.taskid3 = and i64 %tmp.taskid2, -256
  %idx.begin = or disjoint i64 %tmp.taskid3, %tmp.taskid
  %ptr.sv.begin = getelementptr <8 x float>, ptr %p.sv.arg, i64 %idx.begin
  %sv.full.hi.0 = load <8 x float>, ptr %ptr.sv.begin, align 32
  %re.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.0.0 = shufflevector <8 x float> %sv.full.hi.0, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.1 = getelementptr i8, ptr %ptr.sv.begin, i64 1024
  %sv.full.hi.1 = load <8 x float>, ptr %ptr.sv.hi.1, align 32
  %re.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.1.0 = shufflevector <8 x float> %sv.full.hi.1, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.2 = getelementptr i8, ptr %ptr.sv.begin, i64 2048
  %sv.full.hi.2 = load <8 x float>, ptr %ptr.sv.hi.2, align 32
  %re.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.2.0 = shufflevector <8 x float> %sv.full.hi.2, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.3 = getelementptr i8, ptr %ptr.sv.begin, i64 3072
  %sv.full.hi.3 = load <8 x float>, ptr %ptr.sv.hi.3, align 32
  %re.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.3.0 = shufflevector <8 x float> %sv.full.hi.3, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.4 = getelementptr i8, ptr %ptr.sv.begin, i64 4096
  %sv.full.hi.4 = load <8 x float>, ptr %ptr.sv.hi.4, align 32
  %re.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.4.0 = shufflevector <8 x float> %sv.full.hi.4, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.5 = getelementptr i8, ptr %ptr.sv.begin, i64 5120
  %sv.full.hi.5 = load <8 x float>, ptr %ptr.sv.hi.5, align 32
  %re.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.5.0 = shufflevector <8 x float> %sv.full.hi.5, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.6 = getelementptr i8, ptr %ptr.sv.begin, i64 6144
  %sv.full.hi.6 = load <8 x float>, ptr %ptr.sv.hi.6, align 32
  %re.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.6.0 = shufflevector <8 x float> %sv.full.hi.6, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %ptr.sv.hi.7 = getelementptr i8, ptr %ptr.sv.begin, i64 7168
  %sv.full.hi.7 = load <8 x float>, ptr %ptr.sv.hi.7, align 32
  %re.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %im.7.0 = shufflevector <8 x float> %sv.full.hi.7, <8 x float> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  %new.re.0.0. = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.0.0, <4 x float> <float 0xBEEAB00000000000, float 0xBEEAB00000000000, float 0xBEEAB00000000000, float 0xBEEAB00000000000>, <4 x float> %re.0.0)
  %new.im.0.0. = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.0.0, <4 x float> <float 0x3EEAB00000000000, float 0x3EEAB00000000000, float 0x3EEAB00000000000, float 0x3EEAB00000000000>, <4 x float> %im.0.0)
  %amp.merged.hi.0 = shufflevector <4 x float> %new.re.0.0., <4 x float> %new.im.0.0., <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.0, ptr %ptr.sv.begin, align 32
  %new.re.1.0. = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.1.0, <4 x float> <float 0xBEEAB00000000000, float 0xBEEAB00000000000, float 0xBEEAB00000000000, float 0xBEEAB00000000000>, <4 x float> %re.1.0)
  %new.im.1.0. = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.1.0, <4 x float> <float 0x3EEAB00000000000, float 0x3EEAB00000000000, float 0x3EEAB00000000000, float 0x3EEAB00000000000>, <4 x float> %im.1.0)
  %amp.merged.hi.1 = shufflevector <4 x float> %new.re.1.0., <4 x float> %new.im.1.0., <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.1, ptr %ptr.sv.hi.1, align 32
  %new.re.2.0. = fmul <4 x float> %re.2.0, <float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000>
  %new.re.2.0.4 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FDB1B9600000000, float 0x3FDB1B9600000000, float 0x3FDB1B9600000000, float 0x3FDB1B9600000000>, <4 x float> %new.re.2.0.)
  %new.im.2.0. = fmul <4 x float> %im.2.0, <float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000>
  %new.im.2.0.5 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFDB1B9600000000, float 0xBFDB1B9600000000, float 0xBFDB1B9600000000, float 0xBFDB1B9600000000>, <4 x float> %new.im.2.0.)
  %new.re.2.0.6 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFC3429280000000, float 0xBFC3429280000000, float 0xBFC3429280000000, float 0xBFC3429280000000>, <4 x float> %new.re.2.0.4)
  %new.re.2.0.7 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FEBF0CE20000000, float 0x3FEBF0CE20000000, float 0x3FEBF0CE20000000, float 0x3FEBF0CE20000000>, <4 x float> %new.re.2.0.6)
  %new.im.2.0.8 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBFC3429280000000, float 0xBFC3429280000000, float 0xBFC3429280000000, float 0xBFC3429280000000>, <4 x float> %new.im.2.0.5)
  %new.im.2.0.9 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0xBFEBF0CE20000000, float 0xBFEBF0CE20000000, float 0xBFEBF0CE20000000, float 0xBFEBF0CE20000000>, <4 x float> %new.im.2.0.8)
  %amp.merged.hi.2 = shufflevector <4 x float> %new.re.2.0.7, <4 x float> %new.im.2.0.9, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.2, ptr %ptr.sv.hi.2, align 32
  %new.re.3.0. = fmul <4 x float> %re.3.0, <float 0x3FD55D16A0000000, float 0x3FD55D16A0000000, float 0x3FD55D16A0000000, float 0x3FD55D16A0000000>
  %new.re.3.0.10 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FC8D0C2C0000000, float 0x3FC8D0C2C0000000, float 0x3FC8D0C2C0000000, float 0x3FC8D0C2C0000000>, <4 x float> %new.re.3.0.)
  %new.im.3.0. = fmul <4 x float> %im.3.0, <float 0x3FD55D16A0000000, float 0x3FD55D16A0000000, float 0x3FD55D16A0000000, float 0x3FD55D16A0000000>
  %new.im.3.0.11 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFC8D0C2C0000000, float 0xBFC8D0C2C0000000, float 0xBFC8D0C2C0000000, float 0xBFC8D0C2C0000000>, <4 x float> %new.im.3.0.)
  %new.re.3.0.12 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFE9819120000000, float 0xBFE9819120000000, float 0xBFE9819120000000, float 0xBFE9819120000000>, <4 x float> %new.re.3.0.10)
  %new.re.3.0.13 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FDDB8D280000000, float 0x3FDDB8D280000000, float 0x3FDDB8D280000000, float 0x3FDDB8D280000000>, <4 x float> %new.re.3.0.12)
  %new.im.3.0.14 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0xBFE9819120000000, float 0xBFE9819120000000, float 0xBFE9819120000000, float 0xBFE9819120000000>, <4 x float> %new.im.3.0.11)
  %new.im.3.0.15 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFDDB8D280000000, float 0xBFDDB8D280000000, float 0xBFDDB8D280000000, float 0xBFDDB8D280000000>, <4 x float> %new.im.3.0.14)
  %amp.merged.hi.3 = shufflevector <4 x float> %new.re.3.0.13, <4 x float> %new.im.3.0.15, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.3, ptr %ptr.sv.hi.3, align 32
  %new.re.4.0. = fmul <4 x float> %re.2.0, <float 0x3FC3429280000000, float 0x3FC3429280000000, float 0x3FC3429280000000, float 0x3FC3429280000000>
  %new.re.4.0.16 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.2.0, <4 x float> <float 0x3FEBF0CE20000000, float 0x3FEBF0CE20000000, float 0x3FEBF0CE20000000, float 0x3FEBF0CE20000000>, <4 x float> %new.re.4.0.)
  %new.im.4.0. = fmul <4 x float> %im.2.0, <float 0x3FC3429280000000, float 0x3FC3429280000000, float 0x3FC3429280000000, float 0x3FC3429280000000>
  %new.im.4.0.17 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.2.0, <4 x float> <float 0xBFEBF0CE20000000, float 0xBFEBF0CE20000000, float 0xBFEBF0CE20000000, float 0xBFEBF0CE20000000>, <4 x float> %new.im.4.0.)
  %new.re.4.0.18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000>, <4 x float> %new.re.4.0.16)
  %new.re.4.0.19 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0xBFDB1B9600000000, float 0xBFDB1B9600000000, float 0xBFDB1B9600000000, float 0xBFDB1B9600000000>, <4 x float> %new.re.4.0.18)
  %new.im.4.0.20 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.4.0, <4 x float> <float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000, float 0x3FC8246F60000000>, <4 x float> %new.im.4.0.17)
  %new.im.4.0.21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.4.0, <4 x float> <float 0x3FDB1B9600000000, float 0x3FDB1B9600000000, float 0x3FDB1B9600000000, float 0x3FDB1B9600000000>, <4 x float> %new.im.4.0.20)
  %amp.merged.hi.4 = shufflevector <4 x float> %new.re.4.0.19, <4 x float> %new.im.4.0.21, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.4, ptr %ptr.sv.hi.4, align 32
  %new.re.5.0. = fmul <4 x float> %re.3.0, <float 0xBFB3DAB580000000, float 0xBFB3DAB580000000, float 0xBFB3DAB580000000, float 0xBFB3DAB580000000>
  %new.re.5.0.22 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.3.0, <4 x float> <float 0x3FED6A47E0000000, float 0x3FED6A47E0000000, float 0x3FED6A47E0000000, float 0x3FED6A47E0000000>, <4 x float> %new.re.5.0.)
  %new.im.5.0. = fmul <4 x float> %im.3.0, <float 0xBFB3DAB580000000, float 0xBFB3DAB580000000, float 0xBFB3DAB580000000, float 0xBFB3DAB580000000>
  %new.im.5.0.23 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.3.0, <4 x float> <float 0xBFED6A47E0000000, float 0xBFED6A47E0000000, float 0xBFED6A47E0000000, float 0xBFED6A47E0000000>, <4 x float> %new.im.5.0.)
  %new.re.5.0.24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0x3FD45F7C80000000, float 0x3FD45F7C80000000, float 0x3FD45F7C80000000, float 0x3FD45F7C80000000>, <4 x float> %new.re.5.0.22)
  %new.re.5.0.25 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FCBF32500000000, float 0x3FCBF32500000000, float 0x3FCBF32500000000, float 0x3FCBF32500000000>, <4 x float> %new.re.5.0.24)
  %new.im.5.0.26 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.5.0, <4 x float> <float 0x3FD45F7C80000000, float 0x3FD45F7C80000000, float 0x3FD45F7C80000000, float 0x3FD45F7C80000000>, <4 x float> %new.im.5.0.23)
  %new.im.5.0.27 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.5.0, <4 x float> <float 0xBFCBF32500000000, float 0xBFCBF32500000000, float 0xBFCBF32500000000, float 0xBFCBF32500000000>, <4 x float> %new.im.5.0.26)
  %amp.merged.hi.5 = shufflevector <4 x float> %new.re.5.0.25, <4 x float> %new.im.5.0.27, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.5, ptr %ptr.sv.hi.5, align 32
  %new.re.6.0. = fmul <4 x float> %re.6.0, <float 0xBFA1209A00000000, float 0xBFA1209A00000000, float 0xBFA1209A00000000, float 0xBFA1209A00000000>
  %new.re.6.0.28 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.6.0, <4 x float> <float 0x3FEFFB6A40000000, float 0x3FEFFB6A40000000, float 0x3FEFFB6A40000000, float 0x3FEFFB6A40000000>, <4 x float> %new.re.6.0.)
  %new.im.6.0. = fmul <4 x float> %im.6.0, <float 0xBFA1209A00000000, float 0xBFA1209A00000000, float 0xBFA1209A00000000, float 0xBFA1209A00000000>
  %new.im.6.0.29 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.6.0, <4 x float> <float 0xBFEFFB6A40000000, float 0xBFEFFB6A40000000, float 0xBFEFFB6A40000000, float 0xBFEFFB6A40000000>, <4 x float> %new.im.6.0.)
  %amp.merged.hi.6 = shufflevector <4 x float> %new.re.6.0.28, <4 x float> %new.im.6.0.29, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.6, ptr %ptr.sv.hi.6, align 32
  %new.re.7.0. = fmul <4 x float> %re.7.0, <float 0xBFED594880000000, float 0xBFED594880000000, float 0xBFED594880000000, float 0xBFED594880000000>
  %new.re.7.0.30 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %im.7.0, <4 x float> <float 0x3FD981C280000000, float 0x3FD981C280000000, float 0x3FD981C280000000, float 0x3FD981C280000000>, <4 x float> %new.re.7.0.)
  %new.im.7.0. = fmul <4 x float> %im.7.0, <float 0xBFED594880000000, float 0xBFED594880000000, float 0xBFED594880000000, float 0xBFED594880000000>
  %new.im.7.0.31 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %re.7.0, <4 x float> <float 0xBFD981C280000000, float 0xBFD981C280000000, float 0xBFD981C280000000, float 0xBFD981C280000000>, <4 x float> %new.im.7.0.)
  %amp.merged.hi.7 = shufflevector <4 x float> %new.re.7.0.30, <4 x float> %new.im.7.0.31, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x float> %amp.merged.hi.7, ptr %ptr.sv.hi.7, align 32
  %taskid.next = add nsw i64 %taskid33, 1
  %cond = icmp slt i64 %taskid.next, %ctr.end
  br i1 %cond, label %loop.body, label %ret

ret:                                              ; preds = %loop.body, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
