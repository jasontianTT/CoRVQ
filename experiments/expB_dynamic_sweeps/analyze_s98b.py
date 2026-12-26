"""Analyze Campaign S98-B (100-Step Dynamic Parameter Sweep: B1 const vs B2 upstream CAST runtime vs B3 CoRVQ re-prepare vs B4 CoRVQ guarded cache)."""
import json
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
ART_ROOT = HERE.parents[1]
RES = ART_ROOT / "results"


def analyze_board(jsonl_path: pathlib.Path, host_compile: dict, brd_key: str, vlen_key: str):
    recs = [json.loads(l) for l in jsonl_path.read_text().splitlines() if l.strip()]
    b1_map = {r["workload"]: r for r in recs if r["schema"] == "s98b-b1-const"}
    steps_by_wk = {}
    for r in recs:
        if r["schema"] == "s98b-step":
            steps_by_wk.setdefault(r["workload"], []).append(r)
    sum_map = {r["workload"]: r for r in recs if r["schema"] == "s98b-workload-summary"}

    print(f"\n==================== {brd_key} ({vlen_key}) ====================")
    out = {}
    for wk in ("hubbard_fsim_n16", "maxcut_qaoa_n16"):
        hc = host_compile["workloads"][wk][vlen_key]
        b1 = b1_map[wk]
        sm = sum_map[wk]
        st = steps_by_wk[wk]
        n_steps = len(st)
        # B1: constant-folded step 0 exec+conv + conservative step-0 8c compile (and 5-step mean)
        b1_step_exec_ms = b1["exec_ns"] / 1e6
        b1_step_conv_ms = b1["conv_ns"] / 1e6
        b1_comp_step0_ms = hc["b1_const_step0_llvm_8c_ms"]
        b1_comp_mean_ms = hc["b1_const_5step_mean_llvm_8c_ms"]

        # B2: genuine upstream CAST c53ac13 compile-once runtime-coefficient RVV port
        b2_comp_once_llvm_ms = hc["b2_runtime_once_llvm_8c_ms"]
        b2_comp_once_tot_ms = hc["b2_runtime_once_total_8c_ms"]
        b2_step_fuse_ms = sm["b2_fuse_ms"] / n_steps
        b2_step_exec_ms = sm["b2_exec_ms"] / n_steps
        b2_step_conv_ms = sm["b2_conv_ms"] / n_steps
        b2_step_tot_ms = b2_step_fuse_ms + b2_step_exec_ms + b2_step_conv_ms

        # B3: CoRVQ compile-free full re-prepare (0 ms compile!)
        b3_step_fuse_ms = sm["b3_fuse_ms"] / n_steps
        b3_step_cls_ms = sm["b3_cls_ms"] / n_steps
        b3_step_exec_ms = sm["b3_exec_ms"] / n_steps
        b3_step_tot_ms = b3_step_fuse_ms + b3_step_cls_ms + b3_step_exec_ms

        # B4: CoRVQ structure-guarded plan cache (0 ms compile!)
        b4_step_fuse_ms = sm["b4_fuse_ms"] / n_steps
        b4_step_guard_ms = sm["b4_guard_ms"] / n_steps
        b4_step_exec_ms = sm["b4_exec_ms"] / n_steps
        b4_step_tot_ms = b4_step_fuse_ms + b4_step_guard_ms + b4_step_exec_ms

        # Separate continuous (steps 1..89) vs boundary (steps 90..99) cache hit rates!
        cont_steps = [r for r in st if r["step"] > 0 and r["boundary"] == 0]
        bnd_steps = [r for r in st if r["boundary"] == 1]
        cont_hits = sum(r["b4_hits"] for r in cont_steps)
        cont_tot = sum(r["b4_hits"] + r["b4_misses"] for r in cont_steps)
        bnd_misses = sum(r["b4_misses"] for r in bnd_steps)
        bnd_tot = sum(r["b4_hits"] + r["b4_misses"] for r in bnd_steps)

        # Cumulative end-to-end time at N = 1, 10, 50, 100 (actual measured sum for B2/B3/B4; B1 uses measured exec + step0 LLVM compile!)
        def cum_actual(steps_list, key_list, init_ms=0.0):
            return {N: round(init_ms + sum(sum(r[k] for k in key_list) for r in steps_list[:N]) / 1e6, 2) for N in (1, 10, 50, 100)}

        cum_b1_cons = {N: round(N * (b1_comp_step0_ms + b2_step_fuse_ms + b1_step_exec_ms + b1_step_conv_ms), 2) for N in (1, 10, 50, 100)}
        cum_b2_llvm = cum_actual(st, ("b2_fuse_ns", "b2_exec_ns", "b2_conv_ns"), b2_comp_once_llvm_ms)
        cum_b2_tot = cum_actual(st, ("b2_fuse_ns", "b2_exec_ns", "b2_conv_ns"), b2_comp_once_tot_ms)
        cum_b2_steady = cum_actual(st, ("b2_fuse_ns", "b2_exec_ns", "b2_conv_ns"), 0.0)
        cum_b3 = cum_actual(st, ("b3_fuse_ns", "b3_cls_ns", "b3_exec_ns"), 0.0)
        cum_b4 = cum_actual(st, ("b4_fuse_ns", "b4_guard_ns", "b4_exec_ns"), 0.0)

        print(f"\n  Workload: {wk} ({n_steps} steps, {hc['ops']} F=3 ops, worst err B2={sm['b2_worst_err']:.2e} B3={sm['b3_worst_err']:.2e} B4={sm['b4_worst_err']:.2e})")
        print(f"    B1 (CAST const recompile): compile_step0={b1_comp_step0_ms:.0f}ms (5-step mean={b1_comp_mean_ms:.0f}ms), exec={b1_step_exec_ms:.2f}ms + conv={b1_step_conv_ms:.2f}ms | cum@100={cum_b1_cons[100]/1000:.1f}s")
        print(f"    B2 (CAST runtime once):    compile_once={b2_comp_once_llvm_ms:.0f}ms (w/IR={b2_comp_once_tot_ms:.0f}ms), per-step: fuse={b2_step_fuse_ms:.2f} exec={b2_step_exec_ms:.2f} conv={b2_step_conv_ms:.2f} (tot={b2_step_tot_ms:.2f}ms) | cum@1={cum_b2_llvm[1]:.1f}ms @10={cum_b2_llvm[10]:.1f}ms @100={cum_b2_llvm[100]:.1f}ms (steady100={cum_b2_steady[100]:.1f}ms)")
        print(f"    B3 (CoRVQ full re-prep):   compile=0ms, per-step: fuse={b3_step_fuse_ms:.2f} cls={b3_step_cls_ms:.2f} exec={b3_step_exec_ms:.2f} (tot={b3_step_tot_ms:.2f}ms) | cum@1={cum_b3[1]:.1f}ms @10={cum_b3[10]:.1f}ms @100={cum_b3[100]:.1f}ms")
        print(f"    B4 (CoRVQ guarded cache):  compile=0ms, per-step: fuse={b4_step_fuse_ms:.2f} grd={b4_step_guard_ms:.2f} exec={b4_step_exec_ms:.2f} (tot={b4_step_tot_ms:.2f}ms) | cum@1={cum_b4[1]:.1f}ms @10={cum_b4[10]:.1f}ms @100={cum_b4[100]:.1f}ms")
        print(f"    B4 Guard stats: continuous hit rate = {cont_hits}/{cont_tot} ({100.0*cont_hits/max(1,cont_tot):.1f}%), boundary invalidations = {bnd_misses}/{bnd_tot} ({100.0*bnd_misses/max(1,bnd_tot):.1f}%)")
        print(f"    Speedups of B4 vs B2: pure_exec={b2_step_exec_ms/b4_step_exec_ms:.2f}x | steady_step={b2_step_tot_ms/b4_step_tot_ms:.2f}x | E2E@100(LLVM)={cum_b2_llvm[100]/cum_b4[100]:.2f}x | E2E@100(w/IR)={cum_b2_tot[100]/cum_b4[100]:.2f}x | B4 vs B3 cls_cut={b3_step_cls_ms/max(1e-6,b4_step_guard_ms):.2f}x")

        out[wk] = {
            "ops": hc["ops"], "steps": n_steps,
            "b1": {"compile_step0_8c_ms": b1_comp_step0_ms, "compile_5step_mean_8c_ms": b1_comp_mean_ms, "exec_ms": round(b1_step_exec_ms, 3), "conv_ms": round(b1_step_conv_ms, 3), "cum_ms": cum_b1_cons},
            "b2": {"compile_once_llvm_8c_ms": b2_comp_once_llvm_ms, "compile_once_total_8c_ms": b2_comp_once_tot_ms, "text_bytes": hc["b2_runtime_text_bytes"],
                   "step_fuse_ms": round(b2_step_fuse_ms, 3), "step_exec_ms": round(b2_step_exec_ms, 3), "step_conv_ms": round(b2_step_conv_ms, 3), "step_tot_ms": round(b2_step_tot_ms, 3),
                   "cum_llvm_ms": cum_b2_llvm, "cum_tot_ms": cum_b2_tot, "cum_steady_ms": cum_b2_steady, "worst_err": sm["b2_worst_err"], "worst_infid": sm["b2_worst_infid"]},
            "b3": {"step_fuse_ms": round(b3_step_fuse_ms, 3), "step_cls_ms": round(b3_step_cls_ms, 3), "step_exec_ms": round(b3_step_exec_ms, 3), "step_tot_ms": round(b3_step_tot_ms, 3),
                   "cum_ms": cum_b3, "worst_err": sm["b3_worst_err"], "worst_infid": sm["b3_worst_infid"]},
            "b4": {"step_fuse_ms": round(b4_step_fuse_ms, 3), "step_guard_ms": round(b4_step_guard_ms, 3), "step_exec_ms": round(b4_step_exec_ms, 3), "step_tot_ms": round(b4_step_tot_ms, 3),
                   "cum_ms": cum_b4, "worst_err": sm["b4_worst_err"], "worst_infid": sm["b4_worst_infid"],
                   "cont_hits": cont_hits, "cont_total": cont_tot, "cont_hit_pct": round(100.0 * cont_hits / max(1, cont_tot), 2),
                   "boundary_invalidations": bnd_misses, "boundary_total": bnd_tot},
            "ratios": {
                "b4_over_b2_pure_exec": round(b2_step_exec_ms / b4_step_exec_ms, 4),
                "b4_over_b2_steady_step": round(b2_step_tot_ms / b4_step_tot_ms, 4),
                "b4_over_b2_e2e100_llvm": round(cum_b2_llvm[100] / cum_b4[100], 4),
                "b4_over_b2_e2e100_total": round(cum_b2_tot[100] / cum_b4[100], 4),
                "b4_over_b1_e2e100_cons": round(cum_b1_cons[100] / cum_b4[100], 2),
                "b4_evals_per_sec_100": round(100000.0 / cum_b4[100], 2),
                "b2_evals_per_sec_100_llvm": round(100000.0 / cum_b2_llvm[100], 2),
                "b2_evals_per_sec_steady": round(1000.0 / b2_step_tot_ms, 2),
            },
        }
    return out


def main():
    hc_path = RES / "S98B_host_compile.json"
    if not hc_path.exists():
        raise FileNotFoundError(f"Missing host compile summary: {hc_path}")
    hc = json.loads(hc_path.read_text(encoding="utf-8"))
    summary = {}
    inputs = [
        ("k230_vlen128", RES / "raw/k230_s98b_live_100steps.jsonl", "w128"),
        ("rv2_vlen256", RES / "raw/rv2_s98b_live_100steps.jsonl", "w256"),
    ]
    for brd, p, vk in inputs:
        if not p.exists():
            raise FileNotFoundError(f"Missing S98B raw JSONL for {brd}: {p}")
        summary[brd] = analyze_board(p, hc, brd, vk)
    archived = RES / "S98B_dynamic_summary.json"
    if "--write" in sys.argv:
        archived.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
        print(f"\nWrote {archived}")
    else:
        ref = json.loads(archived.read_text(encoding="utf-8"))
        assert ref == json.loads(json.dumps(summary)), "Recomputed S98B summary differs from archived S98B_dynamic_summary.json!"
        print(f"\nVERIFIED: Recomputed S98B 100-step summary matches {archived.name} 100%.")


if __name__ == "__main__":
    main()
