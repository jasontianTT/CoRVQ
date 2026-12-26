"""Recompute the K230, RV2 and QEMU results from the original study records."""
import hashlib
import json
import math
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
RESULTS = ROOT / "results"
for folder in ("s83_k230", "s84_fp64_and_vlen", "s85_rv2", "s86_fusion_cliff"):
    sys.path.insert(0, str(HERE / folder))

import analyze_s83
import analyze_s84
import analyze_s85
import analyze_v2
import summarize_qemu_multi_vlen


def check_inputs():
    for line in (RESULTS / "inputs.sha256").read_text().splitlines():
        expected, path = line.split()
        data = (RESULTS / path).read_bytes().replace(b"\r\n", b"\n")
        if hashlib.sha256(data).hexdigest() != expected:
            raise ValueError(f"Input differs from the archived run: {path}")
        if not path.endswith(".jsonl") or "s98" in path:
            continue
        if "/qemu" in path:
            rows = [json.loads(row) for row in data.splitlines()]
            footer = rows[-1]
            admissions = [r for r in rows if r["schema"].endswith("-admission")]
            if footer.get("correct") is not True or not all(r["correct"] for r in admissions):
                raise ValueError(f"Failed QEMU check: {path}")
            if footer["schema"] == "s98b-done":
                if sum(r["schema"] == "s98b-step" for r in rows) != 24:
                    raise ValueError("Expected twelve verification steps per workload")
            elif footer["admissions"] != len(admissions) or footer["observations"] != 0:
                raise ValueError(f"Incomplete QEMU verification: {path}")
            continue
        seen = set()
        for i, row in enumerate(data.splitlines(), 1):
            r = json.loads(row)
            if not r["schema"].endswith("-obs"):
                continue
            pos = r["position"]
            key = (r.get("threads", 1), r["id"], r["pair"], r["block"], pos)
            expected_mode = r["left"] if pos in (0, 3) else r["right"]
            if (key in seen or pos not in range(4) or r["mode"] != expected_mode
                    or r["correct"] is not True or not 0 < r["execute_ns"] < math.inf):
                raise ValueError(f"{path} line {i}: invalid ABBA observation")
            seen.add(key)


def compare(actual, expected, path):
    if type(actual) is type(expected):
        if isinstance(actual, dict) and actual.keys() == expected.keys():
            for key in actual:
                compare(actual[key], expected[key], f"{path}/{key}")
            return
        if isinstance(actual, list) and len(actual) == len(expected):
            for i, (x, y) in enumerate(zip(actual, expected)):
                compare(x, y, f"{path}/{i}")
            return
        # Allow small libm differences in derived floating-point fields only.
        if isinstance(actual, float) and math.isclose(actual, expected, rel_tol=1e-12):
            return
        if actual == expected:
            return
    raise ValueError(f"{path}: got {str(actual)[:80]}, expected {str(expected)[:80]}")


def save(name, values):
    encoded = json.dumps(values, indent=2, allow_nan=False) + "\n"
    compare(json.loads(encoded), json.loads((RESULTS / name).read_text(encoding="utf-8")), name)
    folder = ROOT / "build/replay"
    folder.mkdir(exist_ok=True, parents=True)
    (folder / name).write_text(encoded, encoding="utf-8", newline="\n")
    print(f"Matched {name}")


def main():
    check_inputs()
    save("S83_k230_3boot_summary.json", analyze_s83.analyze())
    save("S84_k230_fp64_univ_summary.json", analyze_s84.analyze())
    save("QEMU_multi_vlen_and_static_summary.json", summarize_qemu_multi_vlen.analyze())
    rv2 = analyze_s85.analyze()
    print("RV2 FP32: first VQE-8 admission failed for adapted CAST. Timings come from part 2.")
    save("S85_rv2_summary.json", rv2)
    save("S85_rv2_headline_tables.json", analyze_s85.headline(rv2))
    save("S86_fusion_cliff_summary.json", analyze_v2.analyze())


if __name__ == "__main__":
    main()
