"""Recompute summaries from recorded measurements and inspect the compiled kernels."""

import argparse
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
CHECKS = (
    "experiments/replay_early.py",
    "experiments/expA_fusion_ablation/analyze_s98a.py",
    "experiments/expB_dynamic_sweeps/analyze_s98b.py",
    "experiments/expC_multicore_cosched/analyze_s98c.py",
    "correctness/check_public_results.py",
    "correctness/audit_1930_compiled_kernels.py",
    "correctness/audit_cast_b2_ir_100steps.py",
)
PLOTS = (
    "figures_and_tables/scripts/make_s111_figs_1_to_3.py",
    "figures_and_tables/scripts/make_s111_figs_4_to_7.py",
    "figures_and_tables/scripts/make_s111_figs_8_to_10.py",
)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--figures", action="store_true",
                        help="also write Figures 1–10 to build/figures/")
    parser.add_argument("-v", "--verbose", action="store_true", help="show detailed analysis output")
    args = parser.parse_args()
    for script in CHECKS + (PLOTS if args.figures else ()):
        flags = ["-I", "-S"] if script in CHECKS else ["-E"]
        command = [sys.executable, *flags, "-X", "utf8", "-B", script]
        print(f"Running {script}", flush=True)
        result = subprocess.run(command, cwd=ROOT, stdout=subprocess.PIPE, encoding="utf-8")
        lines = result.stdout.splitlines()
        if args.verbose or result.returncode or script.endswith(("check_public_results.py", "replay_early.py")):
            print(result.stdout, end="")
        elif lines and script in CHECKS:
            print(lines[-1])
        if result.returncode:
            sys.exit(result.returncode)
    print("Recomputed results agree with the archive, including the reported timing failures.")
    if args.figures:
        print("Figures written to build/figures/")


if __name__ == "__main__":
    main()
