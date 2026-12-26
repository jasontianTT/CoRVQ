"""RV2 throughput, adapted CAST and same-path controls."""
import json
import math
import pathlib
import random
from collections import defaultdict

RES = pathlib.Path(__file__).resolve().parents[2] / "results/raw/s85"


def gmean(vals):
    vals = list(vals)
    return math.exp(sum(math.log(v) for v in vals) / len(vals))


def median(vals):
    s = sorted(vals)
    n = len(s)
    return 0.5 * (s[n // 2 - 1] + s[n // 2]) if n % 2 == 0 else s[n // 2]


def bootstrap_ci(vals, reps=5000, seed=20261122):
    vals = list(vals)
    if len(vals) <= 1:
        return [vals[0], vals[0]]
    rng = random.Random(seed)
    n = len(vals)
    samples = [gmean(vals[rng.randrange(n)] for _ in range(n)) for _ in range(reps)]
    samples.sort()
    return [samples[int(0.025 * reps)], samples[int(0.975 * reps)]]


def cohort_of(cid):
    if cid.startswith("gate_"):
        return "gate_probe"
    if cid.startswith("unseen_fsim"):
        return "unseen_fsim"
    if cid.startswith("unseen_rxy"):
        return "unseen_rxy"
    if "-s20260921" in cid or "--20260921" in cid:
        return "constructed"
    return "public"


def parse_rv2_jsonl(path):
    roofline, adms, obs = [], [], []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        r = json.loads(line)
        sc = r.get("schema")
        if sc == "s85-roofline":
            roofline.append(r)
        elif sc == "s85-admission":
            adms.append(r)
        elif sc == "s85-obs":
            obs.append(r)
    return roofline, adms, obs


def compute_pair_metrics(obs_rows):
    by_blk = defaultdict(dict)
    meta = {}
    for r in obs_rows:
        key = (r["threads"], r["id"], r["pair"], r["left"], r["right"])
        meta[key] = (r["n"], r["reps"])
        by_blk[(key, r["block"])][r["position"]] = r

    by_key = defaultdict(list)
    for (key, blk), pm in sorted(by_blk.items()):
        assert len(pm) == 4
        a0, b1, b2, a3 = pm[0], pm[1], pm[2], pm[3]
        rat_exec = math.sqrt((a0["execute_ns"] * a3["execute_ns"]) / (b1["execute_ns"] * b2["execute_ns"]))
        rat_conv = math.sqrt((a0["with_conversion_ns"] * a3["with_conversion_ns"]) / (b1["with_conversion_ns"] * b2["with_conversion_ns"]))
        l_exec = math.sqrt(a0["execute_ns"] * a3["execute_ns"])
        r_exec = math.sqrt(b1["execute_ns"] * b2["execute_ns"])
        l_conv = math.sqrt(a0["with_conversion_ns"] * a3["with_conversion_ns"])
        r_conv = math.sqrt(b1["with_conversion_ns"] * b2["with_conversion_ns"])
        l_ins = math.sqrt(a0["instret"] * a3["instret"]) if a0["instret"] > 0 and a3["instret"] > 0 else 0.0
        r_ins = math.sqrt(b1["instret"] * b2["instret"]) if b1["instret"] > 0 and b2["instret"] > 0 else 0.0
        by_key[key].append({
            "rat_exec": rat_exec,
            "rat_conv": rat_conv,
            "l_exec_ms": l_exec * 1e-6,
            "r_exec_ms": r_exec * 1e-6,
            "l_conv_ms": l_conv * 1e-6,
            "r_conv_ms": r_conv * 1e-6,
            "rat_ins": (l_ins / r_ins) if r_ins > 0 else None,
            "max_err": max(a0["error"], b1["error"], b2["error"], a3["error"]),
        })

    out = {}
    for key, blks in by_key.items():
        n_q, reps = meta[key]
        ins_list = [x["rat_ins"] for x in blks if x["rat_ins"] is not None]
        out[key] = {
            "n": n_q,
            "reps": reps,
            "gm_exec": gmean(x["rat_exec"] for x in blks),
            "med_exec": median([x["rat_exec"] for x in blks]),
            "gm_conv": gmean(x["rat_conv"] for x in blks),
            "med_conv": median([x["rat_conv"] for x in blks]),
            "l_exec_ms": gmean(x["l_exec_ms"] for x in blks),
            "r_exec_ms": gmean(x["r_exec_ms"] for x in blks),
            "l_conv_ms": gmean(x["l_conv_ms"] for x in blks),
            "r_conv_ms": gmean(x["r_conv_ms"] for x in blks),
            "gm_ins": gmean(ins_list) if ins_list else None,
            "max_err": max(x["max_err"] for x in blks),
        }
    return out


def summarize_group(pm, threads, cohort_fn, left_m, right_m, field="gm_exec"):
    rows = [
        (cid, m) for (t, cid, _, l, r), m in sorted(pm.items())
        if t == threads and cohort_fn(cid) and l == left_m and r == right_m
    ]
    assert rows, f"Missing {threads}T {left_m} vs {right_m}"
    vals = [m[field] for _, m in rows]
    ins_vals = [m["gm_ins"] for _, m in rows if m["gm_ins"] is not None]
    return {
        "count": len(rows),
        "gmean_speedup": gmean(vals),
        "ci95": bootstrap_ci(vals),
        "min_speedup": min(vals),
        "max_speedup": max(vals),
        "wins_gt_1": sum(1 for v in vals if v > 1.0),
        "gmean_instret_ratio": gmean(ins_vals) if ins_vals else None,
        "per_case": {
            cid: {
                "n": m["n"],
                "reps": m["reps"],
                "speedup": m[field],
                "left_ms": m["l_conv_ms" if "conv" in field else "l_exec_ms"],
                "right_ms": m["r_conv_ms" if "conv" in field else "r_exec_ms"],
            }
            for cid, m in rows
        },
    }


def fp32_records():
    # Part 1 ends before the VQE timing blocks. Part 2 starts with that circuit.
    roof, first, obs1 = parse_rv2_jsonl(RES / "rv2_fp32_part1_13pub.jsonl")
    _, second, obs2 = parse_rv2_jsonl(RES / "rv2_fp32_part2_16rem.jsonl")
    vqe = "vqe_uccsd_n8--vqe_uccsd_n8"
    ids1, ids2 = ({r["id"] for r in obs} for obs in (obs1, obs2))
    failures = [(r["id"], r["mode"]) for r in first if not r["correct"]]
    if (len(ids1) != 13 or len(ids2) != 16 or ids1 & ids2 or vqe not in ids2
            or failures != [(vqe, "adapted_cast256")] or len(first) != 421
            or len(obs1) != 14560 or len(obs2) != 16000):
        raise ValueError("Unexpected S85 FP32 run boundary or admission status")
    if {r["boot_id"] for r in obs1 + obs2} != {obs1[0]["boot_id"]}:
        raise ValueError("S85 FP32 segments have different boot IDs")
    admissions = [r for r in first if r["id"] in ids1] + second
    if len(admissions) != 880 or not all(r["correct"] for r in admissions):
        raise ValueError("S85 timed inputs have missing or failed admissions")
    return roof, admissions, obs1 + obs2


def analyze():
    prep_sum = json.loads((RES / "PREPARE_S85_SUMMARY.json").read_text(encoding="utf-8"))
    bld_sum = json.loads((RES / "BUILD_S85_SUMMARY.json").read_text(encoding="utf-8"))

    roof32, a32, o32 = fp32_records()
    _, a64, o64 = parse_rv2_jsonl(RES.parents[1] / "plotting_data/rv2_fp64_1t_raw.jsonl")
    pm32 = compute_pair_metrics(o32)
    pm64 = compute_pair_metrics(o64)

    # Sham summary by thread count
    sham_by_t32 = {}
    for t in [1, 2, 4, 8]:
        sh = [
            (cid, r, m["gm_exec"]) for (th, cid, _, l, r), m in pm32.items()
            if th == t and r.endswith("_sham")
        ]
        p_cnt = sum(1 for _, _, v in sh if abs(math.log(v)) <= 0.02)
        sham_by_t32[f"{t}T"] = {
            "pass": f"{p_cnt}/{len(sh)}",
            "pass_pct": 100.0 * p_cnt / len(sh),
            "range": [min(v for _, _, v in sh), max(v for _, _, v in sh)],
            "outliers_gt_2pct": [(cid, r, v) for cid, r, v in sh if abs(math.log(v)) > 0.02],
        }

    sham_by_t64 = {}
    for t in [1, 4, 8]:
        sh = [
            (cid, r, m["med_exec" if cohort_of(cid) == "gate_probe" else "gm_exec"])
            for (th, cid, _, l, r), m in pm64.items()
            if th == t and r.endswith("_sham")
        ]
        p_cnt = sum(1 for _, _, v in sh if abs(math.log(v)) <= 0.02)
        sham_by_t64[f"{t}T"] = {
            "pass": f"{p_cnt}/{len(sh)}",
            "pass_pct": 100.0 * p_cnt / len(sh),
            "range": [min(v for _, _, v in sh), max(v for _, _, v in sh)],
        }

    fp32_threads = {}
    for t in [1, 2, 4, 8]:
        fp32_threads[f"{t}T"] = {
            "public_14": {
                "span_safe_over_m1": summarize_group(pm32, t, lambda c: cohort_of(c) == "public", "component_m1", "corvq_span_safe"),
                "univ21_over_m1": summarize_group(pm32, t, lambda c: cohort_of(c) == "public", "component_m1", "corvq_univ"),
                "adapted_cast256_over_orig_cast256_exec": summarize_group(pm32, t, lambda c: cohort_of(c) == "public", "orig_cast256", "adapted_cast256", "gm_exec"),
                "span_safe_over_adapted_cast256_exec": summarize_group(pm32, t, lambda c: cohort_of(c) == "public", "adapted_cast256", "corvq_span_safe", "gm_exec"),
                "span_safe_over_adapted_cast256_with_conv": summarize_group(pm32, t, lambda c: cohort_of(c) == "public", "adapted_cast256", "corvq_span_safe", "gm_conv"),
                "span_safe_over_gcc15_omp_qsim_f3": summarize_group(pm32, t, lambda c: cohort_of(c) == "public", "qsim_omp_f3", "corvq_span_safe"),
            },
            "constructed_9": {
                "span_safe_over_m1": summarize_group(pm32, t, lambda c: cohort_of(c) == "constructed", "component_m1", "corvq_span_safe"),
                "univ21_over_m1": summarize_group(pm32, t, lambda c: cohort_of(c) == "constructed", "component_m1", "corvq_univ"),
                "adapted_cast256_over_orig_cast256_exec": summarize_group(pm32, t, lambda c: cohort_of(c) == "constructed", "orig_cast256", "adapted_cast256", "gm_exec"),
                "span_safe_over_adapted_cast256_exec": summarize_group(pm32, t, lambda c: cohort_of(c) == "constructed", "adapted_cast256", "corvq_span_safe", "gm_exec"),
                "span_safe_over_adapted_cast256_with_conv": summarize_group(pm32, t, lambda c: cohort_of(c) == "constructed", "adapted_cast256", "corvq_span_safe", "gm_conv"),
                "span_safe_over_gcc15_omp_qsim_f3": summarize_group(pm32, t, lambda c: cohort_of(c) == "constructed", "qsim_omp_f3", "corvq_span_safe"),
            },
            "unseen_fsim_3": {
                "span_safe_over_frozen_137_only": summarize_group(pm32, t, lambda c: cohort_of(c) == "unseen_fsim", "corvq_137_only", "corvq_span_safe"),
                "span_safe_over_m1": summarize_group(pm32, t, lambda c: cohort_of(c) == "unseen_fsim", "component_m1", "corvq_span_safe"),
                "span_safe_over_gcc15_omp_qsim_f3": summarize_group(pm32, t, lambda c: cohort_of(c) == "unseen_fsim", "qsim_omp_f3", "corvq_span_safe"),
            },
            "unseen_rxy_3": {
                "span_safe_over_frozen_137_only": summarize_group(pm32, t, lambda c: cohort_of(c) == "unseen_rxy", "corvq_137_only", "corvq_span_safe"),
                "span_safe_over_m1": summarize_group(pm32, t, lambda c: cohort_of(c) == "unseen_rxy", "component_m1", "corvq_span_safe"),
                "span_safe_over_gcc15_omp_qsim_f3": summarize_group(pm32, t, lambda c: cohort_of(c) == "unseen_rxy", "qsim_omp_f3", "corvq_span_safe"),
            },
        }

    fp64_threads = {}
    for t in [1, 4, 8]:
        fp64_threads[f"{t}T"] = {
            "gate_probes_6": {
                "idx_wide_over_m1": summarize_group(pm64, t, lambda c: cohort_of(c) == "gate_probe", "component_m1_fp64", "corvq_idx_fp64", "med_exec"),
                "span_safe_over_m1": summarize_group(pm64, t, lambda c: cohort_of(c) == "gate_probe", "component_m1_fp64", "corvq_span_safe_fp64", "med_exec"),
            },
            "public_14": {
                "span_safe_over_m1": summarize_group(pm64, t, lambda c: cohort_of(c) == "public", "component_m1_fp64", "corvq_span_safe_fp64"),
                "univ21_over_m1": summarize_group(pm64, t, lambda c: cohort_of(c) == "public", "component_m1_fp64", "corvq_univ_fp64"),
                "span_safe_over_gcc15_omp_qsim_f3": summarize_group(pm64, t, lambda c: cohort_of(c) == "public", "qsim_omp_f3_fp64", "corvq_span_safe_fp64"),
            },
            "constructed_9": {
                "span_safe_over_m1": summarize_group(pm64, t, lambda c: cohort_of(c) == "constructed", "component_m1_fp64", "corvq_span_safe_fp64"),
                "univ21_over_m1": summarize_group(pm64, t, lambda c: cohort_of(c) == "constructed", "component_m1_fp64", "corvq_univ_fp64"),
                "span_safe_over_gcc15_omp_qsim_f3": summarize_group(pm64, t, lambda c: cohort_of(c) == "constructed", "qsim_omp_f3_fp64", "corvq_span_safe_fp64"),
            },
        }

    summary = {
        "boot_id": o32[0]["boot_id"],
        "vlen_bits": o32[0]["vlen_bits"],
        "total_rv2_observations": len(o32) + len(o64),
        "total_rv2_admissions": len(a32) + len(a64),
        "prep_and_build": {**prep_sum, **bld_sum},
        "numerical_accuracy": {
            "fp32_worst_abs_error": max(max(a["error"] for a in a32), max(r["error"] for r in o32)),
            "fp64_worst_abs_error": max(max(a["error"] for a in a64), max(r["error"] for r in o64)),
        },
        "measured_lpddr4x_roofline": roof32,
        "sham_controls_fp32_by_threads": sham_by_t32,
        "sham_controls_fp64_by_threads": sham_by_t64,
        "fp32_speedups_by_threads": fp32_threads,
        "fp64_speedups_by_threads": fp64_threads,
    }
    return summary


def strip_per_case(d):
    out = {}
    for t, td in d.items():
        out[t] = {}
        for coh, cd in td.items():
            out[t][coh] = {}
            for k, v in cd.items():
                out[t][coh][k] = {
                    "gmean_speedup": round(v["gmean_speedup"], 4),
                    "ci95": [round(x, 4) for x in v["ci95"]],
                    "min_speedup": round(v["min_speedup"], 4),
                    "max_speedup": round(v["max_speedup"], 4),
                    "wins": f"{v['wins_gt_1']}/{v['count']}",
                    "gmean_instret_ratio": round(v["gmean_instret_ratio"], 4) if v["gmean_instret_ratio"] else None,
                }
    return out


def headline(s):
    return {
        "boot_id": s["boot_id"],
        "vlen_bits": s["vlen_bits"],
        "total_rv2_observations": s["total_rv2_observations"],
        "total_rv2_admissions": s["total_rv2_admissions"],
        "numerical_accuracy": s["numerical_accuracy"],
        "measured_lpddr4x_roofline": s["measured_lpddr4x_roofline"],
        "sham_controls_fp32": {k: {"pass": v["pass"], "pass_pct": round(v["pass_pct"], 2), "range": [round(x, 4) for x in v["range"]]} for k, v in s["sham_controls_fp32_by_threads"].items()},
        "sham_controls_fp64": {k: {"pass": v["pass"], "pass_pct": round(v["pass_pct"], 2), "range": [round(x, 4) for x in v["range"]]} for k, v in s["sham_controls_fp64_by_threads"].items()},
        "fp32_by_threads": strip_per_case(s["fp32_speedups_by_threads"]),
        "fp64_by_threads": strip_per_case(s["fp64_speedups_by_threads"]),
    }


if __name__ == "__main__":
    print(json.dumps(analyze(), indent=2))
