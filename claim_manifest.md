# How to check the results

Run `python reproduce.py` from the repository root. Use `--verbose` for individual policies, workloads and job configurations. The C numbers below refer to results in the paper.

For a timing speedup, divide baseline time by CoRVQ time. A value below one favors the baseline. In an ABBA block the ratio is `sqrt((A0 × A3) / (B1 × B2))`. Each circuit has equal weight in the geometric mean. Throughput ratios in C-13 use jobs per second.

## Prepared circuits and implementation choices

### C-03 and C-04 · Component M1 and wider groups

[Figure 5](figures_and_tables/figures/Figure5_ablation_baselines.png) compares prepared execution on 14 public circuits at fusion limit 3. At one thread the ratios over Component M1 are

| Precision | K230, 128-bit vectors | RV2, 256-bit vectors |
|---|---:|---:|
| FP32 | 1.25× | 1.22× |
| FP64 | 1.18× | 1.16× |

The [S83 analysis](experiments/s83_k230/analyze_s83.py) rebuilds the K230 FP32 ratios from the [paired timings for all three boots](results/raw/s83/). [check_public_results.py](correctness/check_public_results.py) separately checks the rounded per-circuit ratios in [S83](results/S83_k230_3boot_summary.json). The three boot means are 1.2536, 1.2552 and 1.2524. The K230 interval [1.18, 1.33] in [the plotting script](figures_and_tables/scripts/make_s111_figs_4_to_7.py) resamples the 14 circuit summaries 4,000 times.

On K230 FP32 the indexed, universal and Span-Safe variants give 1.13×, 1.18× and 1.25× against the same M1 baseline. These are separate comparisons. See [S83](results/S83_k230_3boot_summary.json), [S84](results/S84_k230_fp64_univ_summary.json) and [RV2 per-circuit results](results/S85_rv2_summary.json). The RV2 FP64 check uses [timing blocks](results/plotting_data/rv2_fp64_1t_raw.jsonl) for 1, 4 and 8 threads despite the historical filename.

### C-05 and C-06 · qsim and adapted CAST

For the same 14 circuits at one thread, qsim time divided by Span-Safe time is 3.50× and 1.95× on K230 (FP32 and FP64), and 4.45× and 2.83× on RV2. The GCC 15 qsim results come from [S84](results/S84_k230_fp64_univ_summary.json) and [S85](results/S85_rv2_summary.json). The RV2 FP64 comparison is also recomputed from the timing blocks.

| Adapted CAST time / Span-Safe time, FP32 | Execution | Including layout conversion |
|---|---:|---:|
| K230, 1 thread | 0.97× [0.82, 1.15] | 1.05× [0.89, 1.23] |
| RV2, 1 thread | 1.20× [1.04, 1.41] | 1.25× [1.08, 1.47] |

On K230 the point estimate favors adapted CAST for execution alone. Including the initial pack and final unpack reverses the ordering. Both 95% intervals include one. [S83](results/S83_k230_3boot_summary.json) supplies the K230 ratios. [S85](results/S85_rv2_summary.json) supplies the RV2 intervals. The [run notes](BUILD.md#recorded-runs) identify the interrupted VQE-8 check and the source of its timings. [Adaptation coverage](results/static_audits/circuit_adaptation_coverage_59circuits.json) counts rewritten occurrences among eligible operators, with 1,454 of 2,002 on the public set.

### C-07 and C-08 · Circuit structure

[Figure 6](figures_and_tables/figures/Figure6_connectivity_scaling.png) combines 23 repeated K230 circuits from S83 with [36 additional first-boot circuits](results/plotting_data/k230_boot1_59circuits_raw.jsonl). The filename refers to the combined set. The plotted correlation uses the **23** repeated circuits, 14 public and nine constructed. Rank the [eligible share](results/plotting_data/structure_inputs_59circuits.json) and FP32 speedup over M1 using average ranks for ties. Spearman’s ρ is 0.870 on K230 and 0.884 on RV2. The public-only values are 0.606 and 0.725. Eligibility counts operator occurrences, without weighting by runtime.

The separate six-circuit comparison covers three Hubbard fSim and three rxy+cp inputs. The single-thread FP32 speedups over M1 are 1.44–1.51× and 1.24–1.29× respectively. See the unseen groups in [S84](results/S84_k230_fp64_univ_summary.json) and [S85](results/S85_rv2_headline_tables.json).

## Fusion, parameter updates and concurrent jobs

### C-09 · Fusion policy and reuse

[Table 4 data](results/S98A_fuser5_summary.json) and [analysis](experiments/expA_fusion_ablation/analyze_s98a.py) use the same 29 circuits on [K230](results/raw/k230_s98a_live_fuser5.jsonl) and [RV2](results/raw/rv2_s98a_live_fuser5.jsonl). Each comparison has six ABBA blocks. Five policies share a three-qubit starting schedule. The extra sham pair repeats the baseline.

| Component limit 4 vs. fusion limit 3 | Execution, 95% interval | One use including preparation |
|---|---:|---:|
| K230, 1 thread | 1.08× [1.04, 1.12] | 0.97× |
| RV2, 1 thread | 1.08× [1.04, 1.13] | 0.94× |
| RV2, 4 threads | 1.07× [1.03, 1.12] | 0.91× |

[Figure 8b](figures_and_tables/scripts/make_s111_figs_8_to_10.py) resamples the 29 per-circuit speedups 4,000 times with NumPy seed 20261224. For reuse, the analysis evaluates `(P3 + N × T3) / (P4 + N × T4)` per circuit using preparation time P and execution time T. Of the 16 circuits with merges, 11 break even within five uses on each single-thread run and nine on RV2 at four threads. [Figure 8a](results/S86_fusion_cliff_summary.json) uses a separate 14-circuit study starting from the raw gate stream.

### C-10 · Parameter updates

[Table 5 data](results/S98B_dynamic_summary.json) combine [host compilation costs](results/S98B_host_compile.json) with [K230](results/raw/k230_s98b_live_100steps.jsonl) and [RV2](results/raw/rv2_s98b_live_100steps.jsonl) timings. The [analysis](experiments/expB_dynamic_sweeps/analyze_s98b.py) checks the ordered steps, stage totals, maximum errors and hit counts. Step 0 initializes the cache, steps 1–89 measure continuous updates and steps 90–99 cover boundary changes.

- B1 projects repeated compilation from the step-0 LLVM build, step-0 execution and conversion, and mean B2 fusion time.
- B2 uses runtime coefficients and one host build. B3 prepares a fresh CoRVQ plan at each step. B4 reuses plans after a guard check.
- For 100 steps including one B2 LLVM build, B2 time divided by B4 time is 1.33× for fSim and 1.58× for QAOA on K230, and 2.25× and 1.60× on RV2. K230 fSim drops to 0.99× when the build is excluded. The JSON key prefix `b4_over_b2` denotes the speedup of B4, so B2 time is the numerator.

The [board benchmark](experiments/expB_dynamic_sweeps/s98b_dynamic_bench.cc) compares B3 and B4 state vectors. The [guard test](correctness/test_guard_adversarial_9cases.cc) compares decisions, permutations and permuted matrices. Offline replay uses the saved checks and timings.

### C-13 · Eight RV2 cores

The [concurrent jobs analysis](experiments/expC_multicore_cosched/analyze_s98c.py) takes separate medians of five measured rounds for each circuit and partition. [Batch throughput](results/S98C_multijob_summary.json) includes state initialization. Each [recorded round](results/raw/rv2_s98c_live_multijob.jsonl) also gives mean job execution time excluding initialization, as defined by the [timers](experiments/expC_multicore_cosched/s98c_multijob_bench.cc).

Eight single-thread workers deliver 19.65× the throughput of one eight-thread worker on VQE-8, but 0.31× on multiplier-15. The latter peaks at 815.08 circuits/s with two four-thread workers. The three larger circuits range from 0.96× to 1.04× across partitions. The [bandwidth measurements](results/S85_rv2_headline_tables.json) are separate probes.

## Static checks and timing controls

### C-01 and C-02 · Registers

The [ELF scan](correctness/audit_1930_compiled_kernels.py) checks seven [kernel objects](results/static_audits/compiled_objects/) and one qsim control against the [saved report](results/static_audits/elf_spill_audit_1930_kernels.json). Among 251,087 vector instructions across 1,930 kernel functions, no vector load or store uses x2 or x8 as its base. Three control functions match. The scan cannot follow stack addresses copied into other registers.

For bigadder-18 operator 75 at 256 bits, the [machine audit](results/static_audits/machine_audit_op75.json) and [liveness traces](results/plotting_data/) distinguish the 24-register post-spill peak of the unchunked schedule from the 29 and 11 registers used by the chunked and component schedules. The [57-operator comparison](results/plotting_data/r17_static_liveness_result.json) records lower peaks for 52 operators at 256 bits and 45 at 128 bits. Two have higher peaks at 128 bits. These are archived traces.

### C-11 · Coefficient loads

The [IR scan](correctness/audit_cast_b2_ir_100steps.py) compares 228 [CAST modules](experiments/expB_dynamic_sweeps/generated/) with [recorded coefficient maxima](correctness/b2_100step_rv64_support.json) across 100 steps. Each vector width has 61 fSim and 53 QAOA modules. Per width, 420 omitted QAOA scalar slots have nonzero maxima. The largest is approximately 3.582 × 10⁻⁸, below the 3.6 × 10⁻⁸ check threshold.

### C-12 · Numerical checks and timing controls

The [QEMU analysis](experiments/s84_fp64_and_vlen/summarize_qemu_multi_vlen.py) reconstructs [855 admissions](results/QEMU_multi_vlen_and_static_summary.json) from six [verification logs](results/raw/s84/) across three vector lengths. The fusion logs record 435 FP32 reference comparisons and 410 FP64 comparisons. Five larger K230 inputs lack FP64 comparisons across five policies.

S83 accepts same-path ratios in `[0.98, 1.02]`. S84, S85 and S86 use `abs(log(ratio)) <= 0.02`. Replay retains observations outside these ranges. S98A reports the repeated baseline separately.

- K230 reports 227/228 in [S83](results/S83_k230_3boot_summary.json) and 28/29 for each precision in [S84](results/S84_k230_fp64_univ_summary.json). The S83 exception is DNN-8 on boot 1 (1.0373).
- [RV2 FP32](results/S85_rv2_summary.json) reports 52/52 at each of 1, 2 and 4 threads, and 48/52 at 8 threads. The four exceptions involve Ising-10, SAT-11 and VQE-8. See `sham_controls_fp32_by_threads`.
- RV2 FP64 uses the median of ten block ratios for six gate probes and the geometric mean for 23 circuits. [Replay](correctness/check_public_results.py) finds 28/29 at 1 thread, 29/29 at 4 threads and 28/29 at 8 threads. The exceptions are `gate_block4_n20_q024` (1.04453, 1 thread) and `sat_n11--sat_n11` (0.95177, 8 threads).
