# CoRVQ: Decoupling Gate Fusion from Register Pressure for Compile-Free Quantum Circuit Simulation on RISC-V Vector Processors

Official open-source reproducibility artifact (https://github.com/jasontianTT/CoRVQ) accompanying the manuscript submitted to *Future Generation Computer Systems (FGCS)*.

## Overview
**CoRVQ** (Component-local Register reuse for Vectorized Quantum simulation) bounds live complex inputs of an in-place fused quantum operator by the maximum connected-component size $k \le d$ of its support graph $G_U$. This repository archives:

- **Core RVV 1.0 execution engine & Span-Safe VLA dispatch** (`src/core/`, `src/fp64_univ3q/`, `src/fuser4q/`)
- **Precompiled canonical partition library generators** (`kernels/`: 137 exact scalar-category classes, 21 three-qubit partitions, 64 four-qubit partitions)
- **Hardware evaluation harnesses & analysis pipelines** (`experiments/`):
  - `expA_fusion_ablation/`: Unified Stage-1 five-policy four-qubit fusion ablation across 29 circuits (Tables 6–7, Fig. 8)
  - `expB_dynamic_sweeps/`: Live 100-step fixed-topology dynamic parameter sweeps with exact 32-byte structure-guarded plan reuse (`B1–B4`; Table 8, Fig. 9)
  - `expC_multicore_cosched/`: Live 8-core OrangePi RV2 fixed-budget multi-job co-scheduling (Table 14, Fig. 10b)
  - `s84_fp64_and_vlen/` & `s86_fusion_cliff/`: Dual-silicon FP32/FP64 scaling, unseen Hubbard fSim / `rxy+cp` generalization, and 128/256/512-bit single-ELF QEMU verification
- **Correctness & static audit suites** (`correctness/`): 9-case adversarial guard unit tests (including injected FNV-1a collision & NaN/Inf rejection) and 114-module CAST `B2` LLVM IR 100-step scalar-support verifier
- **Benchmarks, raw logs, & processed summaries** (`benchmarks/`, `results/`)
- **Figure scripts, publication SVGs/PNGs, Supplementary Material, & Claim Manifest** (`figures_and_tables/`, `supplementary/`, `claim_manifest.md`)

## Platforms & Toolchains
| Platform | Core & ISA | Vector Width | Memory | OS & Compiler |
|---|---|---|---|---|
| Canaan Kendryte K230 | 1× XuanTie C908 (1.6 GHz), RV64GCV | 128-bit (`L = 4` FP32 / `2` FP64) | 512 KiB L2 | RT-Smart; GCC 15 `-O3 -march=rv64gcv` |
| OrangePi RV2 | 8× Ky X1 (1–8 pinned cores), RV64GCV | 256-bit (`L = 8` FP32 / `4` FP64) | 2× 512 KiB L2 clusters, 3.9 GB 1-ch LPDDR4X | Linux 6.6; GCC 15 `-O3 -fopenmp -march=rv64gcv` |
| QEMU RVV / Host LLVM | `qemu-riscv64` user emulation / 8-core x86-64 | VLEN ∈ {128, 256, 512} | Host DRAM | Clang/LLVM 19.1.1 `-O3` (CAST `c53ac13` IR ports) |

## External Baselines & Licenses
External baselines evaluated in this study are obtained from their upstream open-source repositories (not redistributed verbatim here):
- Google `qsim`: https://github.com/quantumlib/qsim
- `qsim_rvv` (rev. `50c200b`): https://github.com/KTH-ScaLab/qsim_rvv
- Upstream `CAST` (rev. `c53ac13`): https://github.com/narix10yc/cast_simulator
- `QASMBench`: https://github.com/pnnl/QASMBench

## Quick Verification (No Hardware Required)
1. **Adversarial Guard Unit Tests** (`correctness/test_guard_adversarial_9cases.cc`): verifies exact 32-byte category comparison, IEEE-754 finiteness rejection, signed `±0.0`, and injected FNV-1a collision rejection.
2. **Re-analyze Hardware Archives**:
   ```bash
   python experiments/expA_fusion_ablation/analyze_s98a.py
   python experiments/expB_dynamic_sweeps/analyze_s98b.py
   python experiments/expC_multicore_cosched/analyze_s98c.py
   ```
3. **Trace Every Paper Claim**: see [`claim_manifest.md`](claim_manifest.md) for the complete mapping from manuscript headline metrics to raw JSONL/JSON archives and table/figure locations.
