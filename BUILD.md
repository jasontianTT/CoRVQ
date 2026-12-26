# Building CoRVQ

To check a number in the paper, run `python reproduce.py`. To inspect the generated assembly or build a verification executable, use `build.py`. Both commands run from the repository root and write under `build/`.

## Generate the kernels and inputs

```sh
python build.py
```

The [generators](kernels/) read the frozen circuits and selection tables. They emit 137 exact classes, 21 three-qubit partitions and 64 four-qubit partitions. The build checks [generated files](kernels/generated.sha256) against the original assembly, headers and data, then checks the input paths in the plans. Look in `build/generated/` for assembly and `build/bundle/` for the runtime inputs. This step uses the Python standard library.

## Compile and test

With Python 3.12, create a virtual environment and activate it. On Windows use `.venv\Scripts\Activate.ps1` in place of the second line.

```sh
python -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements-build.txt
python build.py --host --rvv
```

The pinned package supplies Zig 0.13.0. An existing installation works with `--zig PATH` pointing to the executable. For `--host` alone, the script can also use a C++17 compiler from `CXX` or `c++` when Zig is absent. The [qsim headers](third_party/qsim/) are included.

**Host test.** Nine guard cases exercise cache hits and invalidations. Two 100-step sweeps then compare guard decisions, permutations and permuted matrices for 11,400 operator evaluations. The test writes `build/host_support.json`. On Windows the largest differences between host and RV64 per-slot coefficient maxima were 1.2e-7 for fSim and 6e-8 for QAOA. These differences cover all slots. The [omitted-coefficient check](correctness/audit_cast_b2_ir_100steps.py) uses the original [RV64 maxima](correctness/b2_100step_rv64_support.json).

**RISC-V build.** The single-thread configuration uses `R10_K230=1`, C++17 at `-O2` and a static Linux musl target. The build checks the ELF type, machine and LP64D ABI after linking. The two CAST dispatch names share one compiler in this build. Use the recorded runs for comparisons between GCC and Clang.

| Executable in `build/rv64/` | Verification plan | Vector length |
|---|---|---|
| `s83` | `benchmarks/fusion/s83/plan_pub_cast_span.txt` | 128 bits |
| `s84` | `build/bundle/plan_vlen_fp32.txt` or `plan_vlen_fp64.txt` in the same directory | 128, 256 or 512 bits |
| `s86` | `benchmarks/fusion/s86/plan_verify_fp32.txt` | 256 bits in the archived QEMU run |
| `s98a` | `benchmarks/fusion/s98a/plan_qemu.txt` | 256 bits in the archived QEMU run |
| `s98b` | Reads the two templates and parameter files directly | 128 bits in this build |

For example, with a Linux user-mode QEMU that supports RVV 1.0, the S84 verification command is

```sh
qemu-riscv64 -cpu rv64,v=true,vlen=128,elen=64,vext_spec=v1.0 \
  build/rv64/s84 build/bundle/data/strong.table build/bundle/data/novel.table \
  build/bundle/plan_vlen_fp32.txt build/bundle verify local
```

For S98B omit the plan argument. The build compiles 114 runtime and 114 step-zero constant LLVM modules for 128-bit vectors. The 256-bit sources are also included. The Windows build was tested through linking. The QEMU records in this repository come from the original runs.

S83 links the archived 128-bit CAST library. The 256-bit library belongs to the [RV2 benchmark](experiments/s85_rv2/). Both are [checksummed inputs](kernels/archives.sha256). Rebuilding these libraries from CAST source is outside this build. S85 and the S98C concurrent jobs need an RV2 Linux environment with OpenMP and board-specific thread placement. RV2 has its own [selection tables](benchmarks/fusion/rv2/). K230 deployment on RT-Smart requires its SDK. Historical deployment scripts use the original machine's toolchains and serial helpers.

## Recorded runs

[Input checksums](results/inputs.sha256) cover the logs and metadata used by the replay. Text hashes use LF line endings. [Early-study replay](experiments/replay_early.py) compares six reconstructed summaries field by field, allowing a relative difference of 1e-12 for floating-point arithmetic. The timing gates are applied before comparison. Compiler costs, object sizes and build identifiers come from the saved build records.

- **K230, S83.** The [boot ledger and logs](results/raw/s83/) cover three repetitions. The [36 additional circuits](results/plotting_data/k230_boot1_59circuits_raw.jsonl) ran on the first boot only. They contribute to the 59-circuit plot, not the three-boot estimate.
- **RV2, S85 FP32.** [Part 1](results/raw/s85/rv2_fp32_part1_13pub.jsonl) contains 14,560 timing observations for 13 circuits. It stopped with exit code 3 on the one-thread VQE-8 correctness check for adapted CAST (error 0.03840). No VQE-8 timings were recorded there. [Part 2](results/raw/s85/rv2_fp32_part2_16rem.jsonl) starts with VQE-8 on the same boot and contains 16,000 observations for 16 circuits. Its [warmup log](results/raw/s85/rv2_fp32_part2_16rem.stderr.log) records executable prefaulting. The cause of the earlier failure remains open.
- **RV2 aggregation.** The [analysis](experiments/s85_rv2/analyze_s85.py) uses the first bandwidth probe, all 30,560 timed observations and 880 admission checks for completed circuits. The five VQE-8 checks from the interrupted attempt remain in part 1. The four eight-thread FP32 timing exceptions are separate from that correctness failure. The [FP64 file](results/plotting_data/rv2_fp64_1t_raw.jsonl) contains 1, 4 and 8 threads.

See the [results index](claim_manifest.md) for the individual comparisons and control failures.
