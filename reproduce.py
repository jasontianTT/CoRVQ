"""Recompute summaries from recorded measurements and inspect the compiled kernels."""

import argparse
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
CHECKS = (
    "experiments/expA_fusion_ablation/analyze_s98a.py",
    "experiments/expB_dynamic_sweeps/analyze_s98b.py",
    "experiments/expC_multicore_cosched/analyze_s98c.py",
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
    args = parser.parse_args()
    for script in CHECKS + (PLOTS if args.figures else ()):
        print(f"Running {script}", flush=True)
        # The analysis scripts use assertions. Ignore PYTHONOPTIMIZE and user startup hooks.
        flags = ["-I", "-S"] if script in CHECKS else ["-E"]
        result = subprocess.run([sys.executable, *flags, "-X", "utf8", "-B", script], cwd=ROOT)
        if result.returncode:
            sys.exit(result.returncode)
    print("Three summaries and two static checks passed.")
    if args.figures:
        print("Figures written to build/figures/")


if __name__ == "__main__":
    main()
