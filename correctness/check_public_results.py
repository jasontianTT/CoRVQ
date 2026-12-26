"""Check published speedups at the finest resolution available for each board."""

from collections import defaultdict
import json
from math import isclose, log, sqrt
from pathlib import Path
from statistics import geometric_mean, median

RESULTS = Path(__file__).resolve().parents[1] / "results"


def load(name):
    return json.loads((RESULTS / name).read_text(encoding="utf-8"))


def check(actual, expected, label, tolerance=1e-10):
    if not isclose(actual, expected, abs_tol=tolerance, rel_tol=0):
        raise ValueError(f"{label}: computed {actual}, expected {expected}")


def check_k230():
    data = load("S83_k230_3boot_summary.json")
    rows = [r for r in data["per_circuit_23_detail"] if r["family"] == "Public"]
    ids = {r["id"] for r in rows}
    if len(rows) != 14 or len(ids) != 14:
        raise ValueError("Expected 14 distinct public circuits")
    ref = data["three_boot_aggregates"]["pub14_m1_over_spansafe"]
    # Per-circuit values and published boot means are both rounded to four decimals.
    for i in range(3):
        gm = geometric_mean(r["m1_over_spansafe_3boot"][i] for r in rows)
        check(gm, ref[f"boot{i+1}"], f"K230 boot {i+1}", 0.0001)
        print(f"K230 FP32 M1 / Span-Safe, boot {i+1}: {gm:.4f}x")
    for field in ("m1_over_spansafe", "adcast_over_spansafe_exec", "adcast_over_spansafe_conv"):
        gm = geometric_mean(r[field + "_gm"] for r in rows)
        check(gm, data["three_boot_aggregates"]["pub14_" + field]["mean_3boot"], field, 0.0001)
        print(f"K230 FP32 {field}, 14 per-circuit summaries: {gm:.4f}x")
    return ids


def read_fp64(boot):
    path = RESULTS / "plotting_data/rv2_fp64_1t_raw.jsonl"
    blocks = defaultdict(dict)
    with path.open(encoding="utf-8") as source:
        for line in source:
            r = json.loads(line)
            if r["schema"] != "s85-obs":
                continue
            key = (r["threads"], r["id"], r["left"], r["right"], r["block"])
            pos = r["position"]
            if (pos in blocks[key] or pos not in range(4) or r["boot_id"] != boot
                    or r["prec"] != "fp64" or r["correct"] is not True
                    or r["mode"] != r["left" if pos in (0, 3) else "right"]
                    or not 0 < r["execute_ns"] < float("inf")):
                raise ValueError(f"Invalid RV2 FP64 observation {key}, position {pos}")
            blocks[key][pos] = r["execute_ns"]
    ratios = defaultdict(dict)
    for (*key, block), slots in blocks.items():
        if len(slots) != 4:
            raise ValueError(f"Incomplete ABBA block {key}, block {block}")
        ratios[tuple(key)][block] = sqrt(slots[0] * slots[3] / (slots[1] * slots[2]))
    if len(blocks) != 4170 or any(set(v) != set(range(10)) for v in ratios.values()):
        raise ValueError("Expected 417 RV2 FP64 comparisons with ten ABBA blocks each")
    return ratios


def check_rv2(ids):
    data = load("S85_rv2_summary.json")
    ratios = read_fp64(data["boot_id"])
    span = "corvq_span_safe_fp64"
    for threads in (1, 4, 8):
        th = f"{threads}T"
        ref = data["fp64_speedups_by_threads"][th]["public_14"]
        for name, left in (("span_safe_over_m1", "component_m1_fp64"),
                           ("span_safe_over_gcc15_omp_qsim_f3", "qsim_omp_f3_fp64")):
            per_case = ref[name]["per_case"]
            if set(per_case) != ids:
                raise ValueError(f"{th} {name}: circuit sets differ")
            values = []
            for cid in sorted(ids):
                gm = geometric_mean(ratios[threads, cid, left, span].values())
                check(gm, per_case[cid]["speedup"], f"{th} {name} {cid}")
                values.append(gm)
            check(geometric_mean(values), ref[name]["gmean_speedup"], f"{th} {name}")
            print(f"RV2 FP64 {th} {name}, 14 circuits: {geometric_mean(values):.4f}x")

        controls = {}
        for (t, cid, left, right), blocks in ratios.items():
            if t == threads and left == span and right == span + "_sham":
                aggregate = median if cid.startswith("gate_") else geometric_mean
                controls[cid] = aggregate(blocks.values())
        failed = {c: v for c, v in controls.items() if abs(log(v)) > 0.02}
        ref = data["sham_controls_fp64_by_threads"][th]
        count = f"{len(controls) - len(failed)}/{len(controls)}"
        if count != ref["pass"] or len(controls) != 29:
            raise ValueError(f"{th} FP64 control count: {count}")
        check(min(controls.values()), ref["range"][0], f"{th} control minimum")
        check(max(controls.values()), ref["range"][1], f"{th} control maximum")
        print(f"RV2 FP64 {th} same-path checks: {count} within tolerance")
        for cid, value in failed.items():
            print(f"  Outside tolerance: {cid} ({value:.5f})")


if __name__ == "__main__":
    check_rv2(check_k230())
