# CoRVQ: Decoupling Gate Fusion from Register Pressure for Compile-Free Quantum Circuit Simulation on RISC-V Vector Processors

CoRVQ simulates quantum circuits on RISC-V processors with the vector extension (RVV). A fused gate can act on several independent groups of amplitudes. CoRVQ writes back each group as soon as it finishes and reuses its registers for the next group. This lets the simulator keep a large fused gate while holding only one group's inputs at a time.

## Recompute results from the board logs

```sh
git clone https://github.com/jasontianTT/CoRVQ.git
cd CoRVQ
python reproduce.py
```

Use Python 3.10 or later. The command runs offline with the standard library. It recalculates three sets of results from the [recorded runs](results/raw/) and compares them with the checked-in JSON summaries.

| Experiment | What to look for | Summary |
|---|---|---|
| [Gate fusion](experiments/expA_fusion_ablation/analyze_s98a.py) | How five fusion policies affect preparation and execution time across 29 circuits | [Table 4 and Fig. 8](results/S98A_fuser5_summary.json) |
| [Parameter sweeps](experiments/expB_dynamic_sweeps/analyze_s98b.py) | How often a plan can be reused over 100 updates, and how compilation affects total time | [Table 5 and Fig. 9](results/S98B_dynamic_summary.json) |
| [Concurrent jobs](experiments/expC_multicore_cosched/analyze_s98c.py) | How throughput and latency change as one to eight jobs share the RV2's eight cores | [Fig. 10b](results/S98C_multijob_summary.json) |

The same command scans 1,930 compiled kernels for vector stack spills and checks the loads in 228 CAST LLVM IR modules against the coefficient bounds recorded over the sweeps. The [object files](results/static_audits/compiled_objects/) and [LLVM IR](experiments/expB_dynamic_sweeps/generated/) are included. A successful run ends with `Three summaries and two static checks passed.`

For example, the K230 single-thread result for the component-size policy is under `k230_vlen128 → by_threads → 1T → policies → f4_k4` in the fusion summary. Across the 29 circuits, the geometric mean speedup over the three-qubit baseline is 1.08× for execution alone. Including preparation for a single use brings it down to about 0.97×. The [results index](claim_manifest.md) gives the baseline and timing scope for each comparison.

## Regenerate the figures

Use a Python 3.12 virtual environment for the plotting versions below.

```sh
python -m pip install -r requirements-figures.txt
python reproduce.py --figures
```

This runs the checks and writes Figures 1–10 as PNG and SVG files in `build/figures/`. The [paper figures](figures_and_tables/figures/) stay untouched. Fonts and layout can vary slightly between systems.

## Hardware runs

The [simulator](src/) and [kernel generators](kernels/) target the Canaan K230 (128-bit vectors) and Orange Pi RV2 (256-bit vectors). The offline checks use measurements from those boards. Earlier scaling studies are included as summaries and plotting inputs.

Collecting new timings requires the boards, a RISC-V toolchain, and the original deployment environment. The build and serial scripts in [experiments](experiments/) refer to external build directories and board helpers that are outside this repository. The C++ guard test also uses qsim headers.

The comparisons use [qsim](https://github.com/quantumlib/qsim), [qsim_rvv](https://github.com/KTH-ScaLab/qsim_rvv) (`50c200b`), [CAST](https://github.com/narix10yc/cast_simulator) (`c53ac13`), and circuits from [QASMBench](https://github.com/pnnl/QASMBench).
