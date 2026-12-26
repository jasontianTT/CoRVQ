"""Plot kernel traces, baseline comparisons, and circuit-level speedups."""
from collections import defaultdict
import json
import math
from statistics import correlation
import pathlib
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import TwoSlopeNorm
import numpy as np

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import corvq_minimal_style as ms

RES = pathlib.Path(__file__).resolve().parents[2] / "results"
PD = RES / "plotting_data"

S83 = json.loads((RES / "S83_k230_3boot_summary.json").read_text(encoding="utf-8"))
S84 = json.loads((RES / "S84_k230_fp64_univ_summary.json").read_text(encoding="utf-8"))
S85_SUM = json.loads((RES / "S85_rv2_summary.json").read_text(encoding="utf-8"))
S85_HL = json.loads((RES / "S85_rv2_headline_tables.json").read_text(encoding="utf-8"))
R17_RES = json.loads((PD / "r17_static_liveness_result.json").read_text(encoding="utf-8"))
STRUCT_59 = json.loads((PD / "structure_inputs_59circuits.json").read_text(encoding="utf-8"))

BASE_TR = json.loads((PD / "bigadder18_base_vlen256_trace.json").read_text(encoding="utf-8"))
WHOLE_TR = json.loads((PD / "bigadder18_whole_chunks_vlen256_trace.json").read_text(encoding="utf-8"))
COMP_TR = json.loads((PD / "bigadder18_component_vlen256_trace.json").read_text(encoding="utf-8"))
DET23 = {r["id"]: r for r in S83["per_circuit_23_detail"]}


def gmean(xs):
    xs = list(xs)
    return math.exp(sum(math.log(x) for x in xs) / len(xs))


# Figure 4 — Register liveness and retired instructions
def make_figure4():
    base_detail = next(
        d for d in R17_RES["details"]
        if d["id"] == "bigadder_n18--bigadder_n18" and d["vlen"] == 256 and d["variant"] == "base"
    )
    spill_addrs = {s["address"] for s in base_detail["stack_sites"]}
    assert len(spill_addrs) == 22

    def live_curve(trace, spill_set=None):
        xs = np.linspace(0.0, 100.0, len(trace))
        ys = np.array([len(step.get("live_after", [])) for step in trace], dtype=float)
        sp_x = [xs[i] for i, step in enumerate(trace) if spill_set and step.get("address") in spill_set]
        return xs, ys, sp_x

    xb, yb, sp_b = live_curve(BASE_TR, spill_addrs)
    xw, yw, _ = live_curve(WHOLE_TR)
    xc, yc, _ = live_curve(COMP_TR)
    assert len(sp_b) == 22

    with plt.rc_context(ms.RC_MINIMAL):
        fig = plt.figure(figsize=(7.45, 3.55), facecolor="white")
        gs_outer = fig.add_gridspec(
            1, 2, width_ratios=[1.16, 1.0], wspace=0.22,
            left=0.075, right=0.985, top=0.835, bottom=0.145,
        )
        gs_a = gs_outer[0].subgridspec(3, 1, hspace=0.46)
        axes_a = [fig.add_subplot(gs_a[i]) for i in range(3)]
        ax_p = fig.add_subplot(gs_outer[1])

        fig.text(0.014, 0.962, "a", fontsize=11.0, fontweight="bold", color=ms.INK_DARK, va="top")
        fig.text(0.300, 0.958, "LLVM 19.1.1 -O3 liveness (bigadder-18, VLEN=256)",
                 fontsize=8.0, fontweight="bold", color=ms.INK_DARK, ha="center", va="top")
        fig.text(0.525, 0.962, "b", fontsize=11.0, fontweight="bold", color=ms.INK_DARK, va="top")
        fig.text(0.768, 0.958, "Hardware PMU retired instructions",
                 fontsize=8.0, fontweight="bold", color=ms.INK_DARK, ha="center", va="top")

        tracks = [
            (axes_a[0], xb, yb, ms.CORAL, ms.CORAL_DK, 0.16,
             "Unchunked CAST", "32 used · 24* live · 22 spills", sp_b, None),
            (axes_a[1], xw, yw, ms.BLUE, ms.BLUE_DK, 0.16,
             "Chunked whole-input", "Peak 29 / 32 · 0 spills", None, 29),
            (axes_a[2], xc, yc, ms.TEAL, ms.TEAL_DK, 0.22,
             "Component-local", "Peak 11 / 32 (−62%) · 0 spills", None, 11),
        ]

        for ti, (ax, xs, ys, col, col_dk, alpha, name, stat, spills, peak_val) in enumerate(tracks):
            ms.despine_ax(ax, grid_axis=None)
            ax.spines["left"].set_color(ms.RULE)
            ax.spines["bottom"].set_color(ms.SPINE if ti == 2 else ms.RULE)
            ax.spines["bottom"].set_linewidth(0.68 if ti == 2 else 0.55)

            ax.axhline(32, color=ms.RULE, ls=":", lw=0.80, zorder=1)

            ax.fill_between(xs, 0, ys, color=col, alpha=alpha, linewidth=0, zorder=2)
            ax.plot(xs, ys, color=col, lw=1.15, zorder=3)

            if ti == 2:
                ax.plot(xw, yw, color=ms.BLUE_MD, lw=0.75, ls=":", alpha=0.65, zorder=2)
                ax.plot([43.0, 91.5], [11.0, 11.0], color=ms.TEAL_MD, lw=0.70, ls=":", alpha=0.80, zorder=2)
                ax.annotate("", xy=(89.5, 11.2), xytext=(89.5, 31.8),
                            arrowprops=dict(arrowstyle="<->,head_width=0.16,head_length=0.25", lw=0.85, color=ms.TEAL_DK),
                            zorder=5)
                ax.text(86.8, 21.6, "21 free\nregs", ha="right", va="center",
                        fontsize=5.85, fontweight="bold", color=ms.TEAL_DK, linespacing=1.15, zorder=5)

            # On top track: delicate crimson spill ticks sitting cleanly along top baseline (y=33..37)
            if spills:
                ax.vlines(spills, 32.8, 37.2, color=ms.CORAL_DK, lw=0.80, alpha=0.88, zorder=5)

            ax.text(0.0, 1.07, name, transform=ax.transAxes, ha="left", va="bottom",
                    fontsize=6.7, fontweight="bold", color=col_dk)
            ax.text(1.0, 1.07, stat, transform=ax.transAxes, ha="right", va="bottom",
                    fontsize=6.15, fontweight="bold" if ti == 2 else "normal",
                    color=col_dk if ti == 2 else ms.SLATE)

            ax.set_xlim(0, 100)
            ax.set_ylim(0, 38.5 if ti == 0 else 34.5)
            ax.set_yticks([0, 16, 32])
            ax.set_yticklabels(["0", "16", "32"], fontsize=6.1, color=ms.MUTED)
            ax.tick_params(axis="y", length=2.2, width=0.5, pad=3)

            if ti < 2:
                ax.set_xticks([])
                ax.tick_params(axis="x", bottom=False)
            else:
                ax.set_xticks([0, 25, 50, 75, 100])
                ax.set_xticklabels(["0%", "25%", "50%", "75%", "100%"], fontsize=6.5, color=ms.SLATE)
                ax.set_xlabel("Kernel execution progress (compiled RVV instructions)", fontsize=7.2, labelpad=4)

        fig.text(0.018, 0.490, "Live vector registers (v0–v31)", rotation=90,
                 va="center", ha="center", fontsize=7.3, color=ms.INK)

        ms.despine_ax(ax_p, grid_axis="y")
        pmu_specs = [
            ("gcm_n13--gcm_h6", "gcm\n13"),
            ("multiplier_n15--multiplier_n15", "mul\n15"),
            ("qft_n18--qft_n18", "qft\n18"),
            ("qram_n20--qram_n20", "qram\n20"),
            ("random_3_regular_maxcut_qaoa_p4-n20-s202609210101", "QAOA\n20"),
        ]
        p_labels = [lbl for _, lbl in pmu_specs] + ["K230\n128b", "RV2\n256b"]
        rel_cast = [DET23[cid]["adcast_instret_M"] / DET23[cid]["m1_instret_M"] for cid, _ in pmu_specs]
        rel_span = [DET23[cid]["spansafe_instret_M"] / DET23[cid]["m1_instret_M"] for cid, _ in pmu_specs]

        pub14_rows = [r for r in S83["per_circuit_23_detail"] if r["family"] == "Public"]
        rel_cast.append(gmean(r["adcast_instret_M"] / r["m1_instret_M"] for r in pub14_rows))
        rel_span.append(1.0 / S83["three_boot_aggregates"]["pub14_m1_over_spansafe_instret"]["mean_3boot"])
        rv2_span_rel = 1.0 / S85_HL["fp32_by_threads"]["1T"]["public_14"]["span_safe_over_m1"]["gmean_instret_ratio"]
        rv2_cast_rel = S85_HL["fp32_by_threads"]["1T"]["public_14"]["span_safe_over_adapted_cast256_exec"]["gmean_instret_ratio"] * rv2_span_rel
        rel_cast.append(rv2_cast_rel)
        rel_span.append(rv2_span_rel)

        x = np.arange(len(p_labels))
        w = 0.255
        ax_p.axvspan(4.52, 6.65, color=ms.SURFACE, zorder=0)
        ax_p.bar(x - w, np.ones(len(x)), width=w, color=ms.MIST, edgecolor="white", lw=0.65, label="Component M1", zorder=3)
        ax_p.bar(x, rel_cast, width=w, color=ms.SKY, edgecolor="white", lw=0.65, label="Adapted CAST", zorder=3)
        ax_p.bar(x + w, rel_span, width=w, color=ms.CORAL, edgecolor="white", lw=0.65, label="CoRVQ-Span-Safe", zorder=3)

        ax_p.text(5 + w + 0.08, rel_span[5] + 0.055, "−32%", ha="center", va="bottom",
                  fontsize=6.0, fontweight="bold", color=ms.CORAL_DK, path_effects=ms.HALO_SUBTLE, zorder=6)
        ax_p.text(6 + w + 0.08, rel_span[6] + 0.055, "−31%", ha="center", va="bottom",
                  fontsize=6.0, fontweight="bold", color=ms.CORAL_DK, path_effects=ms.HALO_SUBTLE, zorder=6)

        ax_p.axhline(1.0, color=ms.SPINE, linestyle="--", linewidth=0.72, alpha=0.75, zorder=2)
        ax_p.axvline(4.52, color=ms.RULE, linestyle="--", linewidth=0.85, zorder=2)

        ax_p.set_xticks(x)
        ax_p.set_xticklabels(p_labels, fontsize=6.35, color=ms.INK)
        ax_p.set_xlim(-0.55, 6.72)
        ax_p.set_ylim(0.0, 2.72)
        ax_p.set_ylabel("Retired instructions vs. M1 (×)", fontsize=7.3)
        ax_p.text(2.0, 2.60, "Per-circuit (K230 128b)", ha="center", va="top", fontsize=6.0, color=ms.MUTED)
        ax_p.text(5.58, 2.60, "Pub.-14 GM", ha="center", va="top", fontsize=6.0, fontweight="bold", color=ms.BLUE_DK)
        ax_p.legend(loc="lower center", bbox_to_anchor=(0.48, 1.022), ncol=3, frameon=False,
                    fontsize=5.8, handlelength=0.95, columnspacing=0.65, handletextpad=0.35)

        ms.save_dual(fig, "Figure4_liveness_pmu")
        print("Saved Figure 4")


# Figure 5 — Execution time by baseline
def compute_rv2_fp64_1t_idx():
    by_b = defaultdict(dict)
    raw_p = PD / "rv2_fp64_1t_raw.jsonl"
    for ln in raw_p.read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        rr = json.loads(ln)
        if rr.get("schema") == "s85-obs" and rr["threads"] == 1 and rr["left"] == "component_m1_fp64" and rr["right"] == "corvq_idx_fp64":
            cid = rr["id"]
            if not (cid.startswith("gate_") or "-s20260921" in cid):
                by_b[(cid, rr["block"])][rr["position"]] = rr["execute_ns"]
    by_c = defaultdict(list)
    for (cid, _), pm in by_b.items():
        by_c[cid].append(math.sqrt((pm[0] * pm[3]) / (pm[1] * pm[2])))
    return gmean(gmean(vs) for vs in by_c.values())


def make_figure5():
    with plt.rc_context(ms.RC_MINIMAL):
        fig, (ax1, ax2, ax3) = plt.subplots(
            1, 3, figsize=(7.45, 3.92), sharey=True,
            gridspec_kw={"width_ratios": [1.24, 1.12, 1.06], "wspace": 0.14},
            layout="constrained",
        )
        for ax, ltr in zip((ax1, ax2, ax3), ("a", "b", "c")):
            ms.despine_ax(ax, grid_axis="x")
            if ltr != "a":
                ax.spines["left"].set_color(ms.RULE)
                ax.spines["left"].set_linewidth(0.55)
            ms.add_panel_label(ax, ltr, x=-0.10 if ltr != "a" else -0.34, y=1.10)

        rows = [
            ("K230 (128b, 1T, FP32)", "k230_fp32"),
            ("K230 (128b, 1T, FP64)", "k230_fp64"),
            ("RV2 (256b, 1T, FP32)", "rv2_1t_fp32"),
            ("RV2 (256b, 2T, FP32)", "rv2_2t_fp32"),
            ("RV2 (256b, 4T, FP32)", "rv2_4t_fp32"),
            ("RV2 (256b, 8T, FP32)", "rv2_8t_fp32"),
            ("RV2 (256b, 1T, FP64)", "rv2_1t_fp64"),
        ]
        y_pos = np.arange(len(rows))[::-1]
        for ax in (ax1, ax2, ax3):
            for idx_y, yi in enumerate(y_pos):
                if idx_y % 2 == 1:
                    ax.axhspan(yi - 0.46, yi + 0.46, color=ms.SURFACE, zorder=0)
            ax.axhline(4.5, color=ms.RULE, linestyle="-", linewidth=0.75, zorder=1)

        ax1.set_yticks(y_pos)
        ax1.set_yticklabels([r[0] for r in rows], fontsize=6.9, color=ms.INK)
        ax1.set_ylim(-0.65, len(rows) - 0.35)

        k32 = S84["s84_b_and_c_fp32_k230_speedups"]["public_14"]
        k64 = S84["s84_a_fp64_k230_speedups"]["public_14"]
        r32 = S85_SUM["fp32_speedups_by_threads"]
        r64 = S85_SUM["fp64_speedups_by_threads"]
        rv2_idx64 = compute_rv2_fp64_1t_idx()

        pub14_3b_vals = [r["m1_over_spansafe_gm"] for r in S83["per_circuit_23_detail"] if r["family"] == "Public"]
        s83_pub_gm = S83["three_boot_aggregates"]["pub14_m1_over_spansafe"]["mean_3boot"]
        rng = np.random.default_rng(20261123)
        boots_s83 = sorted(gmean(pub14_3b_vals[i] for i in rng.integers(0, 14, 14)) for _ in range(4000))
        s83_ci = [boots_s83[int(0.025 * 4000)], boots_s83[int(0.975 * 4000)]]

        span_gm, span_lo, span_hi, univ_gm, idx_gm = [], [], [], [], []
        for _, key in rows:
            if key == "k230_fp32":
                sv, ci = s83_pub_gm, s83_ci
                uv = k32["univ21_over_m1"]["gmean_speedup"]
                iv = S83["three_boot_aggregates"]["pub14_m1_over_corvq"]["mean_3boot"]
            elif key == "k230_fp64":
                d_sp = k64["span_safe_over_m1"]
                sv, ci = d_sp["gmean_speedup"], d_sp["ci95"]
                uv = k64["univ21_over_m1"]["gmean_speedup"]
                iv = k64["idx_wide_over_m1"]["gmean_speedup"]
            elif key.startswith("rv2_") and key.endswith("_fp32"):
                th = key.split("_")[1].upper()
                d_sp = r32[th]["public_14"]["span_safe_over_m1"]
                sv, ci = d_sp["gmean_speedup"], d_sp["ci95"]
                uv = r32[th]["public_14"]["univ21_over_m1"]["gmean_speedup"]
                iv = None
            else:
                d_sp = r64["1T"]["public_14"]["span_safe_over_m1"]
                sv, ci = d_sp["gmean_speedup"], d_sp["ci95"]
                uv = r64["1T"]["public_14"]["univ21_over_m1"]["gmean_speedup"]
                iv = rv2_idx64
            span_gm.append(sv); span_lo.append(sv - ci[0]); span_hi.append(ci[1] - sv)
            univ_gm.append(uv); idx_gm.append(iv)

        # Panel a
        ax1.axvline(1.0, color=ms.SPINE, linestyle="--", linewidth=0.75, alpha=0.78, zorder=1)
        for yi, sv in zip(y_pos, span_gm):
            ax1.plot([1.0, sv], [yi, yi], color=ms.CORAL_MD, lw=1.6, alpha=0.45, solid_capstyle="round", zorder=2)
        for yi, iv in zip(y_pos, idx_gm):
            if iv is not None:
                ax1.plot(iv, yi - 0.18, marker="s", markersize=4.4, color=ms.SKY,
                         markeredgecolor="white", markeredgewidth=0.55, zorder=4,
                         label="Indexed" if yi == y_pos[0] else "_nolegend_")
        ax1.scatter(univ_gm, y_pos + 0.18, marker="D", s=22, color=ms.TEAL,
                    edgecolors="white", linewidths=0.55, zorder=4, label="Univ (21p)")
        ax1.errorbar(
            span_gm, y_pos, xerr=[span_lo, span_hi],
            fmt="o", markersize=5.6, color=ms.CORAL, markeredgecolor="white", markeredgewidth=0.7,
            ecolor=ms.CORAL_DK, elinewidth=1.05, capsize=2.2, zorder=5, label="Span-Safe (CI)",
        )
        for yi, sv, hi in zip(y_pos, span_gm, span_hi):
            ax1.text(sv + hi + 0.015, yi, f"{sv:.2f}×", va="center", ha="left",
                     fontsize=6.55, color=ms.CORAL_DK, fontweight="bold")
        ax1.set_xlim(0.95, 1.48); ax1.set_xticks([1.0, 1.1, 1.2, 1.3, 1.4])
        ax1.set_xlabel("Speedup over Component M1 (×)")
        ax1.set_title("Grouping ablation (vs. M1)", fontweight="bold", pad=20, fontsize=7.9)
        ax1.legend(loc="lower center", bbox_to_anchor=(0.48, 1.004), ncol=3, frameon=False,
                   fontsize=5.45, handlelength=0.95, columnspacing=0.72, handletextpad=0.45)

        # Circuit-level bootstrap intervals (95%).
        pub14_s83_rows = [r for r in S83["per_circuit_23_detail"] if r["family"] == "Public"]
        k230_ex_vals = [r["adcast_over_spansafe_exec_gm"] for r in pub14_s83_rows]
        k230_cv_vals = [r["adcast_over_spansafe_conv_gm"] for r in pub14_s83_rows]
        rng_cast = np.random.default_rng(20261123)
        idx_draws = rng_cast.integers(0, 14, (4000, 14))
        b_ex = sorted(gmean(k230_ex_vals[i] for i in draw) for draw in idx_draws)
        b_cv = sorted(gmean(k230_cv_vals[i] for i in draw) for draw in idx_draws)
        k230_ex_ci = [b_ex[100], b_ex[3900]]
        k230_cv_ci = [b_cv[100], b_cv[3900]]

        ax2.axvline(1.0, color=ms.SPINE, linestyle="--", linewidth=0.75, alpha=0.78, zorder=1)
        for yi, (_, key) in zip(y_pos, rows):
            if key == "k230_fp32":
                p_ex = S83["three_boot_aggregates"]["pub14_adcast_over_spansafe_exec"]["mean_3boot"]
                p_cv = S83["three_boot_aggregates"]["pub14_adcast_over_spansafe_conv"]["mean_3boot"]
                ex_lo, ex_hi = p_ex - k230_ex_ci[0], k230_ex_ci[1] - p_ex
                cv_lo, cv_hi = p_cv - k230_cv_ci[0], k230_cv_ci[1] - p_cv
                lbl_e, lbl_c = "Pure exec. (CI)", "With conv. (CI)"
            elif key.startswith("rv2_") and key.endswith("_fp32"):
                th = key.split("_")[1].upper()
                d_ex = r32[th]["public_14"]["span_safe_over_adapted_cast256_exec"]
                d_cv = r32[th]["public_14"]["span_safe_over_adapted_cast256_with_conv"]
                p_ex, p_cv = d_ex["gmean_speedup"], d_cv["gmean_speedup"]
                ex_lo, ex_hi = p_ex - d_ex["ci95"][0], d_ex["ci95"][1] - p_ex
                cv_lo, cv_hi = p_cv - d_cv["ci95"][0], d_cv["ci95"][1] - p_cv
                lbl_e, lbl_c = "_nolegend_", "_nolegend_"
            else:
                ax2.text(1.24, yi, "FP64 native (RVV port FP32)", va="center", ha="center",
                         fontsize=5.8, color=ms.MUTED, style="italic")
                continue
            ax2.plot([1.0, p_cv], [yi - 0.11, yi - 0.11], color=ms.CORAL_MD, lw=1.5, alpha=0.45, solid_capstyle="round", zorder=2)
            ax2.errorbar(p_ex, yi + 0.15, xerr=[[ex_lo], [ex_hi]], fmt="s", markersize=4.2, color=ms.SKY,
                         markeredgecolor="white", markeredgewidth=0.55, ecolor=ms.BLUE_MD,
                         elinewidth=0.85, capsize=1.9, zorder=4, label=lbl_e)
            ax2.errorbar(p_cv, yi - 0.11, xerr=[[cv_lo], [cv_hi]], fmt="o", markersize=5.3, color=ms.CORAL,
                         markeredgecolor="white", markeredgewidth=0.7, ecolor=ms.CORAL_DK,
                         elinewidth=1.05, capsize=2.1, zorder=5, label=lbl_c)
            ax2.text(p_cv + cv_hi + 0.018, yi - 0.11, f"{p_cv:.2f}×", va="center", ha="left",
                     fontsize=6.45, color=ms.CORAL_DK, fontweight="bold")
        ax2.set_xlim(0.76, 1.74); ax2.set_xticks([0.8, 1.0, 1.2, 1.4, 1.6])
        ax2.set_xlabel("Speedup over Adapted CAST (×)")
        ax2.set_title("Vs. Adapted CAST (RVV port)", fontweight="bold", pad=18, fontsize=7.9)
        ax2.legend(loc="lower center", bbox_to_anchor=(0.48, 1.002), ncol=2, frameon=False,
                   fontsize=5.45, handlelength=0.95, columnspacing=0.6)

        # Panel c
        ax3.axvline(1.0, color=ms.SPINE, linestyle="--", linewidth=0.75, alpha=0.78, zorder=1)
        q_gm, q_lo, q_hi = [], [], []
        for _, key in rows:
            if key == "k230_fp32":
                dq = k32["span_safe_over_gcc15_qsim_f3"]
            elif key == "k230_fp64":
                dq = k64["span_safe_over_gcc15_qsim_f3"]
            elif key.startswith("rv2_") and key.endswith("_fp32"):
                th = key.split("_")[1].upper()
                dq = r32[th]["public_14"]["span_safe_over_gcc15_omp_qsim_f3"]
            else:
                dq = r64["1T"]["public_14"]["span_safe_over_gcc15_omp_qsim_f3"]
            q_gm.append(dq["gmean_speedup"])
            q_lo.append(dq["gmean_speedup"] - dq["ci95"][0])
            q_hi.append(dq["ci95"][1] - dq["gmean_speedup"])

        for yi, qv in zip(y_pos, q_gm):
            ax3.plot([1.0, qv], [yi, yi], color=ms.BLUE_MD, lw=1.6, alpha=0.45, solid_capstyle="round", zorder=2)
        ax3.errorbar(q_gm, y_pos, xerr=[q_lo, q_hi], fmt="o", markersize=5.6, color=ms.BLUE,
                     markeredgecolor="white", markeredgewidth=0.7, ecolor=ms.BLUE_DK,
                     elinewidth=1.05, capsize=2.2, zorder=5, label="CoRVQ-Span-Safe (95% CI)")
        for yi, qv, hi in zip(y_pos, q_gm, q_hi):
            ax3.text(qv + hi + 0.14, yi, f"{qv:.2f}×", va="center", ha="left",
                     fontsize=6.55, color=ms.BLUE_DK, fontweight="bold")
        ax3.set_xlim(0.75, 6.95); ax3.set_xticks([1, 2, 4, 6])
        ax3.set_xlabel("Speedup over GCC 15 qsim (×)")
        ax3.set_title("Vs. GCC 15 qsim (1T / OMP)", fontweight="bold", pad=18, fontsize=7.9)
        ax3.legend(loc="lower center", bbox_to_anchor=(0.48, 1.002), ncol=1, frameon=False,
                   fontsize=5.55, handlelength=0.95)

        ms.save_dual(fig, "Figure5_ablation_baselines")
        print("Saved Figure 5")


# Figure 6 — Component size and scaling
def spearman(xs, ys):
    def ranks(values):
        # Assign equal observations the mean of their ranks.
        return [sum(y < x for y in values) + (values.count(x) + 1) / 2 for x in values]
    return correlation(ranks(xs), ranks(ys))


def parse_s83_59_circuits():
    # The 23 repeated circuits have three-boot summaries. The other 36
    # constructed circuits have first-boot ABBA observations.
    res = {}
    for cid, d in DET23.items():
        r_safe = d["m1_over_spansafe_gm"]
        res[cid] = (r_safe / d["corvq_over_spansafe_gm"], r_safe)

    raw_p = PD / "k230_boot1_59circuits_raw.jsonl"
    blocks = defaultdict(dict)
    for ln in raw_p.read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        r = json.loads(ln)
        if r["schema"] != "s83-obs" or r["left"] != "component_m1":
            continue
        key = (r["id"], r["right"], r["block"])
        pos = r["position"]
        if pos in blocks[key] or pos not in range(4) or r["correct"] is not True:
            raise ValueError(f"Invalid K230 observation {key}, position {pos}")
        blocks[key][pos] = r["execute_ns"]

    extra = {cid for cid, _, _ in blocks}
    if len(res) != 23 or len(extra) != 36 or extra.intersection(res):
        raise ValueError("Expected disjoint sets of 23 and 36 circuits for Figure 6")
    for cid in sorted(extra):
        speeds = []
        for mode in ("corvq_fixed", "corvq_span_safe"):
            ratios = []
            for b in range(10):
                pm = blocks[cid, mode, b]
                if len(pm) != 4:
                    raise ValueError(f"Incomplete K230 block {cid}/{mode}/{b}")
                ratios.append(math.sqrt(pm[0] * pm[3] / (pm[1] * pm[2])))
            speeds.append(gmean(ratios))
        res[cid] = tuple(speeds)
    return res


def make_figure6():
    k230_struct = {r["id"]: r for r in STRUCT_59 if r["board"] == "k230" and r["threads"] == 1}
    sp59 = parse_s83_59_circuits()
    if set(k230_struct) != set(sp59):
        raise ValueError("Figure 6 structure and timing IDs differ")
    rho = spearman([k230_struct[c]["eligible_share"] for c in DET23], [sp59[c][1] for c in DET23])

    fam_bins = defaultdict(lambda: {"M4": 0, "M2": 0, "fb": 0, "tot": 0})
    for cid, sr in k230_struct.items():
        fk = "Public (14)" if sr["cohort"] == "public" else ("MaxCut QAOA (15)" if "qaoa" in cid else ("Random Pair (15)" if "pair" in cid else "2D Grid (15)"))
        fam_bins[fk]["M4"] += sr["M4"]; fam_bins[fk]["M2"] += sr["M2"]
        fam_bins[fk]["fb"] += sr["fallback"]; fam_bins[fk]["tot"] += sr["total"]

    cov_fsim = S84["s84_b_universal_21_coverage_fp32"]["unseen_fsim"]
    fam_bins["Hubbard fSim (3, Univ)"] = {
        "M4": 0, "M2": cov_fsim["univ_hits"],
        "fb": cov_fsim["fused_ops"] - cov_fsim["univ_hits"], "tot": cov_fsim["fused_ops"],
    }
    order_fams = ["Hubbard fSim (3, Univ)", "Public (14)", "MaxCut QAOA (15)", "Random Pair (15)", "2D Grid (15)"]

    with plt.rc_context(ms.RC_MINIMAL):
        fig, (ax_a, ax_b) = plt.subplots(
            1, 2, figsize=(7.45, 3.30),
            gridspec_kw={"width_ratios": [1.08, 1.24], "wspace": 0.22},
            layout="constrained",
        )
        ms.despine_ax(ax_a, grid_axis="x")
        ms.despine_ax(ax_b, grid_axis="both")
        ms.add_panel_label(ax_a, "a", x=-0.34, y=1.14)
        ms.add_panel_label(ax_b, "b", x=-0.13, y=1.14)

        y_f = np.arange(len(order_fams))[::-1]
        m4_pct = [100.0 * fam_bins[f]["M4"] / fam_bins[f]["tot"] for f in order_fams]
        m2_pct = [100.0 * fam_bins[f]["M2"] / fam_bins[f]["tot"] for f in order_fams]
        fb_pct = [100.0 * fam_bins[f]["fb"] / fam_bins[f]["tot"] for f in order_fams]

        bh = 0.54
        ax_a.barh(y_f, m4_pct, height=bh, color=ms.BLUE, edgecolor="white", lw=0.9, label="M4 (k ≤ 2)", zorder=3)
        ax_a.barh(y_f, m2_pct, left=m4_pct, height=bh, color=ms.TEAL, edgecolor="white", lw=0.9, label="M2 / Univ (3 ≤ k ≤ 6)", zorder=3)
        ax_a.barh(y_f, fb_pct, left=np.array(m4_pct) + np.array(m2_pct), height=bh, color=ms.MIST_LT, edgecolor="white", lw=0.9, label="Coupled (k = 8)", zorder=3)

        for yi, p4, p2, pf in zip(y_f, m4_pct, m2_pct, fb_pct):
            if p4 >= 16:
                ax_a.text(p4 / 2, yi, f"{p4:.1f}%", ha="center", va="center", fontsize=6.3, fontweight="bold", color="white", zorder=4)
            if p2 >= 16:
                ax_a.text(p4 + p2 / 2, yi, f"{p2:.1f}%", ha="center", va="center", fontsize=6.3, fontweight="bold", color="white", zorder=4)
            if pf >= 22:
                ax_a.text(p4 + p2 + pf / 2, yi, f"{pf:.1f}%", ha="center", va="center", fontsize=6.2, color=ms.SLATE, zorder=4)
            elig_tot = p4 + p2
            ax_a.text(103.5, yi, f"{elig_tot:.1f}%", ha="left", va="center", fontsize=6.3,
                      fontweight="bold" if elig_tot >= 50 else "normal",
                      color=ms.TEAL_DK if elig_tot >= 50 else ms.MUTED)

        ax_a.text(103.5, 4.58, "k ≤ 6", ha="left", va="bottom", fontsize=5.75, color=ms.MUTED)
        ax_a.set_yticks(y_f); ax_a.set_yticklabels(order_fams, fontsize=6.85, color=ms.INK)
        ax_a.set_xlim(0, 118); ax_a.set_xticks([0, 25, 50, 75, 100])
        ax_a.set_xlabel("Fused operator occurrences (%)")
        ax_a.set_title("Static component-width census (F = 3)", fontweight="bold", pad=28, fontsize=7.9)
        ax_a.legend(loc="lower center", bbox_to_anchor=(0.44, 1.022), ncol=3, frameon=False,
                    fontsize=5.45, handlelength=0.9, columnspacing=0.55, handletextpad=0.25)

        ax_b.axvline(20, color=ms.RULE, linestyle=":", lw=0.85, zorder=1)
        ax_b.text(8, 1.055, "Dense", ha="center", va="bottom", fontsize=5.6, style="italic", color=ms.MUTED)
        ax_b.text(98, 1.015, "Structured", ha="right", va="bottom", fontsize=5.6, style="italic", color=ms.MUTED)
        ax_b.axhline(1.0, color=ms.SPINE, linestyle="--", linewidth=0.72, alpha=0.78, zorder=1)

        fam_styles = {
            "public": ("Public (14)", "o", ms.CORAL),
            "qaoa": ("QAOA (15)", "^", ms.TEAL),
            "pair": ("Pair (15)", "s", ms.SKY),
            "grid": ("Grid (15)", "D", ms.VIOLET),
        }
        xs_all, ys_safe_all = [], []
        seen_lbl = set()
        for cid, sr in sorted(k230_struct.items()):
            r_fix, r_safe = sp59[cid]
            elig = 100.0 * sr["eligible_share"]
            fk = "public" if sr["cohort"] == "public" else ("qaoa" if "qaoa" in cid else ("pair" if "pair" in cid else "grid"))
            lbl, mk, col = fam_styles[fk]
            if abs(r_safe - r_fix) > 0.012:
                ax_b.plot([elig, elig], [r_fix, r_safe], color=col, lw=0.75, alpha=0.38, zorder=2)
                ax_b.scatter([elig], [r_fix], marker=mk, s=16, facecolor="white", edgecolor=col, linewidths=0.8, alpha=0.82, zorder=3)
            ax_b.scatter([elig], [r_safe], marker=mk, s=28, color=col, edgecolors="white", linewidths=0.6, zorder=4,
                         label=lbl if fk not in seen_lbl else "_nolegend_")
            seen_lbl.add(fk); xs_all.append(elig); ys_safe_all.append(r_safe)

        coef = np.polyfit(xs_all, ys_safe_all, 1)
        xt = np.linspace(0, 100, 100)
        ax_b.plot(xt, np.polyval(coef, xt), color=ms.SLATE, linestyle="-.", lw=0.95, alpha=0.58, zorder=1, label="Span-Safe trend")
        ax_b.scatter([], [], marker="o", s=16, facecolor="white", edgecolor=ms.SLATE, linewidths=0.8, label="Fixed CoRVQ")

        # Summary statistics
        ax_b.text(0.03, 0.94, f"Spearman ρ = {rho:.2f}\n(23-circuit Span-Safe)", transform=ax_b.transAxes,
                  ha="left", va="top", fontsize=5.85, color=ms.SLATE, linespacing=1.25)

        for cid, txt, tx, ty, rad in [
            ("multiplier_n15--multiplier_n15", "mul-15", 54.0, 1.494, -0.05),
            ("bv_n14--bv_n14", "bv-14", 39.0, 1.434, 0.04),
            ("qft_n18--qft_n18", "qft-18", 41.0, 1.376, -0.10),
        ]:
            ex = 100.0 * k230_struct[cid]["eligible_share"]
            _, sy = sp59[cid]
            ax_b.annotate(f"{txt} ({sy:.2f}\u00d7)", (ex, sy), xytext=(tx, ty), fontsize=6.0, fontweight="bold", color=ms.CORAL_DK,
                          arrowprops=dict(arrowstyle="-", lw=0.65, color=ms.CORAL_MD, connectionstyle=f"arc3,rad={rad}"), zorder=5)

        ax_b.set_xlim(-4, 105); ax_b.set_ylim(0.97, 1.535)
        ax_b.set_xlabel("Eligible disconnected operators (%)")
        ax_b.set_ylabel("Speedup over Component M1 (×)")
        ax_b.set_title("59-circuit scaling (K230)", fontweight="bold", pad=28, fontsize=7.9)
        ax_b.legend(loc="lower center", bbox_to_anchor=(0.48, 1.006), ncol=3, frameon=False,
                    fontsize=5.35, handlelength=0.9, columnspacing=0.55, labelspacing=0.14)

        ms.save_dual(fig, "Figure6_connectivity_scaling")
        print("Saved Figure 6")


# Figure 7 — Per-circuit speedups
def make_figure7():
    ckpts = [
        ("adder_n10--adder_n10", "adder-10"),
        ("bigadder_n18--bigadder_n18", "bigadder-18"),
        ("bv_n14--bv_n14", "bv-14"),
        ("bv_n19--bv_n19", "bv-19"),
        ("dnn_n8--dnn_n8", "dnn-8*"),
        ("dnn_n16--dnn_n16", "dnn-16*"),
        ("gcm_n13--gcm_h6", "gcm-13"),
        ("ising_n10--ising_n10", "ising-10"),
        ("multiplier_n15--multiplier_n15", "multiplier-15"),
        ("multiply_n13--multiply_n13", "multiply-13"),
        ("qft_n18--qft_n18", "qft-18"),
        ("qram_n20--qram_n20", "qram-20"),
        ("sat_n11--sat_n11", "sat-11"),
        ("vqe_uccsd_n8--vqe_uccsd_n8", "vqe-uccsd-8"),
    ]
    row_labels = [lbl for _, lbl in ckpts]

    k32 = S84["s84_b_and_c_fp32_k230_speedups"]["public_14"]
    k64 = S84["s84_a_fp64_k230_speedups"]["public_14"]
    r32 = S85_SUM["fp32_speedups_by_threads"]
    r64 = S85_SUM["fp64_speedups_by_threads"]

    cols_a = ["1T\nFP32", "1T\nFP64", "1T\nFP32", "2T\nFP32", "4T\nFP32", "1T\nFP64"]
    mat_a = np.zeros((14, len(cols_a)))
    for ri, (cid, _) in enumerate(ckpts):
        mat_a[ri, 0] = DET23[cid]["m1_over_spansafe_gm"]
        mat_a[ri, 1] = k64["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 2] = r32["1T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 3] = r32["2T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 4] = r32["4T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 5] = r64["1T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
    gm_a = np.array([[gmean(mat_a[:, c]) for c in range(len(cols_a))]])

    cols_b = ["K230\n1T", "RV2\n1T", "RV2\n4T", "K230\n1T", "RV2\n1T"]
    mat_b = np.zeros((14, len(cols_b)))
    for ri, (cid, _) in enumerate(ckpts):
        mat_b[ri, 0] = DET23[cid]["adcast_over_spansafe_conv_gm"]
        mat_b[ri, 1] = r32["1T"]["public_14"]["span_safe_over_adapted_cast256_with_conv"]["per_case"][cid]["speedup"]
        mat_b[ri, 2] = r32["4T"]["public_14"]["span_safe_over_adapted_cast256_with_conv"]["per_case"][cid]["speedup"]
        mat_b[ri, 3] = k32["span_safe_over_gcc15_qsim_f3"]["per_case"][cid]["speedup"]
        mat_b[ri, 4] = r32["1T"]["public_14"]["span_safe_over_gcc15_omp_qsim_f3"]["per_case"][cid]["speedup"]
    gm_b = np.array([[gmean(mat_b[:, c]) for c in range(len(cols_b))]])

    with plt.rc_context(ms.RC_MINIMAL):
        fig = plt.figure(figsize=(7.45, 4.78), facecolor="white")
        gs = fig.add_gridspec(
            3, 2,
            height_ratios=[14.0, 1.18, 0.46],
            width_ratios=[6.0, 5.0],
            hspace=0.055, wspace=0.085,
            left=0.132, right=0.986, top=0.818, bottom=0.098,
        )
        ax_a = fig.add_subplot(gs[0, 0]); ax_b = fig.add_subplot(gs[0, 1])
        ax_ga = fig.add_subplot(gs[1, 0]); ax_gb = fig.add_subplot(gs[1, 1])
        ax_cba = fig.add_subplot(gs[2, 0]); ax_cbb = fig.add_subplot(gs[2, 1])

        for ax_cb in (ax_cba, ax_cbb):
            p = ax_cb.get_position()
            ax_cb.set_position([p.x0 + 0.015, p.y0 - 0.024, p.width - 0.030, p.height * 0.70])

        fig.text(0.016, 0.966, "a", fontsize=11.0, fontweight="bold", color=ms.INK_DARK, va="top")
        fig.text(0.560, 0.966, "b", fontsize=11.0, fontweight="bold", color=ms.INK_DARK, va="top")

        def style_hm(ax, nrows, ncols, show_top=False, cols=None, show_y=False, ylbls=None, frame_col=None):
            for sp in ax.spines.values():
                if frame_col:
                    sp.set_visible(True); sp.set_color(frame_col); sp.set_linewidth(0.85)
                else:
                    sp.set_visible(False)
            ax.set_xticks(np.arange(-0.5, ncols, 1), minor=True)
            ax.set_yticks(np.arange(-0.5, nrows, 1), minor=True)
            ax.grid(which="minor", color="white", linestyle="-", linewidth=1.65)
            ax.tick_params(which="minor", bottom=False, left=False, top=False, right=False)
            if show_top and cols:
                ax.set_xticks([])
                for ci, clbl in enumerate(cols):
                    ax.text(ci, -0.78, clbl, ha="center", va="bottom", fontsize=6.4, color=ms.SLATE, clip_on=False)
            else:
                ax.set_xticks([])
            if show_y and ylbls:
                ax.set_yticks(np.arange(nrows))
                ax.set_yticklabels(ylbls, fontsize=6.95, color=ms.INK)
                ax.tick_params(axis="y", which="major", left=False, pad=4)
            else:
                ax.set_yticks([])

        im_a = ax_a.imshow(mat_a, cmap=ms.MINIMAL_PANEL_A_CMAP, vmin=0.95, vmax=1.52, aspect="auto")
        style_hm(ax_a, 14, 6, show_top=True, cols=cols_a, show_y=True, ylbls=row_labels)
        for r in range(14):
            for c in range(6):
                v = mat_a[r, c]
                ax_a.text(c, r, f"{v:.2f}", ha="center", va="center", fontsize=6.65,
                          color="white" if v >= 1.38 else ms.INK)
        ax_a.axvline(1.5, color="white", linewidth=3.4)

        ax_ga.imshow(gm_a, cmap=ms.MINIMAL_PANEL_A_CMAP, vmin=0.95, vmax=1.52, aspect="auto")
        style_hm(ax_ga, 1, 6, show_y=True, ylbls=["Public-14 GM"], frame_col=ms.BLUE_MD)
        ax_ga.get_yticklabels()[0].set_fontweight("bold"); ax_ga.get_yticklabels()[0].set_color(ms.INK_DARK)
        for c in range(6):
            v = gm_a[0, c]
            ax_ga.text(c, 0, f"{v:.2f}", ha="center", va="center", fontsize=6.75, fontweight="bold",
                       color="white" if v >= 1.38 else ms.INK_DARK)
        ax_ga.axvline(1.5, color="white", linewidth=3.4)

        ax_a.plot([-0.38, 1.38], [-1.92, -1.92], color=ms.BLUE_MD, lw=1.0, clip_on=False)
        ax_a.text(0.5, -2.08, "128-bit K230", ha="center", va="bottom", fontsize=6.6, fontweight="bold", color=ms.BLUE_DK, clip_on=False)
        ax_a.plot([1.62, 5.38], [-1.92, -1.92], color=ms.BLUE_MD, lw=1.0, clip_on=False)
        ax_a.text(3.5, -2.08, "256-bit RV2", ha="center", va="bottom", fontsize=6.6, fontweight="bold", color=ms.BLUE_DK, clip_on=False)
        ax_a.text(2.5, -3.02, "CoRVQ-Span-Safe / Component M1", ha="center", va="bottom",
                  fontsize=8.2, fontweight="bold", color=ms.INK_DARK, clip_on=False)
        ax_a.set_ylim(13.5, -0.5)

        log_b = np.log2(mat_b); log_gb = np.log2(gm_b)
        norm_b = TwoSlopeNorm(vmin=-0.88, vcenter=0.0, vmax=2.65)
        im_b = ax_b.imshow(log_b, cmap=ms.MINIMAL_DIV_CMAP, norm=norm_b, aspect="auto")
        style_hm(ax_b, 14, 5, show_top=True, cols=cols_b, show_y=False)
        for r in range(14):
            for c in range(5):
                v, lv = mat_b[r, c], log_b[r, c]
                ax_b.text(c, r, f"{v:.2f}", ha="center", va="center", fontsize=6.65,
                          color="white" if (lv >= 1.65 or lv <= -0.55) else ms.INK)
        ax_b.axvline(2.5, color="white", linewidth=3.4)

        ax_gb.imshow(log_gb, cmap=ms.MINIMAL_DIV_CMAP, norm=norm_b, aspect="auto")
        style_hm(ax_gb, 1, 5, show_y=False, frame_col=ms.BLUE_MD)
        for c in range(5):
            v, lv = gm_b[0, c], log_gb[0, c]
            ax_gb.text(c, 0, f"{v:.2f}", ha="center", va="center", fontsize=6.75, fontweight="bold",
                       color="white" if (lv >= 1.65 or lv <= -0.55) else ms.INK_DARK)
        ax_gb.axvline(2.5, color="white", linewidth=3.4)

        ax_b.plot([-0.38, 2.38], [-1.92, -1.92], color=ms.CORAL_MD, lw=1.0, clip_on=False)
        ax_b.text(1.0, -2.08, "vs. Adapted CAST (conv)", ha="center", va="bottom", fontsize=6.6, fontweight="bold", color=ms.CORAL_DK, clip_on=False)
        ax_b.plot([2.62, 4.38], [-1.92, -1.92], color=ms.BLUE_MD, lw=1.0, clip_on=False)
        ax_b.text(3.5, -2.08, "vs. GCC 15 qsim (F = 3)", ha="center", va="bottom", fontsize=6.6, fontweight="bold", color=ms.BLUE_DK, clip_on=False)
        ax_b.text(2.0, -3.02, "Vs. Adapted CAST (port) & qsim", ha="center", va="bottom",
                  fontsize=8.2, fontweight="bold", color=ms.INK_DARK, clip_on=False)
        ax_b.set_ylim(13.5, -0.5)

        cb_a = fig.colorbar(im_a, cax=ax_cba, orientation="horizontal")
        cb_a.outline.set_edgecolor(ms.RULE); cb_a.outline.set_linewidth(0.6)
        cb_a.set_ticks([0.95, 1.0, 1.1, 1.2, 1.3, 1.4, 1.5])
        cb_a.set_ticklabels(["0.95×", "1.0×", "1.1×", "1.2×", "1.3×", "1.4×", "1.5×"])
        cb_a.ax.tick_params(labelsize=6.25, length=2.2, width=0.5, colors=ms.SLATE)
        cb_a.set_label("Matched grouping speedup (×)", fontsize=6.8, color=ms.SLATE, labelpad=2.5)

        cb_b = fig.colorbar(im_b, cax=ax_cbb, orientation="horizontal", ticks=np.log2([0.6, 1.0, 1.5, 2.5, 5.0]))
        cb_b.outline.set_edgecolor(ms.RULE); cb_b.outline.set_linewidth(0.6)
        cb_b.ax.set_xticklabels(["0.6×", "1.0×", "1.5×", "2.5×", "5.0×"])
        cb_b.ax.tick_params(labelsize=6.25, length=2.2, width=0.5, colors=ms.SLATE)
        cb_b.set_label("Speedup over external baseline (×, log scale)", fontsize=6.8, color=ms.SLATE, labelpad=2.5)

        ms.save_dual(fig, "Figure7_per_circuit_heatmap")
        print("Saved Figure 7")


if __name__ == "__main__":
    make_figure4()
    make_figure5()
    make_figure6()
    make_figure7()
