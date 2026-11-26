"""Analyze Campaign S84:
- S84-A: FP64 double-precision (SEW=64) accuracy, gate probes, and 23-circuit speedups on live K230
- S84-B: 21-partition universal library (CoRVQ-Univ) .text size, 100% zero-compile hit rate, and speedups on 23 seen + 6 unseen fSim/rxy_cp circuits
- S84-C: Mainstream open-source Google qsim (GCC 15 -O3 -march=rv64gcv, F=3 & unfused F=1) comparison on live K230
- S84-D: VLEN-parametric CoRVQ-Span-Safe across VLEN = 128, 256, 512 in QEMU RVV 1.0
"""
import json
import math
import pathlib
import random
from collections import defaultdict

ROOT = pathlib.Path(__file__).resolve().parents[1]
BLD = ROOT / "build"
RES = ROOT / "results"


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
    samples = []
    for _ in range(reps):
        draw = [vals[rng.randrange(n)] for _ in range(n)]
        samples.append(gmean(draw))
    samples.sort()
    return [samples[int(0.025 * reps)], samples[int(0.975 * reps)]]


def parse_jsonl(path):
    metas, adms, obs = [], [], []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        r = json.loads(line)
        sc = r.get("schema")
        if sc == "s84-case-meta":
            metas.append(r)
        elif sc == "s84-admission":
            adms.append(r)
        elif sc == "s84-obs":
            obs.append(r)
    return metas, adms, obs


def compute_pair_metrics(obs_rows):
    by_blk = defaultdict(dict)
    meta = {}
    for r in obs_rows:
        key = (r["id"], r["pair"], r["left"], r["right"])
        meta[key] = r["n"]
        by_blk[(key, r["block"])][r["position"]] = r

    by_case_pair = defaultdict(list)
    for (key, blk), pos_map in sorted(by_blk.items()):
        assert len(pos_map) == 4
        a0, b1, b2, a3 = pos_map[0], pos_map[1], pos_map[2], pos_map[3]
        rat_exec = math.sqrt((a0["execute_ns"] * a3["execute_ns"]) / (b1["execute_ns"] * b2["execute_ns"]))
        l_exec = math.sqrt(a0["execute_ns"] * a3["execute_ns"])
        r_exec = math.sqrt(b1["execute_ns"] * b2["execute_ns"])
        l_cyc = math.sqrt(a0["cycles"] * a3["cycles"]) if a0["cycles"] > 0 else 0.0
        r_cyc = math.sqrt(b1["cycles"] * b2["cycles"]) if b1["cycles"] > 0 else 0.0
        l_ins = math.sqrt(a0["instret"] * a3["instret"]) if a0["instret"] > 0 else 0.0
        r_ins = math.sqrt(b1["instret"] * b2["instret"]) if b1["instret"] > 0 else 0.0
        rat_cyc = (l_cyc / r_cyc) if r_cyc > 0 else 0.0
        rat_ins = (l_ins / r_ins) if r_ins > 0 else 0.0
        by_case_pair[key].append({
            "rat_exec": rat_exec,
            "rat_cyc": rat_cyc,
            "rat_ins": rat_ins,
            "l_exec_ns": l_exec,
            "r_exec_ns": r_exec,
            "l_cyc": l_cyc,
            "r_cyc": r_cyc,
            "l_ins": l_ins,
            "r_ins": r_ins,
            "max_err": max(a0["error"], b1["error"], b2["error"], a3["error"]),
        })

    out = {}
    for key, blks in by_case_pair.items():
        has_csr = all(x["r_ins"] > 0 for x in blks)
        out[key] = {
            "n": meta[key],
            "gm_exec": gmean(x["rat_exec"] for x in blks),
            "med_exec": median([x["rat_exec"] for x in blks]),
            "gm_cyc": gmean(x["rat_cyc"] for x in blks) if has_csr else None,
            "gm_ins": gmean(x["rat_ins"] for x in blks) if has_csr else None,
            "l_exec_ms": gmean(x["l_exec_ns"] for x in blks) * 1e-6,
            "r_exec_ms": gmean(x["r_exec_ns"] for x in blks) * 1e-6,
            "l_cyc": gmean(x["l_cyc"] for x in blks) if has_csr else None,
            "r_cyc": gmean(x["r_cyc"] for x in blks) if has_csr else None,
            "l_ins": gmean(x["l_ins"] for x in blks) if has_csr else None,
            "r_ins": gmean(x["r_ins"] for x in blks) if has_csr else None,
            "l_cpi": gmean(x["l_cyc"] / x["l_ins"] for x in blks) if has_csr else None,
            "r_cpi": gmean(x["r_cyc"] / x["r_ins"] for x in blks) if has_csr else None,
            "max_err": max(x["max_err"] for x in blks),
        }
    return out


def cohort_of(cid):
    if cid.startswith("gate_") or cid.startswith("vgate_"):
        return "gate_probe"
    if cid.startswith("unseen_fsim"):
        return "unseen_fsim"
    if cid.startswith("unseen_rxy"):
        return "unseen_rxy"
    if "-s20260921" in cid or "--20260921" in cid:
        return "constructed"
    return "public"


def summarize_pair_group(pm, cohort_filter, left_mode, right_mode, use_median=False):
    rows = [
        (cid, m) for (cid, pid, l, r), m in sorted(pm.items())
        if cohort_filter(cid) and l == left_mode and r == right_mode
    ]
    assert rows, f"No rows for {left_mode} vs {right_mode}"
    key_field = "med_exec" if use_median else "gm_exec"
    vals = [m[key_field] for _, m in rows]
    ins_vals = [m["gm_ins"] for _, m in rows if m["gm_ins"] is not None]
    cyc_vals = [m["gm_cyc"] for _, m in rows if m["gm_cyc"] is not None]
    return {
        "count": len(rows),
        "gmean_speedup": gmean(vals),
        "ci95": bootstrap_ci(vals),
        "min_speedup": min(vals),
        "max_speedup": max(vals),
        "wins_gt_1": sum(1 for v in vals if v > 1.0),
        "gmean_instret_ratio": gmean(ins_vals) if ins_vals else None,
        "gmean_cycle_ratio": gmean(cyc_vals) if cyc_vals else None,
        "per_case": {
            cid: {
                "n": m["n"],
                "speedup": m[key_field],
                "left_ms": m["l_exec_ms"],
                "right_ms": m["r_exec_ms"],
                "instret_ratio": m["gm_ins"],
                "left_cpi": m["l_cpi"],
                "right_cpi": m["r_cpi"],
                "max_err": m["max_err"],
            }
            for cid, m in rows
        },
    }


def analyze_multi_vlen():
    out = {}
    for prec in ["fp32", "fp64"]:
        prec_map = {}
        for vlen in [128, 256, 512]:
            p = RES / f"qemu_vlen{vlen}_plan_vlen_{prec}.jsonl"
            metas, adms, _ = parse_jsonl(p)
            vloops_by_mode = defaultdict(int)
            unit_share_by_mode = defaultdict(int)
            instret_by_case_mode = defaultdict(dict)
            gate_vloops = {}
            for a in adms:
                tot = a["indexed_vloops"] + a["unit_vloops"]
                instret_by_case_mode[a["id"]][a["mode"]] = a.get("instret", 0)
                if cohort_of(a["id"]) in ("public", "constructed"):
                    vloops_by_mode[a["mode"]] += tot
                    unit_share_by_mode[a["mode"]] += a["unit_vloops"]
                elif cohort_of(a["id"]) == "gate_probe":
                    gate_vloops.setdefault(a["id"], {})[a["mode"]] = {
                        "indexed_vloops": a["indexed_vloops"],
                        "unit_vloops": a["unit_vloops"],
                        "total_vloops": tot,
                        "instret": a.get("instret", 0),
                    }
            m1_name = "component_m1_fp64" if prec == "fp64" else "component_m1"
            sp_name = "corvq_span_safe_fp64" if prec == "fp64" else "corvq_span_safe"
            vloop_ratios = {
                "m1_over_span_vloop_ratio_23_circuits": vloops_by_mode[m1_name] / max(1, vloops_by_mode[sp_name]),
                "span_unit_stride_share_pct_23_circuits": 100.0 * unit_share_by_mode[sp_name] / max(1, vloops_by_mode[sp_name]),
            }
            prec_map[str(vlen)] = {
                "admissions": len(adms),
                "worst_error": max(a["error"] for a in adms),
                "total_vloops_23_circuits": dict(vloops_by_mode),
                "unit_stride_vloops_23_circuits": dict(unit_share_by_mode),
                "gate_probe_vloops": gate_vloops,
                "vloop_scaling_metrics": vloop_ratios,
            }
        out[prec] = prec_map
    return out


def main():
    build_sum = json.loads((BLD / "BUILD_SUMMARY.json").read_text())

    # Parse K230 Suite 1 (FP32 Univ + Unseen + GCC15 qsim)
    m32, a32, o32 = parse_jsonl(RES / "boot1_fp32_univ_qsim_measure/raw.jsonl")
    pm32 = compute_pair_metrics(o32)

    # Parse K230 Suite 2 (FP64 All)
    m64, a64, o64 = parse_jsonl(RES / "boot1_fp64_all_measure/raw.jsonl")
    pm64 = compute_pair_metrics(o64)

    # Sham checks
    sham32 = [
        (cid, m["gm_exec"]) for (cid, _, l, r), m in pm32.items()
        if r.endswith("_sham")
    ]
    sham64 = [
        (cid, m["med_exec"] if cohort_of(cid) == "gate_probe" else m["gm_exec"])
        for (cid, _, l, r), m in pm64.items()
        if r.endswith("_sham")
    ]
    sham32_pass = sum(1 for _, v in sham32 if abs(math.log(v)) <= 0.02)
    sham64_pass = sum(1 for _, v in sham64 if abs(math.log(v)) <= 0.02)

    # Coverage / Fallback accounting
    cov_by_cohort32 = defaultdict(lambda: {"fused_ops": 0, "h3_disc_ops": 0, "exact_hits": 0, "univ_hits": 0, "univ_rescued": 0, "classify_ns": []})
    for m in m32:
        c = cohort_of(m["id"])
        d = cov_by_cohort32[c]
        d["fused_ops"] += m["fused_ops"]
        d["h3_disc_ops"] += m["h3_disc_ops"]
        d["exact_hits"] += m["exact_hits"]
        d["univ_hits"] += m["univ_hits"]
        d["univ_rescued"] += m["univ_rescued"]
        d["classify_ns"].append(m["classify_ns"])
    cov_summary32 = {
        k: {
            "fused_ops": v["fused_ops"],
            "h3_disc_ops": v["h3_disc_ops"],
            "exact_hits": v["exact_hits"],
            "exact_hit_pct_of_h3_disc": 100.0 * v["exact_hits"] / max(1, v["h3_disc_ops"]),
            "univ_hits": v["univ_hits"],
            "univ_hit_pct_of_h3_disc": 100.0 * v["univ_hits"] / max(1, v["h3_disc_ops"]),
            "univ_rescued": v["univ_rescued"],
            "gmean_classify_plus_perm_us": gmean(max(1, x) for x in v["classify_ns"]) * 1e-3,
        }
        for k, v in cov_by_cohort32.items()
    }

    cov_fp64 = {
        "fused_ops": sum(m["fused_ops"] for m in m64 if cohort_of(m["id"]) != "gate_probe"),
        "h3_disc_ops": sum(m["h3_disc_ops"] for m in m64 if cohort_of(m["id"]) != "gate_probe"),
        "exact_hits": sum(m["exact_hits"] for m in m64 if cohort_of(m["id"]) != "gate_probe"),
        "univ_hits": sum(m["univ_hits"] for m in m64 if cohort_of(m["id"]) != "gate_probe"),
        "univ_rescued_double_rounding": sum(m["univ_rescued"] for m in m64 if cohort_of(m["id"]) != "gate_probe"),
    }

    summary = {
        "boot_id": m32[0]["boot_id"],
        "total_k230_observations": len(o32) + len(o64),
        "total_k230_admissions": len(a32) + len(a64),
        "sham_controls": {
            "fp32_pass": f"{sham32_pass}/{len(sham32)}",
            "fp32_range": [min(v for _, v in sham32), max(v for _, v in sham32)],
            "fp64_pass": f"{sham64_pass}/{len(sham64)}",
            "fp64_range": [min(v for _, v in sham64), max(v for _, v in sham64)],
        },
        "numerical_accuracy": {
            "fp32_worst_abs_error": max(max(a["error"] for a in a32), max(r["error"] for r in o32)),
            "fp64_worst_abs_error": max(max(a["error"] for a in a64), max(r["error"] for r in o64)),
        },
        "code_size_bytes": build_sum["text_sizes"],
        "gcc15_qsim_autovec_rvv_mnemonics": build_sum["gcc15_qsim_rvv_mnemonic_counts"],
        "s84_b_universal_21_coverage_fp32": cov_summary32,
        "s84_b_universal_21_coverage_fp64": cov_fp64,
        "s84_b_and_c_fp32_k230_speedups": {
            "public_14": {
                "univ21_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "public", "component_m1", "corvq_univ"),
                "span_safe_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "public", "component_m1", "corvq_span_safe"),
                "span_safe_over_univ21": summarize_pair_group(pm32, lambda c: cohort_of(c) == "public", "corvq_univ", "corvq_span_safe"),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm32, lambda c: cohort_of(c) == "public", "qsim_basic_f3", "corvq_span_safe"),
                "span_safe_over_gcc15_qsim_unfused_f1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "public", "qsim_basic_f1", "corvq_span_safe"),
            },
            "constructed_9": {
                "univ21_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "constructed", "component_m1", "corvq_univ"),
                "span_safe_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "constructed", "component_m1", "corvq_span_safe"),
                "span_safe_over_univ21": summarize_pair_group(pm32, lambda c: cohort_of(c) == "constructed", "corvq_univ", "corvq_span_safe"),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm32, lambda c: cohort_of(c) == "constructed", "qsim_basic_f3", "corvq_span_safe"),
            },
            "unseen_fsim_hubbard_3": {
                "span_safe_over_frozen_137_only": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_fsim", "corvq_137_only", "corvq_span_safe"),
                "univ21_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_fsim", "component_m1", "corvq_univ"),
                "span_safe_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_fsim", "component_m1", "corvq_span_safe"),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_fsim", "qsim_basic_f3", "corvq_span_safe"),
            },
            "unseen_rxy_cp_3": {
                "span_safe_over_frozen_137_only": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_rxy", "corvq_137_only", "corvq_span_safe"),
                "univ21_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_rxy", "component_m1", "corvq_univ"),
                "span_safe_over_m1": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_rxy", "component_m1", "corvq_span_safe"),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm32, lambda c: cohort_of(c) == "unseen_rxy", "qsim_basic_f3", "corvq_span_safe"),
            },
        },
        "s84_a_fp64_k230_speedups": {
            "gate_probes_6": {
                "idx_wide_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "gate_probe", "component_m1_fp64", "corvq_idx_fp64", use_median=True),
                "span_safe_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "gate_probe", "component_m1_fp64", "corvq_span_safe_fp64", use_median=True),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm64, lambda c: cohort_of(c) == "gate_probe", "qsim_basic_f3_fp64", "corvq_span_safe_fp64", use_median=True),
            },
            "public_14": {
                "idx_wide_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "public", "component_m1_fp64", "corvq_idx_fp64"),
                "univ21_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "public", "component_m1_fp64", "corvq_univ_fp64"),
                "span_safe_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "public", "component_m1_fp64", "corvq_span_safe_fp64"),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm64, lambda c: cohort_of(c) == "public", "qsim_basic_f3_fp64", "corvq_span_safe_fp64"),
            },
            "constructed_9": {
                "idx_wide_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "constructed", "component_m1_fp64", "corvq_idx_fp64"),
                "univ21_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "constructed", "component_m1_fp64", "corvq_univ_fp64"),
                "span_safe_over_m1": summarize_pair_group(pm64, lambda c: cohort_of(c) == "constructed", "component_m1_fp64", "corvq_span_safe_fp64"),
                "span_safe_over_gcc15_qsim_f3": summarize_pair_group(pm64, lambda c: cohort_of(c) == "constructed", "qsim_basic_f3_fp64", "corvq_span_safe_fp64"),
            },
        },
        "s84_d_multi_vlen_qemu": analyze_multi_vlen(),
    }

    (RES / "S84_SUMMARY.json").write_text(json.dumps(summary, indent=2) + "\n")
    # Print compact digest
    digest = {
        "boot_id": summary["boot_id"],
        "total_k230_observations": summary["total_k230_observations"],
        "sham_controls": summary["sham_controls"],
        "numerical_accuracy": summary["numerical_accuracy"],
        "code_size_bytes": summary["code_size_bytes"],
        "fp32_public_univ21_vs_m1": summary["s84_b_and_c_fp32_k230_speedups"]["public_14"]["univ21_over_m1"]["gmean_speedup"],
        "fp32_public_span_safe_vs_m1": summary["s84_b_and_c_fp32_k230_speedups"]["public_14"]["span_safe_over_m1"]["gmean_speedup"],
        "fp32_public_span_safe_vs_qsim_f3": summary["s84_b_and_c_fp32_k230_speedups"]["public_14"]["span_safe_over_gcc15_qsim_f3"]["gmean_speedup"],
        "fp32_public_span_safe_vs_qsim_f1": summary["s84_b_and_c_fp32_k230_speedups"]["public_14"]["span_safe_over_gcc15_qsim_unfused_f1"]["gmean_speedup"],
        "fp32_unseen_fsim_span_safe_vs_frozen137": summary["s84_b_and_c_fp32_k230_speedups"]["unseen_fsim_hubbard_3"]["span_safe_over_frozen_137_only"]["gmean_speedup"],
        "fp32_unseen_fsim_span_safe_vs_m1": summary["s84_b_and_c_fp32_k230_speedups"]["unseen_fsim_hubbard_3"]["span_safe_over_m1"]["gmean_speedup"],
        "fp64_public_span_safe_vs_m1": summary["s84_a_fp64_k230_speedups"]["public_14"]["span_safe_over_m1"]["gmean_speedup"],
        "fp64_constructed_span_safe_vs_m1": summary["s84_a_fp64_k230_speedups"]["constructed_9"]["span_safe_over_m1"]["gmean_speedup"],
        "fp64_public_span_safe_vs_qsim_f3": summary["s84_a_fp64_k230_speedups"]["public_14"]["span_safe_over_gcc15_qsim_f3"]["gmean_speedup"],
    }
    print(json.dumps(digest, indent=2))


if __name__ == "__main__":
    main()
