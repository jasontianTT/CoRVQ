# CoRVQ: Decoupling Gate Fusion from Register Pressure for Compile-Free Quantum Circuit Simulation on RISC-V Vector Processors

A fused gate can act on several independent groups of amplitudes. CoRVQ writes back each group as soon as it finishes and reuses its registers for the next group. This lets a RISC-V vector processor execute a large fused gate while holding only one group’s inputs at a time.

## Recompute the paper results

```sh
git clone https://github.com/jasontianTT/CoRVQ.git
cd CoRVQ
python reproduce.py
```

Python 3.10 or later is sufficient. The analysis runs offline and needs no board or compiler. It reads the [recorded runs](results/raw/), recomputes nine summaries and compares them with the files in [results](results/). The six earlier summaries are also written to `build/replay/`. Add `--verbose` for detailed output.

| Study | Inputs | Analysis |
|---|---|---|
| K230, three boots | [Paired timings and boot ledger](results/raw/s83/) | [Component M1, Span-Safe and CAST](experiments/s83_k230/analyze_s83.py) |
| K230 and QEMU | [FP32, FP64 and three vector lengths](results/raw/s84/) | [Precision and vector counts](experiments/s84_fp64_and_vlen/analyze_s84.py) |
| RV2 | [FP32 segments](results/raw/s85/) and [FP64 blocks](results/plotting_data/rv2_fp64_1t_raw.jsonl) | [Scaling and timing controls](experiments/s85_rv2/analyze_s85.py) |
| Fusion from the raw gate stream | [K230 and RV2](results/raw/s86/) | [Figure 8a](experiments/s86_fusion_cliff/analyze_v2.py) |
| Five fusion policies | [K230](results/raw/k230_s98a_live_fuser5.jsonl) and [RV2](results/raw/rv2_s98a_live_fuser5.jsonl) | [Table 4 and Figure 8b–c](experiments/expA_fusion_ablation/analyze_s98a.py) |
| Parameter updates | [K230](results/raw/k230_s98b_live_100steps.jsonl), [RV2](results/raw/rv2_s98b_live_100steps.jsonl) and [host costs](results/S98B_host_compile.json) | [Table 5 and Figure 9](experiments/expB_dynamic_sweeps/analyze_s98b.py) |
| Concurrent jobs | [Five rounds per partition](results/raw/rv2_s98c_live_multijob.jsonl) | [Figure 10b](experiments/expC_multicore_cosched/analyze_s98c.py) |

For a first comparison, open [the K230 summary](results/S83_k230_3boot_summary.json) and look for `pub14_m1_over_spansafe`. On the 14 public circuits, the three single-thread FP32 execution ratios are 1.2536, 1.2552 and 1.2524. With adapted CAST as the baseline the execution ratio is 0.97, rising to 1.05 when layout conversion is included.

Replay preserves failed timing controls and the interrupted RV2 correctness check. [Run boundaries](BUILD.md#recorded-runs) explain which observations enter each estimate. The [results index](claim_manifest.md) gives the denominators, timing scopes and limits of the static checks. Run `python correctness/test_replay.py` to exercise the log checks on temporary copies.

## Build from the frozen inputs

```sh
python build.py
```

This regenerates the kernel sources and circuit plans using only Python. For the C++ guard test and RISC-V Linux verification binaries, use a Python 3.12 virtual environment and run

```sh
python -m pip install -r requirements-build.txt
python build.py --host --rvv
```

The [build notes](BUILD.md) cover the five targets, compiler choices, precompiled CAST dependencies and board-specific steps. Building these binaries does not collect new timings.

## Draw the figures

```sh
python -m pip install -r requirements-figures.txt
python reproduce.py --figures
```

The plotting scripts write Figures 1–10 as PNG and SVG files in `build/figures/`. The [archived artwork](figures_and_tables/figures/) stays untouched. Fonts and spacing can vary by system.

The benchmarks use [qsim](https://github.com/quantumlib/qsim), [qsim_rvv](third_party/qsim/), [CAST](https://github.com/narix10yc/cast_simulator) (`c53ac13`) and circuits from [QASMBench](https://github.com/pnnl/QASMBench).
