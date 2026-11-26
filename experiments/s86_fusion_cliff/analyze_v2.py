"""Analyze S86-v2 (Two-Stage CoRVQ-Fuser + 64-partition CoRVQ-Univ4Q at F = 4)
across live OrangePi RV2 (VLEN=256, 1T & 4T) and Canaan K230 (VLEN=128, 1T)."""
import json
import math
import pathlib
import random
from collections import defaultdict

V2 = pathlib.Path(__file__).resolve().parent
BLD = V2 / "build"
RES = V2 / "results"


def gmean(vals):
    vals = list(vals)
    return math.exp(sum(math.log(v) for v in vals) / len(vals))


def bootstrap_ci(vals, reps=5000, seed=20261122):
    vals = list(vals)
    if len(vals) <= 1:
        return [vals[0], vals[0]]
    rng = random.Random(seed)
    n = len(vals)
    samples = sorted(gmean(vals[rng.randrange(n)] for _ in range(n)) for _ in range(reps))
    return [samples[int(0.025 * reps)], samples[int(0.975 * reps)]]


def cohort_of(cid):
    if cid.startswith("unseen_fsim"):
        return "unseen_fsim"
    if cid.startswith("unseen_rxy"):
        return "unseen_rxy"
    if "-s20260921" in cid or "--20260921" in cid:
        return "constructed"
    return "public"


def parse_board(raw_path):
    metas, adms, obs = {}, [], []
    for line in raw_path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        r = json.loads(line)
        sc = r.get("schema")
        if sc == "s86-case-meta":
            metas[r["id"]] = r
        elif sc == "s86-admission":
            adms.append(r)
        elif sc == "s86-obs":
            obs.append(r)

    by_blk = defaultdict(dict)
    n_map = {}
    for r in obs:
        key = (r["threads"], r["id"], r["pair"], r["left"], r["right"])
        n_map[key] = r["n"]
        by_blk[(key, r["block"])][r["position"]] = r

    by_cp = defaultdict(list)
    for (key, blk), pm in sorted(by_blk.items()):
        assert len(pm) == 4
        a0, b1, b2, a3 = pm[0], pm[1], pm[2], pm[3]
        l_ex = math.sqrt(a0["execute_ns"] * a3["execute_ns"])
        r_ex = math.sqrt(b1["execute_ns"] * b2["execute_ns"])
        l_in = math.sqrt(a0["instret"] * a3["instret"]) if a0["instret"] > 0 else 0.0
        r_in = math.sqrt(b1["instret"] * b2["instret"]) if b1["instret"] > 0 else 0.0
        by_cp[key].append({
            "rat_exec": l_ex / r_ex,
            "l_ms": l_ex * 1e-6,
            "r_ms": r_ex * 1e-6,
            "rat_ins": (l_in / r_in) if r_in > 0 else None,
            "max_err": max(a0["error"], b1["error"], b2["error"], a3["error"]),
        })

    pm_out = {}
    for key, blks in by_cp.items():
        has_ins = all(x["rat_ins"] is not None for x in blks)
        pm_out[key] = {
            "n": n_map[key],
            "gm_speedup": gmean(x["rat_exec"] for x in blks),
            "left_ms": gmean(x["l_ms"] for x in blks),
            "right_ms": gmean(x["r_ms"] for x in blks),
            "gm_instret_ratio": gmean(x["rat_ins"] for x in blks) if has_ins else None,
            "max_err": max(x["max_err"] for x in blks),
        }

    threads_seen = sorted({t for (t, _, _, _, _) in pm_out})
    board_out = {
        "boot_id": next(iter(metas.values()))["boot_id"],
        "vlen_bits": next(iter(metas.values()))["vlen_bits"],
        "admissions": len(adms),
        "observations": len(obs),
        "worst_error": max(max(a["error"] for a in adms), max(r["error"] for r in obs)),
        "static_fuser_decomposition": {
            cname: {
                "f3_ops": sum(m["f3_ops"] for cid, m in metas.items() if cpred(cid)),
                "f4_blind_ops": sum(m["f4_blind_ops"] for cid, m in metas.items() if cpred(cid)),
                "f4_blind_h4_wide": sum(m["f4_blind_h4_wide"] for cid, m in metas.items() if cpred(cid)),
                "f4_blind_h4_fallback": sum(m["f4_blind_h4_fallback"] for cid, m in metas.items() if cpred(cid)),
                "f4_fuser_ops": sum(m["f4_fuser_ops"] for cid, m in metas.items() if cpred(cid)),
                "f4_fuser_h4_wide": sum(m["f4_fuser_h4_wide"] for cid, m in metas.items() if cpred(cid)),
                "f4_fuser_merges": sum(m["f4_fuser_h4_split"] for cid, m in metas.items() if cpred(cid)),
                "f4_fuser_h4_fallback": sum(m["f4_fuser_h4_fallback"] for cid, m in metas.items() if cpred(cid)),
                "gmean_fuser_total_ms": gmean(max(1, m["f4_fuser_fuse_ns"]) * 1e-6 for cid, m in metas.items() if cpred(cid)),
            }
            for cname, cpred in [
                ("public_14", lambda c: cohort_of(c) == "public"),
                ("constructed_9", lambda c: cohort_of(c) == "constructed"),
                ("unseen_6", lambda c: cohort_of(c) in ("unseen_fsim", "unseen_rxy")),
                ("all_29", lambda c: True),
            ]
        },
        "per_case_meta": metas,
        "by_threads": {},
    }

    for t in threads_seen:
        shams = [m["gm_speedup"] for (th, cid, _, l, r), m in pm_out.items() if th == t and r == "corvq_f3_sham"]
        sham_pass = sum(1 for v in shams if abs(math.log(v)) <= 0.02)
        t_dict = {"sham_pass": f"{sham_pass}/{len(shams)}", "sham_range": [min(shams), max(shams)]}
        for cname, cpred in [
            ("public_14", lambda c: cohort_of(c) == "public"),
            ("constructed_9", lambda c: cohort_of(c) == "constructed"),
            ("unseen_6", lambda c: cohort_of(c) in ("unseen_fsim", "unseen_rxy")),
            ("unseen_fsim_3", lambda c: cohort_of(c) == "unseen_fsim"),
            ("all_29", lambda c: True),
        ]:
            r_b2f = [(cid, m) for (th, cid, _, l, r), m in sorted(pm_out.items()) if th == t and cpred(cid) and l == "corvq_f4_blind" and r == "corvq_f4_fuser"]
            r_32f = [(cid, m) for (th, cid, _, l, r), m in sorted(pm_out.items()) if th == t and cpred(cid) and l == "corvq_f3" and r == "corvq_f4_fuser"]
            b_map = {cid: m for cid, m in r_b2f}
            f3_map = {cid: m for cid, m in r_32f}
            blind_over_f3 = [b_map[cid]["left_ms"] / f3_map[cid]["left_ms"] for cid, _ in r_32f]
            t_dict[cname] = {
                "fuser_speedup_over_blind_f4": {
                    "gmean": gmean(m["gm_speedup"] for _, m in r_b2f),
                    "ci95": bootstrap_ci([m["gm_speedup"] for _, m in r_b2f]),
                    "min": min(m["gm_speedup"] for _, m in r_b2f),
                    "max": max(m["gm_speedup"] for _, m in r_b2f),
                    "gmean_instret_ratio": gmean([m["gm_instret_ratio"] for _, m in r_b2f if m["gm_instret_ratio"] is not None]) if any(m["gm_instret_ratio"] for _, m in r_b2f) else None,
                },
                "fuser_f4_speedup_over_f3": {
                    "gmean": gmean(m["gm_speedup"] for _, m in r_32f),
                    "ci95": bootstrap_ci([m["gm_speedup"] for _, m in r_32f]),
                    "min": min(m["gm_speedup"] for _, m in r_32f),
                    "max": max(m["gm_speedup"] for _, m in r_32f),
                    "gmean_instret_ratio": gmean([m["gm_instret_ratio"] for _, m in r_32f if m["gm_instret_ratio"] is not None]) if any(m["gm_instret_ratio"] for _, m in r_32f) else None,
                    "strict_wins_gt_102": sum(1 for _, m in r_32f if m["gm_speedup"] > 1.02),
                },
                "blind_f4_slowdown_vs_f3_gmean": gmean(blind_over_f3),
                "gmean_latency_ms": {
                    "f3": gmean(m["left_ms"] for _, m in r_32f),
                    "f4_blind": gmean(m["left_ms"] for _, m in r_b2f),
                    "f4_fuser": gmean(m["right_ms"] for _, m in r_32f),
                },
                "per_case": {
                    cid: {
                        "f3_ms": f3_map[cid]["left_ms"],
                        "f4_blind_ms": b_map[cid]["left_ms"],
                        "f4_fuser_ms": f3_map[cid]["right_ms"],
                        "fuser_over_blind_f4": b_map[cid]["gm_speedup"],
                        "fuser_over_f3": f3_map[cid]["gm_speedup"],
                        "f3_ops": metas[cid]["f3_ops"],
                        "f4_blind_ops": metas[cid]["f4_blind_ops"],
                        "f4_fuser_ops": metas[cid]["f4_fuser_ops"],
                        "h4_wide": metas[cid]["f4_fuser_h4_wide"],
                    }
                    for cid, _ in r_32f
                },
            }
        board_out["by_threads"][f"{t}T"] = t_dict
    return board_out


def main():
    bld = json.loads((BLD / "BUILD_V2_SUMMARY.json").read_text())
    out = {"build_info": bld}
    rv2_raw = RES / "rv2_s86_v2_fp32_measure/raw.jsonl"
    k230_raw = RES / "k230_s86_v2_fp32_measure/raw.jsonl"
    if rv2_raw.exists():
        out["rv2_vlen256"] = parse_board(rv2_raw)
    if k230_raw.exists():
        out["k230_vlen128"] = parse_board(k230_raw)
    (RES / "S86_V2_SUMMARY.json").write_text(json.dumps(out, indent=2) + "\n")
    for bname in ["rv2_vlen256", "k230_vlen128"]:
        if bname not in out:
            continue
        bdata = out[bname]
        print(f"=== {bname} (boot={bdata['boot_id'][:8]}, VLEN={bdata['vlen_bits']}, obs={bdata['observations']}, err={bdata['worst_error']:.2e}) ===")
        sd = bdata["static_fuser_decomposition"]["public_14"]
        print(f"  Public-14 ops: F3={sd['f3_ops']} | F4_blind={sd['f4_blind_ops']} (fb={sd['f4_blind_h4_fallback']}) | CoRVQ-Fuser={sd['f4_fuser_ops']} (wide_h4={sd['f4_fuser_h4_wide']}, fb={sd['f4_fuser_h4_fallback']})")
        for th, td in bdata["by_threads"].items():
            for cn in ["public_14", "constructed_9", "unseen_fsim_3"]:
                d = td[cn]
                print(f"  [{th} {cn:13s}] F3={d['gmean_latency_ms']['f3']:.3f}ms, F4_blind={d['gmean_latency_ms']['f4_blind']:.3f}ms, F4_fuser={d['gmean_latency_ms']['f4_fuser']:.3f}ms => {d['fuser_speedup_over_blind_f4']['gmean']:.2f}x vs blind F4 | {d['fuser_f4_speedup_over_f3']['gmean']:.4f}x vs F3 (max={d['fuser_f4_speedup_over_f3']['max']:.3f}x)")


if __name__ == "__main__":
    main()
