# CoRVQ: Decoupling Gate Fusion from Register Pressure for Compile-Free Quantum Circuit Simulation on RISC-V Vector Processors

CoRVQ is a state-vector quantum circuit simulator for RISC-V processors with the vector extension (RVV). When a fused gate acts on several independent groups of amplitudes, CoRVQ finishes one group, writes its outputs back, and reuses the input registers for the next group.

## Download the research artifact

[Download CoRVQ_GitHub_Release_Ready.zip](https://github.com/jasontianTT/CoRVQ/raw/main/CoRVQ_GitHub_Release_Ready.zip) (5.7 MiB)

The archive contains the code, benchmark inputs, and measurements for the paper. Use the extracted archive for the commands below. The files visible in the repository tree are an earlier snapshot and lack some of the inputs used by these scripts.

## Recompute the results

Extract the ZIP into an empty directory and run these commands from the directory containing `experiments/` and `results/`. They use Python 3.10 or later and the archived measurements from the Canaan K230 and Orange Pi RV2. No board is required.

```sh
python experiments/expA_fusion_ablation/analyze_s98a.py
python experiments/expB_dynamic_sweeps/analyze_s98b.py
python experiments/expC_multicore_cosched/analyze_s98c.py
```

The scripts compare five fusion policies across 29 circuits, track plan reuse over 100 parameter updates, and measure how throughput changes when concurrent jobs share eight cores. Each script reads records from `results/raw/` and checks its output against the corresponding summary in `results/`.

## Inspect the generated code

```sh
python correctness/audit_1930_compiled_kernels.py
python correctness/audit_cast_b2_ir_100steps.py
```

The first script scans the compiled kernels for vector stack spills. The second checks which matrix entries the CAST kernels load across the parameter sweeps. The archive includes the object files and LLVM IR for both vector widths (128 and 256 bits).

## Repository layout

- `src/` and `kernels/` contain the simulator and kernel generators.
- `benchmarks/` contains circuit templates and parameter sequences.
- `experiments/` contains build scripts, board runners, and analysis code.
- `figures_and_tables/` contains the figure scripts and rendered plots.
- `claim_manifest.md` lists the comparisons, timing definitions, and evidence used in the paper.

## Reference implementations and benchmarks

- [Google qsim](https://github.com/quantumlib/qsim)
- [qsim_rvv](https://github.com/KTH-ScaLab/qsim_rvv) at `50c200b`
- [CAST](https://github.com/narix10yc/cast_simulator) at `c53ac13`
- [QASMBench](https://github.com/pnnl/QASMBench)
