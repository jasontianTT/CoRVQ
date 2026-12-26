"""Compare fusion policies using paired ABBA timings and per-circuit preparation costs."""
import json
import math
import pathlib
import sys
from collections import defaultdict

HERE = pathlib.Path(__file__).resolve().parent
ART_ROOT = HERE.parents[1]
RES = ART_ROOT / "results"


def cohort_of(cid):
    if cid.startswith("unseen_fsim"):
        return "Unseen-fSim"
    if cid.startswith("unseen_rxy"):
        return "Unseen-rxy"
    if any(cid.startswith(p) for p in ("grid_", "random_3_", "random_pair_")):
        return "Constructed-9"
    return "Public-14"


def gm(xs):
    return math.exp(sum(math.log(x) for x in xs) / len(xs))


def analyze_jsonl(path: pathlib.Path, label: str):
    width, threads_list = {"k230_vlen128": (128, (1,)), "rv2_vlen256": (256, (1, 4))}[label]
    records = [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines() if line.strip()]
    n = len(threads_list)
    if not records or records[-1] != {"schema": "s98a-summary", "vlen_bits": width, "cases": 29,
                                      "admissions": 145 * n, "observations": 3480 * n, "correct": True}:
        raise ValueError(f"{label}: missing or inconsistent fusion summary")
    rows = records[:-1]
    metas = [r for r in rows if r["schema"] == "s98a-policy-meta"]
    adms = [r for r in rows if r["schema"] == "s98a-admission"]
    obs = [r for r in rows if r["schema"] == "s98a-obs"]
    if (len(rows), len(metas), len(adms), len(obs)) != (145 + 3625 * n, 145, 145 * n, 3480 * n):
        raise ValueError(f"{label}: unexpected fusion record counts")
    if len({r["boot_id"] for r in rows}) != 1 or any(r["vlen_bits"] != width for r in rows):
        raise ValueError(f"{label}: inconsistent boot or vector length")

    # The sham reuses the baseline plan. Only the other four pairs need new plans.
    pairs = ("f3_sham", "f4_no_gate", "f4_nnz64", "f4_nnz32", "f4_k4")
    meta_map = {(m["id"], m["policy"]): m for m in metas}
    circuits = {m["id"] for m in metas}
    plans = {(c, p) for c in circuits for p in ("f3", *pairs[1:])}
    if len(circuits) != 29 or set(meta_map) != plans:
        raise ValueError(f"{label}: expected five plans for each of 29 circuits")
    if {(a["id"], a["policy"], a["threads"]) for a in adms} != {
            (c, p, t) for c, p in plans for t in threads_list} or not all(a["correct"] is True for a in adms):
        raise ValueError(f"{label}: missing, duplicate or failed admission")
    seen = set()
    for o in obs:
        key = (o["id"], o["threads"], o["pair"], o["block"], o["position"])
        if (key in seen or o["id"] not in circuits or o["threads"] not in threads_list
                or o["block"] not in range(6) or o["position"] not in range(4)
                or o["pair"] not in range(5) or o["right"] != pairs[o["pair"]] or o["left"] != "f3"
                or o["mode"] != ("f3" if o["position"] in (0, 3) else o["right"])
                or o["correct"] is not True or not 0 < o["execute_ns"] < math.inf):
            raise ValueError(f"{label}: invalid or duplicate ABBA observation {key}")
        seen.add(key)

    print(f"\n==================== {label} ({path.name}) ====================")
    print(f"Records: metas={len(metas)}, admissions={len(adms)} (all passed={all(a['correct'] for a in adms)}), obs={len(obs)}")
    print(f"Measured FP32 vs unfused FP32 ref ({len(adms)} checks): "
          f"max_abs={max(a['max_abs_f32'] for a in adms):.3e}, "
          f"max_l2={max(a['l2_err_f32'] for a in adms):.3e}, "
          f"max_norm_drift={max(a['norm_drift'] for a in adms):.3e}, "
          f"max_infid={max(a['infidelity_f32'] for a in adms):.3e}")
    f64 = [a for a in adms if a["have_ref64"]]
    if f64:
        print(f"Measured FP32 vs unfused FP64 ref ({len(f64)} checks): "
              f"max_abs={max(a['max_abs_f64'] for a in f64):.3e}, "
              f"max_l2={max(a['l2_err_f64'] for a in f64):.3e}, "
              f"max_infid={max(a['infidelity_f64'] for a in f64):.3e}")

    out = {"label": label, "by_threads": {}, "fidelity": {
        "checks_f32": len(adms),
        "all_correct": all(a["correct"] for a in adms),
        "max_abs_f32": max(a["max_abs_f32"] for a in adms),
        "max_l2_f32": max(a["l2_err_f32"] for a in adms),
        "max_norm_drift": max(a["norm_drift"] for a in adms),
        "max_infidelity_f32": max(a["infidelity_f32"] for a in adms),
        "checks_f64": len(f64),
        "max_abs_f64": max((a["max_abs_f64"] for a in f64), default=None),
        "max_l2_f64": max((a["l2_err_f64"] for a in f64), default=None),
        "max_infidelity_f64": max((a["infidelity_f64"] for a in f64), default=None),
    }}

    for thr in threads_list:
        by_cpb = defaultdict(lambda: [None] * 4)
        by_cpb_ins = defaultdict(lambda: [None] * 4)
        exec_by_cm = defaultdict(list)
        ins_by_cm = defaultdict(list)
        for o in obs:
            if o["threads"] != thr:
                continue
            by_cpb[(o["id"], o["right"], o["block"])][o["position"]] = o["execute_ns"]
            by_cpb_ins[(o["id"], o["right"], o["block"])][o["position"]] = o["instret"]
            exec_by_cm[(o["id"], o["mode"])].append(o["execute_ns"])
            if o["instret"] > 0:
                ins_by_cm[(o["id"], o["mode"])].append(o["instret"])

        ratios_cp = defaultdict(list)
        ins_ratios_cp = defaultdict(list)
        for (cid, pol, b), vals in by_cpb.items():
            ratios_cp[(cid, pol)].append(math.sqrt((vals[0] * vals[3]) / (vals[1] * vals[2])))
            iv = by_cpb_ins[(cid, pol, b)]
            if all(v and v > 0 for v in iv):
                ins_ratios_cp[(cid, pol)].append(math.sqrt((iv[0] * iv[3]) / (iv[1] * iv[2])))

        cids_all = sorted({m["id"] for m in metas})
        print(f"\n--- Threads = {thr}T (29 circuits, shared stage-1 F=3 inputs) ---")
        thr_res = {"policies": {}, "per_circuit": {}}

        for pol in ("f3", "f3_sham", "f4_no_gate", "f4_nnz64", "f4_nnz32", "f4_k4"):
            if pol == "f3":
                tot_ops = sum(meta_map[(c, "f3")]["ops"] for c in cids_all)
                prep_gms = gm([meta_map[(c, "f3")]["prep_total_ns"] / 1e6 for c in cids_all])
                exec_gms = gm([gm(exec_by_cm[(c, "f3")]) / 1e6 for c in cids_all])
                print(f"  {'f3 (base)':11s} | ops={tot_ops:4d} wide=  0 fb=  0 | prep_GM={prep_gms:5.2f}ms exec_GM={exec_gms:6.2f}ms")
                thr_res["policies"]["f3"] = {"ops": tot_ops, "wide": 0, "fb": 0, "prep_gm_ms": round(prep_gms, 3), "exec_gm_ms": round(exec_gms, 3)}
                continue
            tot_ops = sum(meta_map[(c, pol)]["ops"] for c in cids_all) if pol != "f3_sham" else 0
            tot_w = sum(meta_map[(c, pol)]["h4_wide"] for c in cids_all) if pol != "f3_sham" else 0
            tot_fb = sum(meta_map[(c, pol)]["h4_fallback"] for c in cids_all) if pol != "f3_sham" else 0
            prep_gm = gm([meta_map[(c, pol)]["prep_total_ns"] / 1e6 for c in cids_all]) if pol != "f3_sham" else 0.0
            exec_gm = gm([gm(exec_by_cm[(c, pol)]) / 1e6 for c in cids_all])
            all_r = [gm(ratios_cp[(c, pol)]) for c in cids_all]
            all_ir = [gm(ins_ratios_cp[(c, pol)]) for c in cids_all if ins_ratios_cp[(c, pol)]]
            coh_res = {}
            coh_strs = []
            for coh in ("Public-14", "Constructed-9", "Unseen-fSim", "Unseen-rxy"):
                sub = [c for c in cids_all if cohort_of(c) == coh]
                sr = [gm(ratios_cp[(c, pol)]) for c in sub]
                coh_res[coh] = round(gm(sr), 4)
                coh_strs.append(f"{coh}={gm(sr):.3f}x")
            # E2E N=1 (prep + exec) speedup over f3.
            if pol != "f3_sham":
                e2e1 = [((meta_map[(c, "f3")]["prep_total_ns"] + gm(exec_by_cm[(c, "f3")])) /
                         (meta_map[(c, pol)]["prep_total_ns"] + gm(exec_by_cm[(c, pol)]))) for c in cids_all]
                e2e1_gm = gm(e2e1)
            else:
                e2e1_gm = 1.0
            print(f"  {pol:11s} | ops={tot_ops:4d} wide={tot_w:3d} fb={tot_fb:3d} | prep={prep_gm:5.2f}ms exec={exec_gm:6.2f}ms | "
                  f"All29={gm(all_r):.3f}x (E2E@1={e2e1_gm:.3f}x, inst={gm(all_ir):.2f}x) | " + " ".join(coh_strs))
            thr_res["policies"][pol] = {
                "ops": tot_ops, "wide": tot_w, "fb": tot_fb,
                "prep_gm_ms": round(prep_gm, 3), "exec_gm_ms": round(exec_gm, 3),
                "all29_exec_gm": round(gm(all_r), 4),
                "all29_e2e1_gm": round(e2e1_gm, 4),
                "all29_instret_gm": round(gm(all_ir), 4) if all_ir else None,
                "min_ratio": round(min(all_r), 4), "max_ratio": round(max(all_r), 4),
                "by_cohort": coh_res,
            }

        # Exact per-circuit same-batch amortization (F=3 vs CoRVQ-Fuser k<=4) and best execution policy.
        print(f"\n  Per-circuit same-batch amortization (F=3 vs f4_k4) & policy wins ({thr}T):")
        wins = defaultdict(int)
        for c in cids_all:
            p3 = meta_map[(c, "f3")]["prep_total_ns"] / 1e6
            t3 = gm(exec_by_cm[(c, "f3")]) / 1e6
            p4 = meta_map[(c, "f4_k4")]["prep_total_ns"] / 1e6
            t4 = gm(exec_by_cm[(c, "f4_k4")]) / 1e6
            sp_k4 = gm(ratios_cp[(c, "f4_k4")])
            sp_ng = gm(ratios_cp[(c, "f4_no_gate")])
            sp_64 = gm(ratios_cp[(c, "f4_nnz64")])
            sp_32 = gm(ratios_cp[(c, "f4_nnz32")])
            best_pol, best_sp = max([("f3", 1.0), ("f4_no_gate", sp_ng), ("f4_nnz64", sp_64), ("f4_nnz32", sp_32), ("f4_k4", sp_k4)], key=lambda x: x[1])
            wins[best_pol] += 1
            if t4 < t3:
                if p4 <= p3:
                    n_star, n_int = 0.0, 1
                else:
                    n_star = (p4 - p3) / (t3 - t4)
                    n_int = max(1, int(math.floor(n_star)) + 1)
            else:
                n_star, n_int = None, None
            e2e = {N: round((p3 + N * t3) / (p4 + N * t4), 4) for N in (1, 10, 100, 1000)}
            thr_res["per_circuit"][c] = {
                "cohort": cohort_of(c),
                "f3_ops": meta_map[(c, "f3")]["ops"], "k4_ops": meta_map[(c, "f4_k4")]["ops"],
                "p3_ms": round(p3, 3), "t3_ms": round(t3, 3),
                "p4_ms": round(p4, 3), "t4_ms": round(t4, 3),
                "sp_no_gate": round(sp_ng, 4), "sp_nnz64": round(sp_64, 4),
                "sp_nnz32": round(sp_32, 4), "sp_k4": round(sp_k4, 4),
                "n_star_cont": round(n_star, 2) if n_star is not None else None,
                "n_star_int": n_int, "e2e_ratio": e2e,
                "best_exec_policy": best_pol,
            }
            if any(k in c for k in ("qft_n18", "multiplier_n15", "vqe_uccsd", "unseen_fsim_hubbard_n18", "grid_rotation_cz-n20", "qaoa_p4-n20", "qram_n20", "gcm_n13")):
                ns_s = f"{n_int}" if n_int is not None else "never"
                print(f"    {c[:34]:34s} | P3={p3:6.2f} P4={p4:6.2f} | t3={t3:7.2f} t4={t4:7.2f} | "
                      f"noG={sp_ng:.2f}x n64={sp_64:.2f}x n32={sp_32:.2f}x k4={sp_k4:.2f}x | N*={ns_s:>5s} | E2E@1={e2e[1]:.2f}x @10={e2e[10]:.2f}x @100={e2e[100]:.2f}x")
        print(f"  Best-execution policy counts (29 circuits): {dict(wins)}")
        thr_res["best_policy_counts"] = dict(wins)
        out["by_threads"][f"{thr}T"] = thr_res
    return out


def main():
    summary = {}
    for board, label in (("k230", "k230_vlen128"), ("rv2", "rv2_vlen256")):
        summary[label] = analyze_jsonl(RES / f"raw/{board}_s98a_live_fuser5.jsonl", label)
    if summary["k230_vlen128"]["by_threads"]["1T"]["per_circuit"].keys() != (
            summary["rv2_vlen256"]["by_threads"]["1T"]["per_circuit"].keys()):
        raise ValueError("Fusion circuit IDs differ between boards")
    archived = RES / "S98A_fuser5_summary.json"
    if "--write" in sys.argv:
        archived.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
        print(f"\nWrote {archived}")
    else:
        ref = json.loads(archived.read_text(encoding="utf-8"))
        if ref != json.loads(json.dumps(summary)):
            raise ValueError(f"Recomputed results differ from {archived.name}")
        print(f"Matched {archived.name}")


if __name__ == "__main__":
    main()
