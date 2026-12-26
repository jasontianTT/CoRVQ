"""Plot fusion, parameter sweeps, and multi-job throughput."""
import json
import math
import pathlib
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.ticker
import numpy as np

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import corvq_minimal_style as ms

RES = pathlib.Path(__file__).resolve().parents[2] / "results"
S85_HL = json.loads((RES / "S85_rv2_headline_tables.json").read_text(encoding="utf-8"))
S86 = json.loads((RES / "S86_fusion_cliff_summary.json").read_text(encoding="utf-8"))
S98A = json.loads((RES / "S98A_fuser5_summary.json").read_text(encoding="utf-8"))
S98B_DIR = RES / "raw"
S98B = json.loads((RES / "S98B_dynamic_summary.json").read_text(encoding="utf-8"))
S98C = json.loads((RES / "S98C_multijob_summary.json").read_text(encoding="utf-8"))


def gmean(xs):
    xs = list(xs)
    return math.exp(sum(math.log(x) for x in xs) / len(xs))


# Figure 8 — Fusion policies and preparation costs
def make_figure8():
    pol_keys = ["f4_no_gate", "f4_nnz64", "f4_nnz32", "f4_k4"]
    pol_lbls = ["No k-gate\n(203 fb)", "NNZ ≤ 64\n(118 fb)", "NNZ ≤ 32\n(1 fb)", "CoRVQ\nk ≤ 4 (0 fb)"]
    k1_pol = S98A["k230_vlen128"]["by_threads"]["1T"]["policies"]
    r1_pol = S98A["rv2_vlen256"]["by_threads"]["1T"]["policies"]
    r4_pol = S98A["rv2_vlen256"]["by_threads"]["4T"]["policies"]
    v_k1 = [k1_pol[pk]["all29_exec_gm"] for pk in pol_keys]
    v_r1 = [r1_pol[pk]["all29_exec_gm"] for pk in pol_keys]
    v_r4 = [r4_pol[pk]["all29_exec_gm"] for pk in pol_keys]
    v_fsim_r1 = [r1_pol[pk]["by_cohort"]["Unseen-fSim"] for pk in pol_keys]

    r1_pc = S98A["rv2_vlen256"]["by_threads"]["1T"]["per_circuit"]
    k1_pc = S98A["k230_vlen128"]["by_threads"]["1T"]["per_circuit"]
    n_grid = np.unique(np.concatenate([np.round(np.geomspace(1, 1000, 120)).astype(int), [1, 2, 10, 100, 553, 1000]]))

    def e2e_curve(pc_dict, cid):
        c = pc_dict[cid]
        return np.array([(c["p3_ms"] + N * c["t3_ms"]) / (c["p4_ms"] + N * c["t4_ms"]) for N in n_grid])

    def e2e_gm_curve(pc_dict):
        return np.array([gmean((c["p3_ms"] + N * c["t3_ms"]) / (c["p4_ms"] + N * c["t4_ms"]) for c in pc_dict.values()) for N in n_grid])

    with plt.rc_context(ms.RC_MINIMAL):
        fig, (ax0, ax1, ax2) = plt.subplots(
            1, 3, figsize=(7.45, 3.02),
            gridspec_kw={"width_ratios": [0.86, 1.12, 1.32], "wspace": 0.24},
            layout="constrained",
        )
        ms.despine_ax(ax0, grid_axis="y")
        ms.despine_ax(ax1, grid_axis="y")
        ms.despine_ax(ax2, grid_axis="both")
        ms.add_panel_label(ax0, "a", x=-0.24, y=1.13)
        ms.add_panel_label(ax1, "b", x=-0.18, y=1.13)
        ms.add_panel_label(ax2, "c", x=-0.15, y=1.13)

        cats = ["Locked F=3\n(2,180 ops)", "Blind F=4\n(5,376 ops,\n37 fb)", "CoRVQ-Fuser\n(1,685 ops,\n0 fb)"]
        k_s86 = S86["k230_vlen128"]["by_threads"]["1T"]["public_14"]
        r_s86 = S86["rv2_vlen256"]["by_threads"]["1T"]["public_14"]
        k_lat = k_s86["gmean_latency_ms"]
        r_lat = r_s86["gmean_latency_ms"]
        k230_rel = [1.00, k_lat["f4_blind"] / k_lat["f3"], k_lat["f4_fuser"] / k_lat["f3"]]
        rv2_rel = [1.00, r_lat["f4_blind"] / r_lat["f3"], r_lat["f4_fuser"] / r_lat["f3"]]
        xc = np.arange(len(cats))
        bw = 0.34
        b_k = ax0.bar(xc - bw / 2, k230_rel, width=bw, color=ms.SKY, edgecolor="white", lw=0.7, label="K230 1T", zorder=3)
        b_r = ax0.bar(xc + bw / 2, rv2_rel, width=bw, color=ms.CORAL, edgecolor="white", lw=0.7, label="RV2 1T", zorder=3)
        ax0.axhline(1.0, color=ms.SPINE, linestyle="--", lw=0.72, alpha=0.78, zorder=2)
        for bidx, bars in enumerate((b_k, b_r)):
            for ci_b, rect in enumerate(bars):
                h = rect.get_height()
                dx = -0.05 if (bidx == 0 and ci_b != 1) else (0.05 if (bidx == 1 and ci_b != 1) else 0.0)
                ax0.text(rect.get_x() + rect.get_width() / 2.0 + dx, h + 0.14, f"{h:.2f}",
                         ha="center", va="bottom", fontsize=5.5, fontweight="bold", color=ms.INK)

        k_rec = k_s86["fuser_speedup_over_blind_f4"]["gmean"]
        r_rec = r_s86["fuser_speedup_over_blind_f4"]["gmean"]
        ax0.annotate(f"{k_rec:.2f}× / {r_rec:.2f}×\npaired recovery", xy=(2.0, 1.55), xytext=(1.92, 4.35),
                     ha="center", va="center", fontsize=5.3, color=ms.TEAL_DK, style="italic",
                     arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.25", lw=0.75, color=ms.TEAL,
                                     connectionstyle="arc3,rad=-0.12"), zorder=5)
        ax0.set_xticks(xc); ax0.set_xticklabels(cats, fontsize=5.6)
        ax0.set_ylim(0, 6.45)
        ax0.set_ylabel("Rel. GM latency vs. F=3 (↓ better)")
        ax0.set_title("Blind F=4 cliff (Public-14)", fontweight="bold", pad=18, fontsize=7.55)
        ax0.legend(loc="lower center", bbox_to_anchor=(0.50, 1.002), ncol=2, frameon=False,
                   fontsize=5.5, handlelength=0.9, columnspacing=0.6)

        # Circuit-level bootstrap intervals (95%).
        xp = np.arange(len(pol_keys))
        bp = 0.255
        r4_pc = S98A["rv2_vlen256"]["by_threads"]["4T"]["per_circuit"]
        cids29 = sorted(k1_pc.keys())
        sp_field_map = {
            "f4_no_gate": "sp_no_gate",
            "f4_nnz64": "sp_nnz64",
            "f4_nnz32": "sp_nnz32",
            "f4_k4": "sp_k4",
        }
        rng_8b = np.random.default_rng(20261224)
        draws_8b = rng_8b.integers(0, len(cids29), (4000, len(cids29)))

        def boot_err(pc_map, vals):
            lo, hi = [], []
            for pk, v in zip(pol_keys, vals):
                fld = sp_field_map[pk]
                arr = [pc_map[c][fld] for c in cids29]
                bs = sorted(gmean(arr[i] for i in dr) for dr in draws_8b)
                lo.append(max(0.0, v - bs[100]))
                hi.append(max(0.0, bs[3900] - v))
            return [lo, hi]

        err_k1 = boot_err(k1_pc, v_k1)
        err_r1 = boot_err(r1_pc, v_r1)
        err_r4 = boot_err(r4_pc, v_r4)
        ek_kw = dict(ecolor=ms.INK, elinewidth=0.65, capsize=1.4)

        ax1.axvspan(2.55, 3.55, color=ms.SURFACE, zorder=0)
        ax1.axhline(1.0, color=ms.SPINE, linestyle="--", lw=0.72, alpha=0.78, zorder=2)
        ax1.bar(xp - bp, v_k1, width=bp, yerr=err_k1, error_kw=ek_kw, color=ms.SKY, edgecolor="white", lw=0.65, label="K230 1T", zorder=3)
        ax1.bar(xp, v_r1, width=bp, yerr=err_r1, error_kw=ek_kw, color=ms.CORAL, edgecolor="white", lw=0.65, label="RV2 1T", zorder=3)
        ax1.bar(xp + bp, v_r4, width=bp, yerr=err_r4, error_kw=ek_kw, color=ms.TEAL, edgecolor="white", lw=0.65, label="RV2 4T", zorder=3)
        ax1.scatter(xp, v_fsim_r1, marker="D", s=26, color=ms.VIOLET, edgecolors="white", linewidths=0.7, zorder=6, label="RV2 1T fSim")

        ax1.text(xp[0], v_r4[0] + err_r4[1][0] + 0.035, "0.30–0.56×", ha="center", va="bottom", fontsize=5.3, color=ms.SLATE)
        ax1.text(xp[1], v_r4[1] + err_r4[1][1] + 0.035, "0.91–1.02×", ha="center", va="bottom", fontsize=5.3, color=ms.SLATE)
        ax1.text(xp[2], max(v_k1[2] + err_k1[1][2], v_r1[2] + err_r1[1][2], v_r4[2] + err_r4[1][2]) + 0.04, "1.01×", ha="center", va="bottom", fontsize=5.3, color=ms.SLATE)
        ax1.text(xp[3], max(v_k1[3] + err_k1[1][3], v_r1[3] + err_r1[1][3], v_r4[3] + err_r4[1][3]) + 0.035, "1.07–1.08×", ha="center", va="bottom",
                 fontsize=5.5, fontweight="bold", color=ms.TEAL_DK)

        ax1.annotate(f"{v_fsim_r1[3]:.2f}× fSim", (xp[3], v_fsim_r1[3]), xytext=(xp[2] - 0.05, 1.38),
                     ha="center", va="center", fontsize=5.55, fontweight="bold", color=ms.VIOLET_DK,
                     arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.25", lw=0.7, color=ms.VIOLET))
        ax1.set_xticks(xp); ax1.set_xticklabels(pol_lbls, fontsize=5.55)
        ax1.set_xlim(-0.55, 3.60); ax1.set_ylim(0.0, 1.54)
        ax1.set_ylabel("Exec. speedup vs. F=3 (×)")
        ax1.set_title("Unified Stage-1 (29 circuits)", fontweight="bold", pad=18, fontsize=7.55)
        ax1.legend(loc="lower center", bbox_to_anchor=(0.48, 1.002), ncol=4, frameon=False,
                   fontsize=4.9, handlelength=0.8, columnspacing=0.45, handletextpad=0.22)

        ax2.plot([1, 1000], [1.0, 1.0], color=ms.SPINE, linestyle="--", lw=0.72, alpha=0.78, zorder=2)
        ax2.fill_between([1, 1000], 1.0, 1.54, color=ms.TEAL_LT, alpha=0.25, zorder=0)

        y_qft = e2e_curve(r1_pc, "qft_n18--qft_n18")
        y_mul = e2e_curve(r1_pc, "multiplier_n15--multiplier_n15")
        y_fsm = e2e_curve(r1_pc, "unseen_fsim_hubbard_n18")
        y_gmr = e2e_gm_curve(r1_pc)
        y_gmk = e2e_gm_curve(k1_pc)
        y_vqe = e2e_curve(r1_pc, "vqe_uccsd_n8--vqe_uccsd_n8")

        ax2.plot(n_grid, y_qft, color=ms.BLUE, lw=1.6, path_effects=ms.HALO_SUBTLE, zorder=4)
        ax2.plot(n_grid, y_mul, color=ms.TEAL, lw=1.5, ls="-.", path_effects=ms.HALO_SUBTLE, zorder=4)
        ax2.plot(n_grid, y_fsm, color=ms.VIOLET, lw=1.5, ls=":", path_effects=ms.HALO_SUBTLE, zorder=4)
        ax2.plot(n_grid, y_gmr, color=ms.CORAL, lw=1.9, path_effects=ms.HALO_SUBTLE, zorder=5)
        ax2.plot(n_grid, y_gmk, color=ms.CORAL_DK, lw=1.2, ls="--", zorder=4)
        ax2.plot(n_grid, y_vqe, color="#B23A3A", lw=1.5, path_effects=ms.HALO_SUBTLE, zorder=4)

        gm100_r1 = y_gmr[np.where(n_grid == 100)[0][0]]
        ax2.scatter([1, 100], [r1_pol["f4_k4"]["all29_e2e1_gm"], gm100_r1], s=22, color=ms.CORAL, edgecolors="white", lw=0.65, zorder=6)
        ax2.scatter([553], [1.0], s=22, color="#B23A3A", edgecolors="white", lw=0.65, zorder=6)

        for y_end, txt, col in [
            (y_qft[-1], "qft-18 (N*=1)", ms.BLUE_DK),
            (y_mul[-1], "mul-15 (N*=2)", ms.TEAL_DK),
            (y_fsm[-1], "fSim-18 (N*=1)", ms.VIOLET_DK),
            (y_gmr[-1] + 0.032, "All-29 GM\n(RV2 / K230)", ms.CORAL_DK),
            (y_vqe[-1] - 0.075, "vqe-8 (N*=553)", "#B23A3A"),
        ]:
            ax2.text(1220, y_end, txt, ha="left", va="center", fontsize=5.1, fontweight="bold", color=col, linespacing=1.12)

        ax2.annotate(f"GM: {gm100_r1:.2f}× @ 100", (100, gm100_r1), xytext=(6, 1.155),
                     fontsize=5.45, fontweight="bold", color=ms.CORAL_DK,
                     arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.25", lw=0.7, color=ms.CORAL,
                                     connectionstyle="arc3,rad=-0.10"), zorder=6)
        ax2.text(553, 0.87, "N*=553", ha="center", va="top", fontsize=5.3, fontweight="bold", color="#B23A3A")
        ax2.annotate("", (553, 0.985), xytext=(553, 0.885),
                     arrowprops=dict(arrowstyle="-|>,head_width=0.14,head_length=0.22", lw=0.7, color="#B23A3A"), zorder=6)

        ax2.set_xscale("log"); ax2.set_xlim(1, 24000); ax2.set_ylim(0.36, 1.54)
        ax2.spines["bottom"].set_bounds(1, 1000)
        ax2.set_xticks([1, 10, 100, 1000]); ax2.set_xticklabels(["1", "10", "100", "1000"])
        ax2.xaxis.set_minor_locator(matplotlib.ticker.FixedLocator([m * b for b in (1, 10, 100) for m in range(2, 10)]))
        ax2.set_xlabel("Evaluations N (log scale)", x=0.36)
        ax2.set_ylabel("Model E2E S(N) (×)")
        ax2.set_title("Amortization model S(N)", fontweight="bold", pad=18, fontsize=7.55)

        ms.save_dual(fig, "Figure8_fusion_ablation")
        print("Saved Figure 8")


# Figure 9 — Parameter sweeps
def make_figure9():
    def load_board_traces(raw_name, brd_key):
        raw = [json.loads(l) for l in (S98B_DIR / raw_name).read_text(encoding="utf-8").splitlines() if l.strip()]
        out = {}
        for wk in ("hubbard_fsim_n16", "maxcut_qaoa_n16"):
            st_rows = [r for r in raw if r.get("schema") == "s98b-step" and r["workload"] == wk]
            info = S98B[brd_key][wk]
            ns_arr = np.arange(1, len(st_rows) + 1)
            b1_ps = (info["b1"]["compile_step0_8c_ms"] + info["b2"]["step_fuse_ms"] + info["b1"]["exec_ms"] + info["b1"]["conv_ms"]) / 1000.0
            c_b1 = ns_arr * b1_ps
            c_b2 = info["b2"]["compile_once_llvm_8c_ms"] / 1000.0 + np.cumsum([(r["b2_fuse_ns"] + r["b2_exec_ns"] + r["b2_conv_ns"]) / 1e9 for r in st_rows])
            c_b4 = np.cumsum([(r["b4_fuse_ns"] + r["b4_guard_ns"] + r["b4_exec_ns"]) / 1e9 for r in st_rows])
            r_b4 = info["b2"]["cum_llvm_ms"]["100"] / info["b4"]["cum_ms"]["100"]
            out[wk] = (ns_arr, c_b1, c_b2, c_b4, r_b4)
        return out

    tr_rv2 = load_board_traces("rv2_s98b_live_100steps.jsonl", "rv2_vlen256")
    tr_k230 = load_board_traces("k230_s98b_live_100steps.jsonl", "k230_vlen128")

    with plt.rc_context(ms.RC_MINIMAL):
        fig, (ax1, ax2) = plt.subplots(
            1, 2, figsize=(7.45, 2.82), sharey=True,
            gridspec_kw={"wspace": 0.14},
            layout="constrained",
        )
        for ax, tr, lbl, ttl in [
            (ax1, tr_rv2, "a", "OrangePi RV2 (256-bit, 1T): 100-step sweep"),
            (ax2, tr_k230, "b", "Canaan K230 (128-bit, 1T): 100-step sweep"),
        ]:
            ms.despine_ax(ax, grid_axis="both")
            ms.add_panel_label(ax, lbl, x=-0.12 if lbl == "a" else -0.06, y=1.10)
            ns_f, f_b1, f_b2, f_b4, rf = tr["hubbard_fsim_n16"]
            ns_q, q_b1, q_b2, q_b4, rq = tr["maxcut_qaoa_n16"]

            ax.fill_between(ns_f, f_b4, f_b2, color=ms.CORAL, alpha=0.06, zorder=1)

            ax.plot(ns_f, f_b1, color=ms.VIOLET, ls=":", lw=1.5, label="B1 fSim (const., est.)", zorder=3)
            ax.plot(ns_f, f_b2, color=ms.BLUE, ls="--", lw=1.6, path_effects=ms.HALO_SUBTLE, label="B2 fSim (CAST 1×, meas.)", zorder=4)
            ax.plot(ns_q, q_b2, color=ms.TEAL, ls="-.", lw=1.45, path_effects=ms.HALO_SUBTLE, label="B2 QAOA (CAST 1×, meas.)", zorder=4)
            ax.plot(ns_f, f_b4, color=ms.CORAL, ls="-", lw=1.95, path_effects=ms.HALO_SUBTLE, label="B4 fSim (CoRVQ, meas.)", zorder=5)
            ax.plot(ns_q, q_b4, color=ms.OCHRE, ls="-", lw=1.5, label="B4 QAOA (CoRVQ, meas.)", zorder=4)

            ax.text(8.5, f_b1[8] * 1.95, "B1: per-step recompile (est.)", rotation=26.5,
                    ha="center", va="bottom", fontsize=5.5, style="italic", color=ms.MUTED)

            for yy, col in [(f_b2, ms.BLUE), (f_b4, ms.CORAL), (q_b2, ms.TEAL), (q_b4, ms.OCHRE)]:
                ax.scatter([1, 100], [yy[0], yy[-1]], s=18, color=col, edgecolors="white", lw=0.6, zorder=6)

            ax.annotate(f"B2/B4 @ N=100\nfSim: {rf:.2f}×  |  QAOA: {rq:.2f}×",
                        xy=(100, f_b4[-1]), xytext=(14.0, 0.145),
                        fontsize=6.1, fontweight="bold", color=ms.CORAL_DK,
                        arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.26", lw=0.8, color=ms.CORAL,
                                        connectionstyle="arc3,rad=0.14"), zorder=6)

            ax.set_xscale("log"); ax.set_yscale("log")
            ax.set_xlim(0.92, 118); ax.set_ylim(0.022, 340.0)
            ax.set_xticks([1, 10, 100]); ax.set_xticklabels(["1", "10", "100"])
            ax.set_xlabel("Dynamic parameter step N (90 continuous + 10 boundary)")
            ax.set_title(ttl, fontweight="bold", pad=6, fontsize=7.9)

        ax1.set_ylabel("Cumulative stage time (s, log)")
        handles, labels = ax1.get_legend_handles_labels()
        fig.legend(handles, labels, loc="outside upper center", ncol=5, frameon=False,
                   fontsize=5.8, handlelength=1.4, columnspacing=0.9, handletextpad=0.38)

        ms.save_dual(fig, "Figure9_dynamic_sweeps")
        print("Saved Figure 9")


# Figure 10 — Memory bandwidth and job scheduling
def make_figure10():
    with plt.rc_context(ms.RC_MINIMAL):
        fig, (ax1, ax2) = plt.subplots(
            1, 2, figsize=(7.45, 2.92),
            gridspec_kw={"width_ratios": [1.02, 1.24], "wspace": 0.28},
            layout="constrained",
        )
        ms.despine_ax(ax1, grid_axis="y", keep_right=True)
        ms.despine_ax(ax2, grid_axis="both")
        ms.add_panel_label(ax1, "a", x=-0.16, y=1.11)
        ms.add_panel_label(ax2, "b", x=-0.16, y=1.11)

        roof = {r["threads"]: r for r in S85_HL["measured_lpddr4x_roofline"]}
        threads = [1, 2, 4, 8]; tx = np.arange(len(threads))
        bw_triad = [roof[t]["stream_triad_gbps"] for t in threads]
        bw_state = [roof[t]["state_rw_gbps"] for t in threads]
        sp_fp32 = [S85_HL["fp32_by_threads"][f"{t}T"]["public_14"]["span_safe_over_m1"]["gmean_speedup"] for t in threads]

        ax1.axhspan(5.20, 5.82, color=ms.SURFACE, zorder=0)
        ax1.axhline(5.72, color=ms.BLUE_MD, linestyle=":", linewidth=0.8, zorder=1)
        ax1.plot(tx, bw_triad, marker="o", ms=5.2, mec="white", mew=0.65, lw=1.7, color=ms.BLUE,
                 path_effects=ms.HALO_SUBTLE, label="STREAM-Triad ref.", zorder=4)
        ax1.plot(tx, bw_state, marker="s", ms=4.6, mec="white", mew=0.65, lw=1.45, ls="--", color=ms.SKY,
                 path_effects=ms.HALO_SUBTLE, label="State-RW ref.", zorder=3)
        ax1.text(1.50, 6.08, "1T = 92% of 5.72 GB/s 2T Triad ref.", ha="center", fontsize=5.85, color=ms.BLUE_DK)

        ax1_r = ax1.twinx()
        ax1_r.spines["top"].set_visible(False); ax1_r.spines["left"].set_visible(False)
        ax1_r.spines["right"].set_linewidth(0.72); ax1_r.spines["right"].set_color(ms.CORAL)
        ax1_r.tick_params(axis="y", colors=ms.CORAL_DK, labelsize=6.8, direction="out", length=2.8, width=0.6)
        ax1_r.plot(tx, sp_fp32, marker="^", ms=5.6, mec="white", mew=0.65, lw=1.75, color=ms.CORAL,
                   path_effects=ms.HALO_SUBTLE, label="Span-Safe/M1 (FP32)", zorder=5)
        for idx, v in enumerate(sp_fp32):
            dx = 0.17 if idx == 0 else (-0.15 if idx == 3 else 0.0)
            dy = 0.022 if idx != 1 else -0.026
            ax1_r.text(idx + dx, v + dy, f"{v:.2f}×", ha="center", va="center", fontsize=6.25, color=ms.CORAL_DK, fontweight="bold",
                       bbox=dict(boxstyle="round,pad=0.05", fc="white", ec="none", alpha=0.88))
        ax1.set_xticks(tx); ax1.set_xticklabels(["1T", "2T", "4T", "8T"])
        ax1.set_xlim(-0.22, 3.22); ax1.set_ylim(2.8, 6.50); ax1_r.set_ylim(1.00, 1.30)
        ax1.set_xlabel("RV2 pinned cores (VLEN = 256)")
        ax1.set_ylabel("Measured STREAM / RW ref. (GB/s)", color=ms.BLUE_DK)
        ax1_r.set_ylabel("Public-14 vs. Comp. M1 (×)", color=ms.CORAL_DK)
        ax1.set_title("RV2 STREAM-Triad ref. & M1 speedup", fontweight="bold", pad=6, fontsize=7.7)
        l1, lb1 = ax1.get_legend_handles_labels(); l2, lb2 = ax1_r.get_legend_handles_labels()
        ax1.legend(l1 + l2, lb1 + lb2, loc="lower left", frameon=False, fontsize=5.65, handlelength=1.2, labelspacing=0.18)

        cfgs = ["1x8T", "2x4T", "4x2T", "8x1T"]; cx = np.arange(len(cfgs))
        specs = [
            ("vqe_uccsd_n8", "vqe-8 (2 KiB, L1)", ms.TEAL, "o", "-", 1.9),
            ("multiplier_n15", "mul-15 (256 KiB, L2)", ms.CORAL, "s", "-", 1.9),
            ("qft_n18", "qft-18 (2 MiB, DRAM)", ms.BLUE, "^", "--", 1.3),
            ("qram_n20", "qram-20 (8 MiB, DRAM)", ms.VIOLET, "D", "-.", 1.3),
            ("qaoa_n20", "QAOA-20 (8 MiB, DRAM)", ms.SKY, "v", ":", 1.35),
        ]
        ax2.axhspan(0.90, 1.12, color=ms.SURFACE, zorder=0)
        ax2.axhline(1.0, color=ms.SPINE, linestyle="--", lw=0.72, alpha=0.72, zorder=1)
        for cid, lbl, col, mk, ls, lw in specs:
            gains = [S98C[cid][c]["throughput_gain_vs_1x8T"] for c in cfgs]
            ax2.plot(cx, gains, marker=mk, ms=5.2, mec="white", mew=0.6, lw=lw, ls=ls, color=col,
                     path_effects=ms.HALO_SUBTLE, label=lbl, zorder=4)

        ax2.annotate("L1: 19.65×\n(lat. 2.6× ↓)", (3, S98C["vqe_uccsd_n8"]["8x1T"]["throughput_gain_vs_1x8T"]),
                     xytext=(1.78, 12.6), fontsize=5.8, fontweight="bold", color=ms.TEAL_DK,
                     arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.25", lw=0.75, color=ms.TEAL,
                                     connectionstyle="arc3,rad=-0.08"), zorder=6)
        ax2.annotate("Cluster-L2 peak\n1.28× (2×4T)", (1, S98C["multiplier_n15"]["2x4T"]["throughput_gain_vs_1x8T"]),
                     xytext=(1.90, 2.30), fontsize=5.65, fontweight="bold", color=ms.CORAL_DK,
                     arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.25", lw=0.75, color=ms.CORAL,
                                     connectionstyle="arc3,rad=0.14"), zorder=6)
        ax2.annotate("L2 contention\n0.31×", (3, S98C["multiplier_n15"]["8x1T"]["throughput_gain_vs_1x8T"]),
                     xytext=(1.90, 0.31), fontsize=5.65, fontweight="bold", color=ms.CORAL_DK,
                     arrowprops=dict(arrowstyle="-|>,head_width=0.16,head_length=0.25", lw=0.75, color=ms.CORAL), zorder=6)
        ax2.text(0.84, 0.48, "DRAM (2–8 MiB): flat 0.96–1.04×\n8×1T inflates per-job latency ~8×",
                 ha="center", va="center", fontsize=5.4, color=ms.SLATE, style="italic")

        ax2.set_yscale("log"); ax2.set_xticks(cx); ax2.set_xticklabels(["1×8T", "2×4T", "4×2T", "8×1T"])
        ax2.set_xlim(-0.18, 3.18); ax2.set_ylim(0.24, 30.0)
        ax2.set_yticks([0.3, 0.5, 1.0, 2.0, 5.0, 10.0, 20.0])
        ax2.set_yticklabels(["0.3×", "0.5×", "1×", "2×", "5×", "10×", "20×"])
        ax2.set_xlabel("8-core RV2 process × OpenMP thread partition")
        ax2.set_ylabel("Aggregate throughput vs. 1×8T (×, log)")
        ax2.set_title("8-core co-scheduling regimes (same engine)", fontweight="bold", pad=6, fontsize=7.9)
        ax2.legend(loc="upper left", frameon=False, fontsize=5.35, handlelength=1.2, labelspacing=0.15)

        ms.save_dual(fig, "Figure10_scaling_cosched")
        print("Saved Figure 10")


if __name__ == "__main__":
    make_figure8()
    make_figure9()
    make_figure10()
