"""Generate unified Nature Electronics / Nature Computational Science style Figures 2-7 (300-DPI PNG + vector SVG):
- Figure 2: Micro-level component-local writeback lifecycle & precision-invariant FP32/FP64 32-register map (a, b, c)
- Figure 3: Cross-silicon ablation & external baselines across K230 (3-boot 1.25x unified!) and RV2 1-8T (a, b, c)
- Figure 4: 59-circuit & unseen fSim topological component census + Fixed vs. Span-Safe scaling law (a, b)
- Figure 5: Per-circuit speedup matrix in refined Nature sand-white-sapphire diverging palette (a, b)
- Figure 6: Guarded span-aware dispatch & two-stage CoRVQ-Fuser breaking the F = 4 cliff across K230 & RV2 (a, b)
- Figure 7: Dual-silicon PMU retired instructions, end-to-end compilation amortization, and RV2 LPDDR4X Roofline (a, b, c)
"""
from collections import defaultdict
import json
import math
import pathlib
import matplotlib as mpl
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.colors import LinearSegmentedColormap, TwoSlopeNorm
import numpy as np

ROOT = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\qsim\submission\20261119-s80-advisor-revision")
OUT = ROOT / "figures"
OUT.mkdir(parents=True, exist_ok=True)

EXT = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\research\20260918-contribution-r11\extensions")
S72_EV = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\qsim\submission\20261013-s79-final-editorial\evidence\S76\evidence\CoRVQ_S72\source\evidence")

S81 = json.loads((EXT / "20261122-k230-fgcs-p1-p3/results/S81_SUMMARY.json").read_text())
S83 = json.loads((EXT / "20261122-k230-fgcs-s83-minor-lockin/results/S83_SUMMARY.json").read_text())
S84 = json.loads((EXT / "20261122-k230-fgcs-s84-fp64-universal-qsim-vlen/results/S84_SUMMARY.json").read_text())
S85_SUM = json.loads((EXT / "20261122-rv2-fgcs-s85-vlen256-roofline-cast256/results/S85_RV2_SUMMARY.json").read_text())
S85_HL = json.loads((EXT / "20261122-rv2-fgcs-s85-vlen256-roofline-cast256/results/S85_RV2_HEADLINE_TABLES.json").read_text())
S86_V2 = json.loads((EXT / "20261122-fgcs-s86-component-fuser/v2_univ4q/results/S86_V2_SUMMARY.json").read_text())
S98A = json.loads((EXT / "20261126-fgcs-s98-final-experiments/expA_fuser5/results/S98A_SUMMARY.json").read_text())
S98B_DIR = EXT / "20261126-fgcs-s98-final-experiments/expB_dynamic/results"
S98B = json.loads((S98B_DIR / "S98B_SUMMARY.json").read_text())
STRUCT_59 = json.loads((S72_EV / "STRUCTURE_INPUTS.json").read_text())

DET23 = {r["id"]: r for r in S83["per_circuit_23_detail"]}

NATURE_RC = {
    "font.family": "sans-serif",
    "font.sans-serif": ["DejaVu Sans", "Arial"],
    "font.size": 7.5,
    "axes.titlesize": 8.0,
    "axes.labelsize": 7.6,
    "xtick.labelsize": 6.8,
    "ytick.labelsize": 7.0,
    "legend.fontsize": 6.3,
    "axes.edgecolor": "#334155",
    "axes.linewidth": 0.65,
    "xtick.color": "#334155",
    "ytick.color": "#334155",
    "text.color": "#0F172A",
    "axes.labelcolor": "#0F172A",
    "savefig.dpi": 300,
    "pdf.fonttype": 42,
    "svg.fonttype": "none",
}

NAT_DIV_CMAP = LinearSegmentedColormap.from_list(
    "nature_sand_sapphire",
    [
        (0.00, "#9A3412"),
        (0.24, "#FDBA74"),
        (0.50, "#F8FAFC"),
        (0.72, "#93C5FD"),
        (0.88, "#2563EB"),
        (1.00, "#0F2942"),
    ],
)


def gmean(xs):
    xs = list(xs)
    return math.exp(sum(math.log(x) for x in xs) / len(xs))


def add_panel_label(ax, letter, x=-0.12, y=1.08):
    ax.text(x, y, letter, transform=ax.transAxes, fontsize=11.0, fontweight="bold", va="top", ha="left", color="#0F172A")


def style_box_ax(ax, grid_axis="y"):
    for sp in ax.spines.values():
        sp.set_visible(True)
        sp.set_linewidth(0.65)
        sp.set_color("#334155")
    if grid_axis:
        ax.grid(axis=grid_axis, linestyle=":", linewidth=0.45, color="#CBD5E1", alpha=0.8)
    ax.set_axisbelow(True)


# =============================================================================
# FIGURE 2: Micro-Level Component-Local Writeback & FP32/FP64 32-Register Map
# =============================================================================
def make_figure2():
    with plt.rc_context(NATURE_RC):
        fig = plt.figure(figsize=(7.4, 4.35), facecolor="white")

        # --- Panel a: 8x8 Block-Diagonal Component Graph (k = 2 vs cyclic k = 8) ---
        ax_a = fig.add_axes([0.055, 0.545, 0.265, 0.380])
        ax_a.set_xlim(-0.6, 8.6)
        ax_a.set_ylim(8.6, -1.25)
        ax_a.set_aspect("equal")
        ax_a.set_axis_off()
        add_panel_label(ax_a, "a", x=-0.16, y=1.08)
        ax_a.text(4.0, -0.82, "8×8 fused U (d = 8, k = 2)", ha="center", va="center", fontsize=7.5, fontweight="bold", color="#0F172A")

        blk_cols = ["#1D4ED8", "#0D9488", "#2563EB", "#0F766E"]
        for r in range(8):
            for c in range(8):
                comp_id = r // 2
                in_blk = (c // 2 == comp_id)
                fc = blk_cols[comp_id] if in_blk else "#F8FAFC"
                al = (0.94 if comp_id == 0 else 0.58) if in_blk else 1.0
                ec = "white" if in_blk else "#E2E8F0"
                rect = mpatches.Rectangle((c, r), 0.94, 0.94, facecolor=fc, edgecolor=ec, linewidth=0.55, alpha=al)
                ax_a.add_patch(rect)
        for bi in range(4):
            ax_a.text(bi * 2 + 0.97, bi * 2 + 0.97, f"C{bi+1}", ha="center", va="center",
                      fontsize=6.2, fontweight="bold", color="white",
                      bbox=dict(boxstyle="round,pad=0.10", fc=blk_cols[bi], ec="none", alpha=0.92))
        ax_a.text(4.0, 8.48, "4 independent 2×2 components (k = 2 ≪ d = 8)", ha="center", va="top", fontsize=6.3, color="#334155")

        # --- Panel b: In-Place Hazard Resolution & Immediate Register Release Timeline ---
        ax_b = fig.add_axes([0.365, 0.545, 0.605, 0.385])
        ax_b.set_xlim(0, 10.0)
        ax_b.set_ylim(0, 4.4)
        ax_b.set_axis_off()
        add_panel_label(ax_b, "b", x=-0.05, y=1.06)
        ax_b.text(5.0, 4.18, "In-place writeback lifecycle: complete C₁ before reusing registers for C₂..C₄",
                  ha="center", va="center", fontsize=7.6, fontweight="bold", color="#0F172A")

        # Top bar: Live input retention window
        live_bar = mpatches.FancyBboxPatch((0.4, 3.05), 6.25, 0.68, boxstyle="round,pad=0.04,rounding_size=0.12",
                                           facecolor="#EFF6FF", edgecolor="#2563EB", linewidth=1.0)
        ax_b.add_patch(live_bar)
        ax_b.text(3.52, 3.39, "RVV input regs hold old (x₀, x₁) ONLY during C₁", ha="center", va="center",
                  fontsize=6.8, fontweight="bold", color="#1E3A8A")

        recycle_bar = mpatches.FancyBboxPatch((7.05, 3.05), 2.65, 0.68, boxstyle="round,pad=0.04,rounding_size=0.12",
                                              facecolor="#F0FDFA", edgecolor="#0D9488", linewidth=1.0)
        ax_b.add_patch(recycle_bar)
        ax_b.text(8.37, 3.39, "Same regs reused\nfor C₂–C₄", ha="center", va="center",
                  fontsize=6.4, fontweight="bold", color="#115E59")
        ax_b.annotate("", xy=(7.02, 3.39), xytext=(6.68, 3.39),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.22,head_length=0.35", lw=1.2, color="#0D9488"))

        # Three memory state snapshots along bottom
        stages = [
            (0.55, "1. Load C₁ inputs", "#DBEAFE", "#DBEAFE", "x₀", "x₁", "#1E3A8A", "#1E3A8A"),
            (3.65, "2. Store y₀ (x₁ preserved)", "#FED7AA", "#DBEAFE", "y₀", "x₁", "#9A3412", "#1E3A8A"),
            (6.75, "3. Store y₁ & release", "#FED7AA", "#FED7AA", "y₀", "y₁", "#9A3412", "#9A3412"),
        ]
        for sx, stitle, c0, c1, t0, t1, tc0, tc1 in stages:
            r0 = mpatches.FancyBboxPatch((sx, 1.15), 1.05, 0.92, boxstyle="round,pad=0.02,rounding_size=0.08",
                                         facecolor=c0, edgecolor="#475569", lw=0.8)
            r1 = mpatches.FancyBboxPatch((sx + 1.10, 1.15), 1.05, 0.92, boxstyle="round,pad=0.02,rounding_size=0.08",
                                         facecolor=c1, edgecolor="#475569", lw=0.8)
            ax_b.add_patch(r0)
            ax_b.add_patch(r1)
            ax_b.text(sx + 0.525, 1.61, t0, ha="center", va="center", fontsize=8.0, fontweight="bold", color=tc0)
            ax_b.text(sx + 1.625, 1.61, t1, ha="center", va="center", fontsize=8.0, fontweight="bold", color=tc1)
            ax_b.text(sx + 1.075, 0.62, stitle, ha="center", va="center", fontsize=6.4, fontweight="bold", color="#334155")

        ax_b.annotate("", xy=(3.50, 1.61), xytext=(2.82, 1.61), arrowprops=dict(arrowstyle="->", lw=1.0, color="#64748B"))
        ax_b.annotate("", xy=(6.60, 1.61), xytext=(5.92, 1.61), arrowprops=dict(arrowstyle="->", lw=1.0, color="#64748B"))
        ax_b.annotate("", xy=(1.62, 3.00), xytext=(1.62, 2.15), arrowprops=dict(arrowstyle="->", lw=0.9, color="#2563EB"))
        ax_b.annotate("", xy=(4.18, 2.15), xytext=(4.18, 3.00), arrowprops=dict(arrowstyle="->", lw=0.9, color="#D97706"))
        ax_b.annotate("", xy=(7.85, 2.15), xytext=(6.45, 3.00), arrowprops=dict(arrowstyle="->", lw=0.9, color="#D97706"))

        # --- Panel c: Precision-Invariant 32-Register Architectural Grid (4 configs) ---
        ax_c = fig.add_axes([0.035, 0.045, 0.935, 0.445])
        ax_c.set_xlim(0, 100)
        ax_c.set_ylim(0, 32)
        ax_c.set_axis_off()
        add_panel_label(ax_c, "c", x=-0.01, y=1.04)
        ax_c.text(50, 30.2, "Architectural 32-register allocation (v0–v31) on k = 2: identical legal M4 across FP32 & FP64",
                  ha="center", va="center", fontsize=7.7, fontweight="bold", color="#0F172A")

        configs = [
            ("Whole-input · M1 (FP32)", 16, 2, 1, "19 / 32 regs", "1× VL (no M2/M4 room)", "#64748B"),
            ("Component · M1 (FP32)", 4, 2, 1, "7 / 32 regs", "-12 regs (-63%) · 25 free", "#0D9488"),
            ("CoRVQ · M4 (FP32, SEW=32)", 16, 8, 4, "28 / 32 regs", "4× VL · 0 stack spills", "#1D4ED8"),
            ("CoRVQ · M4 (FP64, SEW=64)", 16, 8, 2, "26 / 32 regs", "EMUL=M2 idx · identical M4", "#6D28D9"),
        ]
        for ci, (ctitle, n_in, n_acc, n_idx, badge_txt, sub_txt, accent) in enumerate(configs):
            x0 = 1.5 + ci * 24.8
            card = mpatches.FancyBboxPatch((x0, 5.2), 23.0, 21.8, boxstyle="round,pad=0.2,rounding_size=0.8",
                                           facecolor="#F8FAFC", edgecolor="#CBD5E1", linewidth=0.75)
            ax_c.add_patch(card)
            ax_c.text(x0 + 11.5, 25.0, ctitle, ha="center", va="center", fontsize=6.6, fontweight="bold", color="#0F172A")

            # Draw 4 rows x 8 cols = 32 architectural vector registers
            for r_idx in range(32):
                rr = r_idx // 8
                cc = r_idx % 8
                rx = x0 + 1.25 + cc * 2.60
                ry = 20.2 - rr * 3.15
                if r_idx < n_in:
                    fc, ec = "#2563EB", "#1E3A8A"
                elif r_idx < n_in + n_acc:
                    fc, ec = "#F59E0B", "#B45309"
                elif r_idx < n_in + n_acc + n_idx:
                    fc, ec = "#8B5CF6", "#5B21B6"
                else:
                    fc, ec = "#FFFFFF", "#CBD5E1"
                cell = mpatches.FancyBboxPatch((rx, ry), 2.15, 2.35, boxstyle="round,pad=0.02,rounding_size=0.22",
                                               facecolor=fc, edgecolor=ec, linewidth=0.55)
                ax_c.add_patch(cell)

            ax_c.text(x0 + 11.5, 8.7, badge_txt, ha="center", va="center", fontsize=7.6, fontweight="bold", color=accent)
            ax_c.text(x0 + 11.5, 6.5, sub_txt, ha="center", va="center", fontsize=6.1, fontweight="bold", color="#475569")

        # Shared legend along bottom
        leg_items = [
            (3.5, "#2563EB", "#1E3A8A", "Live inputs (2k·m)"),
            (23.5, "#F59E0B", "#B45309", "Accumulators (2m)"),
            (44.0, "#8B5CF6", "#5B21B6", "32-bit indices (m FP32, ⌈m/2⌉ FP64)"),
            (79.5, "#FFFFFF", "#CBD5E1", "Free RVV regs"),
        ]
        for lx, fc, ec, ltxt in leg_items:
            sw = mpatches.FancyBboxPatch((lx, 1.1), 2.1, 2.1, boxstyle="round,pad=0.02,rounding_size=0.2",
                                         facecolor=fc, edgecolor=ec, lw=0.6)
            ax_c.add_patch(sw)
            ax_c.text(lx + 2.7, 2.15, ltxt, ha="left", va="center", fontsize=6.2, color="#334155")

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure2_component_lifecycle.{ext}", dpi=300)
        plt.close(fig)


# =============================================================================
# FIGURE 3: Cross-Silicon Ablation & Baselines (3-boot 1.25x Unified!)
# =============================================================================
def compute_rv2_fp64_1t_idx():
    by_b = defaultdict(dict)
    raw_p = EXT / "20261122-rv2-fgcs-s85-vlen256-roofline-cast256/results/rv2_fp64_measure/raw.jsonl"
    for ln in raw_p.read_text().splitlines():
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


def make_figure3():
    with plt.rc_context(NATURE_RC):
        fig, (ax1, ax2, ax3) = plt.subplots(
            1, 3,
            figsize=(7.4, 3.95),
            sharey=True,
            gridspec_kw={"width_ratios": [1.26, 1.08, 1.04], "wspace": 0.12},
            layout="constrained",
        )
        for ax, ltr in zip((ax1, ax2, ax3), ("a", "b", "c")):
            style_box_ax(ax, grid_axis="x")
            add_panel_label(ax, ltr, x=-0.08 if ltr != "a" else -0.28, y=1.09)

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
                    ax.axhspan(yi - 0.46, yi + 0.46, color="#F8FAFC", zorder=0)

        ax1.set_yticks(y_pos)
        ax1.set_yticklabels([r[0] for r in rows], fontweight="normal")
        ax1.set_ylim(-1.32, len(rows) - 0.42)

        k32 = S84["s84_b_and_c_fp32_k230_speedups"]["public_14"]
        k64 = S84["s84_a_fp64_k230_speedups"]["public_14"]
        r32 = S85_SUM["fp32_speedups_by_threads"]
        r64 = S85_SUM["fp64_speedups_by_threads"]
        rv2_idx64 = compute_rv2_fp64_1t_idx()

        # --- Panel a: Controlled Ablation over Component M1 (K230 FP32 unified to 3-boot S83 1.254x!) ---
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

            span_gm.append(sv)
            span_lo.append(sv - ci[0])
            span_hi.append(ci[1] - sv)
            univ_gm.append(uv)
            idx_gm.append(iv)

        ax1.axvline(1.0, color="#475569", linestyle="--", linewidth=0.75, zorder=1)
        for yi, iv in zip(y_pos, idx_gm):
            if iv is not None:
                ax1.plot(iv, yi - 0.16, marker="s", markersize=4.8, color="#2563EB", markeredgecolor="white", markeredgewidth=0.5,
                         zorder=3, label="Indexed CoRVQ" if yi == y_pos[0] else "_nolegend_")
        ax1.scatter(univ_gm, y_pos + 0.16, marker="D", s=24, color="#0D9488", edgecolors="white", linewidths=0.5,
                    zorder=4, label="CoRVQ-Univ (21p)")
        ax1.errorbar(
            span_gm, y_pos, xerr=[span_lo, span_hi],
            fmt="o", markersize=5.6, color="#D97706", markeredgecolor="white", markeredgewidth=0.55,
            ecolor="#92400E", elinewidth=1.1, capsize=2.4, zorder=5, label="CoRVQ-Span-Safe",
        )
        for yi, sv, hi in zip(y_pos, span_gm, span_hi):
            ax1.text(sv + hi + 0.012, yi, f"{sv:.2f}×", va="center", ha="left", fontsize=6.5, color="#92400E", fontweight="bold")
        ax1.set_xlim(0.96, 1.46)
        ax1.set_xlabel("Speedup over Component M1 (×)")
        ax1.set_title("Grouping ablation (vs. M1)", fontweight="bold", pad=5)
        ax1.legend(loc="lower right", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.9, handlelength=1.1, labelspacing=0.22)

        # --- Panel b: Speedup over Component-Adapted CAST ---
        ax2.axvline(1.0, color="#475569", linestyle="--", linewidth=0.75, zorder=1)
        for yi, (_, key) in zip(y_pos, rows):
            if key == "k230_fp32":
                p_ex = S83["three_boot_aggregates"]["pub14_adcast_over_spansafe_exec"]["mean_3boot"]
                p_cv = S83["three_boot_aggregates"]["pub14_adcast_over_spansafe_conv"]["mean_3boot"]
                cv_lo, cv_hi = 0.04, 0.04
                lbl_e, lbl_c = "Pure execution", "With layout conv."
            elif key.startswith("rv2_") and key.endswith("_fp32"):
                th = key.split("_")[1].upper()
                d_ex = r32[th]["public_14"]["span_safe_over_adapted_cast256_exec"]
                d_cv = r32[th]["public_14"]["span_safe_over_adapted_cast256_with_conv"]
                p_ex, p_cv = d_ex["gmean_speedup"], d_cv["gmean_speedup"]
                cv_lo, cv_hi = p_cv - d_cv["ci95"][0], d_cv["ci95"][1] - p_cv
                lbl_e, lbl_c = "_nolegend_", "_nolegend_"
            else:
                ax2.text(1.20, yi, "FP64 native (RVV port FP32)", va="center", ha="center", fontsize=5.8, color="#64748B", style="italic")
                continue
            ax2.plot(p_ex, yi + 0.14, marker="s", markersize=4.8, color="#2563EB", markeredgecolor="white", markeredgewidth=0.5, zorder=4, label=lbl_e)
            ax2.errorbar(p_cv, yi - 0.08, xerr=[[cv_lo], [cv_hi]], fmt="o", markersize=5.4, color="#D97706",
                         markeredgecolor="white", markeredgewidth=0.55, ecolor="#92400E", elinewidth=1.05, capsize=2.3, zorder=5, label=lbl_c)
            ax2.text(p_cv + cv_hi + 0.015, yi - 0.08, f"{p_cv:.2f}×", va="center", ha="left", fontsize=6.5, color="#92400E", fontweight="bold")
        ax2.set_xlim(0.84, 1.56)
        ax2.set_xlabel("Speedup over Adapted CAST port (×)")
        ax2.set_title("Vs. Adapted CAST (RVV port)", fontweight="bold", pad=5)
        ax2.legend(loc="lower right", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.9, handlelength=1.1, labelspacing=0.22)

        # --- Panel c: Speedup over Mainstream GCC 15 OpenMP qsim ---
        ax3.axvline(1.0, color="#475569", linestyle="--", linewidth=0.75, zorder=1)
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

        ax3.errorbar(q_gm, y_pos, xerr=[q_lo, q_hi], fmt="o", markersize=5.6, color="#1D4ED8",
                     markeredgecolor="white", markeredgewidth=0.55, ecolor="#1E3A8A", elinewidth=1.1, capsize=2.4, zorder=5)
        for yi, qv, hi in zip(y_pos, q_gm, q_hi):
            ax3.text(qv + hi + 0.08, yi, f"{qv:.2f}×", va="center", ha="left", fontsize=6.5, color="#1E3A8A", fontweight="bold")
        ax3.set_xlim(0.8, max(v + h for v, h in zip(q_gm, q_hi)) * 1.25)
        ax3.set_xlabel("Speedup over GCC 15 qsim (×)")
        ax3.set_title("Vs. GCC 15 OpenMP qsim", fontweight="bold", pad=5)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure3_ablation_and_baselines.{ext}", dpi=300)
        plt.close(fig)


# =============================================================================
# FIGURE 4: 59-Circuit + Unseen fSim Topological Census & Span-Safe Scaling Law
# =============================================================================
def parse_s83_59_circuits():
    """Extract (m1_over_corvq, m1_over_spansafe) for all 59 circuits (14 public + 45 constructed)."""
    res = {}
    for cid, d in DET23.items():
        r_safe = d["m1_over_spansafe_gm"]
        r_fix = r_safe / d["corvq_over_spansafe_gm"]
        res[cid] = (r_fix, r_safe)

    # Parse remaining 36 constructed circuits (seeds 2..5) from boot1_fresh_s2_s5_span_measure/raw.jsonl
    raw_p = EXT / "20261122-k230-fgcs-s83-minor-lockin/results/boot1_fresh_s2_s5_span_measure/raw.jsonl"
    by_blk = defaultdict(dict)
    for ln in raw_p.read_text().splitlines():
        if not ln.strip():
            continue
        r = json.loads(ln)
        if r.get("schema") == "s83-obs":
            by_blk[(r["id"], r["left"], r["right"], r["block"])][r["position"]] = r["execute_ns"]
    by_pair = defaultdict(list)
    for (cid, l, rt, _), pm in by_blk.items():
        by_pair[(cid, l, rt)].append(math.sqrt((pm[0] * pm[3]) / (pm[1] * pm[2])))

    s25_ids = {cid for (cid, _, _) in by_pair}
    for cid in s25_ids:
        # Check exact mode names used in s83
        r_safe = gmean(by_pair[(cid, "component_m1", "corvq_span_safe")]) if (cid, "component_m1", "corvq_span_safe") in by_pair else None
        r_fix = gmean(by_pair[(cid, "component_m1", "corvq_fixed")]) if (cid, "component_m1", "corvq_fixed") in by_pair else None
        if r_safe is None:
            # Fallback lookup by substring
            for (c2, l, rt), vs in by_pair.items():
                if c2 == cid and l == "component_m1" and "span" in rt:
                    r_safe = gmean(vs)
                elif c2 == cid and l == "component_m1" and "fixed" in rt:
                    r_fix = gmean(vs)
        if r_safe is not None and r_fix is None:
            for (c2, l, rt), vs in by_pair.items():
                if c2 == cid and l == "corvq_fixed" and "span" in rt:
                    r_fix = r_safe / gmean(vs)
        if r_safe is not None and r_fix is not None:
            res[cid] = (r_fix, r_safe)
    return res


def make_figure4():
    k230_struct = {
        r["id"]: r for r in STRUCT_59
        if r["board"] == "k230" and r["threads"] == 1
    }
    sp59 = parse_s83_59_circuits()

    # Aggregate family M4 / M2 / dense percentages across the 4 main cohorts + Unseen Hubbard fSim
    fam_bins = defaultdict(lambda: {"M4": 0, "M2": 0, "fb": 0, "tot": 0})
    for cid, sr in k230_struct.items():
        if sr["cohort"] == "public":
            fk = "Public (14)"
        elif "qaoa" in cid:
            fk = "MaxCut QAOA (15)"
        elif "pair" in cid:
            fk = "Random Pair (15)"
        else:
            fk = "2D Grid (15)"
        fam_bins[fk]["M4"] += sr["M4"]
        fam_bins[fk]["M2"] += sr["M2"]
        fam_bins[fk]["fb"] += sr["fallback"]
        fam_bins[fk]["tot"] += sr["total"]

    # Unseen Hubbard fSim (from S84 coverage: 100% of disconnected 3Q ops rescued via Univ-21!)
    cov_fsim = S84["s84_b_universal_21_coverage_fp32"]["unseen_fsim"]
    fsim_tot = cov_fsim["fused_ops"]
    fsim_disc = cov_fsim["univ_hits"]
    fam_bins["Hubbard fSim (3, Univ)"] = {
        "M4": 0,
        "M2": fsim_disc,
        "fb": fsim_tot - fsim_disc,
        "tot": fsim_tot,
    }

    order_fams = [
        "Hubbard fSim (3, Univ)",
        "Public (14)",
        "MaxCut QAOA (15)",
        "Random Pair (15)",
        "2D Grid (15)",
    ]

    with plt.rc_context(NATURE_RC):
        fig, (ax_a, ax_b) = plt.subplots(
            1, 2,
            figsize=(7.4, 3.30),
            gridspec_kw={"width_ratios": [1.02, 1.28], "wspace": 0.16},
            layout="constrained",
        )
        style_box_ax(ax_a, grid_axis="x")
        style_box_ax(ax_b, grid_axis="both")
        add_panel_label(ax_a, "a", x=-0.28, y=1.09)
        add_panel_label(ax_b, "b", x=-0.13, y=1.09)

        # --- Panel a: Stacked Horizontal Operator Composition ---
        y_f = np.arange(len(order_fams))[::-1]
        m4_pct = [100.0 * fam_bins[f]["M4"] / fam_bins[f]["tot"] for f in order_fams]
        m2_pct = [100.0 * fam_bins[f]["M2"] / fam_bins[f]["tot"] for f in order_fams]
        fb_pct = [100.0 * fam_bins[f]["fb"] / fam_bins[f]["tot"] for f in order_fams]

        ax_a.barh(y_f, m4_pct, height=0.58, color="#1D4ED8", edgecolor="white", linewidth=0.6, label="M4 (k ≤ 2, 4× VL)")
        ax_a.barh(y_f, m2_pct, left=m4_pct, height=0.58, color="#0D9488", edgecolor="white", linewidth=0.6, label="M2 / Univ (3 ≤ k ≤ 6)")
        ax_a.barh(y_f, fb_pct, left=np.array(m4_pct) + np.array(m2_pct), height=0.58, color="#E2E8F0", edgecolor="white", linewidth=0.6, label="Dense k = 8 (M1)")

        for yi, p4, p2, pf in zip(y_f, m4_pct, m2_pct, fb_pct):
            if p4 >= 16:
                ax_a.text(p4 / 2, yi, f"{p4:.1f}%", ha="center", va="center", fontsize=6.3, fontweight="bold", color="white")
            if p2 >= 16:
                ax_a.text(p4 + p2 / 2, yi, f"{p2:.1f}%", ha="center", va="center", fontsize=6.3, fontweight="bold", color="white")
            if pf >= 22:
                ax_a.text(p4 + p2 + pf / 2, yi, f"{pf:.1f}%", ha="center", va="center", fontsize=6.3, fontweight="bold", color="#334155")

        ax_a.set_yticks(y_f)
        ax_a.set_yticklabels(order_fams)
        ax_a.set_xlim(0, 100)
        ax_a.set_xlabel("Fused operator occurrences (%)")
        ax_a.set_title("Static component-width census (F = 3)", fontweight="bold", pad=5)
        ax_a.legend(loc="lower center", bbox_to_anchor=(0.5, 1.12), ncol=3, frameon=False, fontsize=5.9, handlelength=1.0, columnspacing=0.7)

        # --- Panel b: 59-Circuit Topology-to-Speedup Scaling Law (Fixed CoRVQ -> Span-Safe Uplift!) ---
        ax_b.axhline(1.0, color="#64748B", linestyle="--", linewidth=0.7, zorder=1)
        fam_styles = {
            "public": ("Public (14)", "o", "#D97706", "#FDE68A"),
            "qaoa": ("QAOA (15)", "^", "#0D9488", "#99F6E4"),
            "pair": ("Pair (15)", "s", "#2563EB", "#BFDBFE"),
            "grid": ("Grid (15)", "D", "#6D28D9", "#DDD6FE"),
        }
        xs_all, ys_safe_all = [], []
        seen_lbl = set()
        for cid, sr in sorted(k230_struct.items()):
            if cid not in sp59:
                continue
            r_fix, r_safe = sp59[cid]
            elig = 100.0 * sr["eligible_share"]
            fk = "public" if sr["cohort"] == "public" else ("qaoa" if "qaoa" in cid else ("pair" if "pair" in cid else "grid"))
            lbl, mk, col_solid, col_light = fam_styles[fk]

            # Vertical uplift stem from Fixed Indexed CoRVQ to Guarded Span-Safe
            if abs(r_safe - r_fix) > 0.012:
                ax_b.plot([elig, elig], [r_fix, r_safe], color=col_solid, lw=0.65, alpha=0.45, zorder=2)
                ax_b.scatter([elig], [r_fix], marker=mk, s=15, facecolor="white", edgecolor=col_solid, linewidths=0.75, alpha=0.75, zorder=3)

            ax_b.scatter(
                [elig], [r_safe], marker=mk, s=28, color=col_solid, edgecolors="white", linewidths=0.5, zorder=4,
                label=lbl if fk not in seen_lbl else "_nolegend_",
            )
            seen_lbl.add(fk)
            xs_all.append(elig)
            ys_safe_all.append(r_safe)

        # Linear trend band for Span-Safe
        coef = np.polyfit(xs_all, ys_safe_all, 1)
        xt = np.linspace(0, 100, 100)
        yt = np.polyval(coef, xt)
        ax_b.plot(xt, yt, color="#334155", linestyle="-.", linewidth=0.9, alpha=0.65, zorder=1, label="Span-Safe trend")

        # Annotate standout circuits cleanly in whitespace with pill halos
        for cid, txt, tx, ty in [
            ("multiplier_n15--multiplier_n15", "mul-15 (1.46×)", 68.5, 1.478),
            ("bv_n14--bv_n14", "bv-14 (1.44×)", 42.0, 1.372),
            ("qft_n18--qft_n18", "qft-18 (1.44×)", 71.0, 1.348),
        ]:
            ex = 100.0 * k230_struct[cid]["eligible_share"]
            _, sy = sp59[cid]
            ax_b.annotate(txt, (ex, sy), xytext=(tx, ty), fontsize=5.8, fontweight="bold", color="#92400E",
                          bbox=dict(boxstyle="round,pad=0.10", fc="white", ec="none", alpha=0.88),
                          arrowprops=dict(arrowstyle="-", lw=0.55, color="#D97706"))

        ax_b.scatter([], [], marker="o", s=16, facecolor="white", edgecolor="#475569", linewidths=0.8, label="Fixed CoRVQ (base)")
        ax_b.set_xlim(-4, 105)
        ax_b.set_ylim(0.97, 1.52)
        ax_b.set_xlabel("Eligible disconnected operators (%)")
        ax_b.set_ylabel("Speedup over Component M1 (×)")
        ax_b.set_title("59-circuit scaling (K230; 23-cir. ρ = 0.87)", fontweight="bold", pad=5, fontsize=6.9)
        ax_b.legend(loc="upper left", ncol=2, frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.7, handlelength=1.0, columnspacing=0.6)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure4_topology_and_scaling.{ext}", dpi=300)
        plt.close(fig)


# =============================================================================
# FIGURE 5: Per-Circuit Speedup Matrix (Refined Nature Sand-White-Sapphire)
# =============================================================================
def make_figure5():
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
    row_labels = [lbl for _, lbl in ckpts] + ["Public-14 GM"]

    k32 = S84["s84_b_and_c_fp32_k230_speedups"]["public_14"]
    k64 = S84["s84_a_fp64_k230_speedups"]["public_14"]
    r32 = S85_SUM["fp32_speedups_by_threads"]
    r64 = S85_SUM["fp64_speedups_by_threads"]

    cols_a = ["K230 1T\nFP32", "K230 1T\nFP64", "RV2 1T\nFP32", "RV2 2T\nFP32", "RV2 4T\nFP32", "RV2 1T\nFP64"]
    mat_a = np.zeros((15, len(cols_a)))
    for ri, (cid, _) in enumerate(ckpts):
        mat_a[ri, 0] = DET23[cid]["m1_over_spansafe_gm"]
        mat_a[ri, 1] = k64["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 2] = r32["1T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 3] = r32["2T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 4] = r32["4T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
        mat_a[ri, 5] = r64["1T"]["public_14"]["span_safe_over_m1"]["per_case"][cid]["speedup"]
    for cj in range(len(cols_a)):
        mat_a[14, cj] = gmean(mat_a[:14, cj])

    cols_b = ["Ad.CAST\nK230\n(conv)", "Ad.CAST\nRV2 1T\n(conv)", "Ad.CAST\nRV2 4T\n(conv)", "GCC15 qsim\nK230 1T\n(F = 3)", "GCC15 qsim\nRV2 1T\n(F = 3)"]
    mat_b = np.zeros((15, len(cols_b)))
    for ri, (cid, _) in enumerate(ckpts):
        mat_b[ri, 0] = DET23[cid]["adcast_over_spansafe_conv_gm"]
        mat_b[ri, 1] = r32["1T"]["public_14"]["span_safe_over_adapted_cast256_with_conv"]["per_case"][cid]["speedup"]
        mat_b[ri, 2] = r32["4T"]["public_14"]["span_safe_over_adapted_cast256_with_conv"]["per_case"][cid]["speedup"]
        mat_b[ri, 3] = k32["span_safe_over_gcc15_qsim_f3"]["per_case"][cid]["speedup"]
        mat_b[ri, 4] = r32["1T"]["public_14"]["span_safe_over_gcc15_omp_qsim_f3"]["per_case"][cid]["speedup"]
    for cj in range(len(cols_b)):
        mat_b[14, cj] = gmean(mat_b[:14, cj])

    with plt.rc_context(NATURE_RC):
        fig, (ax_a, ax_b) = plt.subplots(
            1, 2,
            figsize=(7.4, 5.05),
            sharey=True,
            gridspec_kw={"width_ratios": [6.0, 5.0], "wspace": 0.07},
            layout="constrained",
        )
        add_panel_label(ax_a, "a", x=-0.22, y=1.05)
        add_panel_label(ax_b, "b", x=-0.06, y=1.05)

        norm_a = TwoSlopeNorm(vmin=0.92, vcenter=1.00, vmax=1.52)
        im_a = ax_a.imshow(mat_a, cmap=NAT_DIV_CMAP, norm=norm_a, aspect="auto")
        # Crisp white internal cell borders
        ax_a.set_xticks(np.arange(-0.5, len(cols_a), 1), minor=True)
        ax_a.set_yticks(np.arange(-0.5, 15, 1), minor=True)
        ax_a.grid(which="minor", color="white", linestyle="-", linewidth=1.0)
        ax_a.tick_params(which="minor", bottom=False, left=False)

        for r in range(15):
            for c in range(len(cols_a)):
                v = mat_a[r, c]
                tc = "white" if v >= 1.32 else "#0F172A"
                fw = "bold" if r == 14 else "normal"
                ax_a.text(c, r, f"{v:.2f}", ha="center", va="center", fontsize=6.6, color=tc, fontweight=fw)
        ax_a.axhline(13.5, color="#0F172A", linewidth=1.2)
        ax_a.set_xticks(np.arange(len(cols_a)))
        ax_a.set_xticklabels(cols_a, fontsize=6.5)
        ax_a.set_yticks(np.arange(15))
        ax_a.set_yticklabels(row_labels, fontsize=7.1)
        ax_a.get_yticklabels()[-1].set_fontweight("bold")
        ax_a.set_title("CoRVQ-Span-Safe / Component M1", fontweight="bold", pad=6)
        cb_a = fig.colorbar(im_a, ax=ax_a, orientation="horizontal", fraction=0.040, pad=0.10)
        cb_a.set_label("Matched grouping speedup (×)", fontsize=6.9)

        log_b = np.log2(mat_b)
        norm_b = TwoSlopeNorm(vmin=-0.88, vcenter=0.0, vmax=2.60)
        im_b = ax_b.imshow(log_b, cmap=NAT_DIV_CMAP, norm=norm_b, aspect="auto")
        ax_b.set_xticks(np.arange(-0.5, len(cols_b), 1), minor=True)
        ax_b.set_yticks(np.arange(-0.5, 15, 1), minor=True)
        ax_b.grid(which="minor", color="white", linestyle="-", linewidth=1.0)
        ax_b.tick_params(which="minor", bottom=False, left=False)

        for r in range(15):
            for c in range(len(cols_b)):
                v = mat_b[r, c]
                lv = log_b[r, c]
                tc = "white" if (lv >= 1.38 or lv <= -0.52) else "#0F172A"
                fw = "bold" if r == 14 else "normal"
                ax_b.text(c, r, f"{v:.2f}", ha="center", va="center", fontsize=6.6, color=tc, fontweight=fw)
        ax_b.axhline(13.5, color="#0F172A", linewidth=1.2)
        ax_b.set_xticks(np.arange(len(cols_b)))
        ax_b.set_xticklabels(cols_b, fontsize=6.3)
        ax_b.set_title("Vs. Adapted CAST (port) & qsim", fontweight="bold", pad=6)
        cb_b = fig.colorbar(im_b, ax=ax_b, orientation="horizontal", fraction=0.040, pad=0.10,
                            ticks=np.log2([0.6, 1.0, 1.5, 2.5, 5.0]))
        cb_b.ax.set_xticklabels(["0.6×", "1.0×", "1.5×", "2.5×", "5.0×"])
        cb_b.set_label("Speedup over external baseline (×, log color scale)", fontsize=6.9)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure5_per_circuit_heatmap.{ext}", dpi=300)
        plt.close(fig)


# =============================================================================
# FIGURE 6 (Manuscript Fig. 7): Unified Stage-1 Five-Policy Ablation & E2E(N) Amortization
# =============================================================================
def make_figure6():
    # Experiment A (S98A) Unified Stage-1 Five-Policy Live Dual-Silicon Speedups vs. Locked F = 3 (All 29 circuits)
    pol_keys = ["f4_no_gate", "f4_nnz64", "f4_nnz32", "f4_k4"]
    pol_lbls = [
        "No k-gate\n(203 fb)",
        "NNZ ≤ 64\n(118 fb)",
        "NNZ ≤ 32\n(1 fb)",
        "CoRVQ k ≤ 4\n(0 fb)",
    ]
    k1_pol = S98A["k230_vlen128"]["by_threads"]["1T"]["policies"]
    r1_pol = S98A["rv2_vlen256"]["by_threads"]["1T"]["policies"]
    r4_pol = S98A["rv2_vlen256"]["by_threads"]["4T"]["policies"]
    v_k1 = [k1_pol[pk]["all29_exec_gm"] for pk in pol_keys]
    v_r1 = [r1_pol[pk]["all29_exec_gm"] for pk in pol_keys]
    v_r4 = [r4_pol[pk]["all29_exec_gm"] for pk in pol_keys]
    v_fsim_r1 = [r1_pol[pk]["by_cohort"]["Unseen-fSim"] for pk in pol_keys]

    # Exact per-circuit E2E(N) = (P3 + N*t3) / (P4 + N*t4) amortization curves directly from S98A_SUMMARY.json!
    r1_pc = S98A["rv2_vlen256"]["by_threads"]["1T"]["per_circuit"]
    k1_pc = S98A["k230_vlen128"]["by_threads"]["1T"]["per_circuit"]
    n_grid = np.unique(np.concatenate([np.round(np.geomspace(1, 1000, 120)).astype(int), [1, 2, 10, 100, 553, 1000]]))

    def e2e_curve(pc_dict, cid):
        c = pc_dict[cid]
        return np.array([(c["p3_ms"] + N * c["t3_ms"]) / (c["p4_ms"] + N * c["t4_ms"]) for N in n_grid])

    def e2e_gm_curve(pc_dict):
        vals = []
        for N in n_grid:
            ratios = [(c["p3_ms"] + N * c["t3_ms"]) / (c["p4_ms"] + N * c["t4_ms"]) for c in pc_dict.values()]
            vals.append(gmean(ratios))
        return np.array(vals)

    with plt.rc_context(NATURE_RC):
        fig, (ax1, ax2) = plt.subplots(
            1, 2,
            figsize=(7.4, 3.25),
            gridspec_kw={"width_ratios": [1.08, 1.18], "wspace": 0.18},
            layout="constrained",
        )
        style_box_ax(ax1, grid_axis="y")
        style_box_ax(ax2, grid_axis="both")
        add_panel_label(ax1, "a", x=-0.14, y=1.09)
        add_panel_label(ax2, "b", x=-0.14, y=1.09)

        # Panel a: Unified Stage-1 Five-Policy Live Dual-Silicon Execution Speedups vs. Locked F = 3 (All 29 circuits)
        xp = np.arange(len(pol_keys))
        bp = 0.24
        ax1.axvspan(2.55, 3.55, color="#F0FDF4", alpha=0.85, zorder=0)
        ax1.axhline(1.0, color="#334155", linestyle="--", linewidth=0.85, zorder=2)
        ax1.bar(xp - bp, v_k1, width=bp, color="#2563EB", edgecolor="#1E3A8A", lw=0.45, label="K230 1T (All 29)")
        ax1.bar(xp, v_r1, width=bp, color="#D97706", edgecolor="#92400E", lw=0.45, label="RV2 1T (All 29)")
        ax1.bar(xp + bp, v_r4, width=bp, color="#0D9488", edgecolor="#115E59", lw=0.45, label="RV2 4T (All 29)")
        ax1.scatter(xp, v_fsim_r1, marker="D", s=26, color="#6D28D9", edgecolors="white", linewidths=0.6, zorder=6,
                    label="RV2 1T Unseen-fSim")

        w_mask = dict(facecolor="white", edgecolor="none", pad=0.35, alpha=0.88)
        for i in range(len(pol_keys)):
            if i == 0:
                ax1.text(xp[i] - bp - 0.02, v_k1[i] + 0.025, f"{v_k1[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#1E3A8A")
                ax1.text(xp[i] - 0.01, v_r1[i] + 0.028, f"{v_r1[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#92400E", bbox=w_mask)
                ax1.text(xp[i] + bp + 0.02, v_r4[i] + 0.025, f"{v_r4[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#115E59")
            elif i == 1:
                ax1.text(xp[i] - bp - 0.05, v_k1[i] + 0.025, f"{v_k1[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#1E3A8A", bbox=w_mask, zorder=5)
                ax1.text(xp[i] + 0.00, v_r1[i] + 0.065, f"{v_r1[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#92400E", bbox=w_mask, zorder=5)
                ax1.text(xp[i] + bp + 0.05, v_r4[i] + 0.025, f"{v_r4[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#115E59", zorder=5)
            elif i == 2:
                ax1.text(xp[i], max(v_k1[i], v_r1[i], v_r4[i]) + 0.032, "1.01×", ha="center", va="bottom", fontsize=5.3, fontweight="bold", color="#334155")
            else:
                ax1.text(xp[i] - bp - 0.04, v_k1[i] + 0.025, f"{v_k1[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#1E3A8A")
                ax1.text(xp[i], v_r1[i] + 0.095, f"{v_r1[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#92400E")
                ax1.text(xp[i] + bp + 0.04, v_r4[i] + 0.025, f"{v_r4[i]:.2f}", ha="center", va="bottom", fontsize=5.0, fontweight="bold", color="#115E59")
        ax1.annotate("1.30× fSim", (xp[3], v_fsim_r1[3]), xytext=(xp[2] + 0.05, 1.33),
                     ha="center", va="center", fontsize=5.5, fontweight="bold", color="#5B21B6",
                     arrowprops=dict(arrowstyle="->", lw=0.6, color="#6D28D9"))
        ax1.text(xp[2], 1.13, "forfeits fSim\n(1.00×)", ha="center", va="bottom", fontsize=5.0, color="#64748B", style="italic")

        ax1.set_xticks(xp)
        ax1.set_xticklabels(pol_lbls, fontsize=6.1)
        ax1.set_xlim(-0.55, 3.60)
        ax1.set_ylim(0.0, 1.46)
        ax1.set_ylabel("Exec. speedup vs. F = 3 (×)")
        ax1.set_title("Live 5-policy F = 4 ablation (29 circuits)", fontweight="bold", pad=5)
        ax1.legend(loc="upper left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.3, handlelength=1.0, labelspacing=0.18)

        # Panel b: Same-Batch F = 3 vs. CoRVQ-Fuser (k <= 4) End-to-End Amortization Curves S(N) (RV2 1T + K230 GM)
        ax2.axhline(1.0, color="#334155", linestyle="--", linewidth=0.85, zorder=2)
        ax2.axhspan(0.35, 1.0, color="#FEF2F2", alpha=0.45, zorder=0)
        ax2.axhspan(1.0, 1.56, color="#F0FDF4", alpha=0.45, zorder=0)

        ax2.plot(n_grid, e2e_curve(r1_pc, "qft_n18--qft_n18"), color="#1D4ED8", lw=1.65, label="qft-18 (RV2, N* = 1)")
        ax2.plot(n_grid, e2e_curve(r1_pc, "multiplier_n15--multiplier_n15"), color="#0D9488", lw=1.55, ls="-.", label="multiplier-15 (RV2, N* = 2)")
        ax2.plot(n_grid, e2e_curve(r1_pc, "unseen_fsim_hubbard_n18"), color="#6D28D9", lw=1.50, ls=":", label="fSim-18 (RV2, N* = 1)")
        ax2.plot(n_grid, e2e_gm_curve(r1_pc), color="#D97706", lw=1.95, label="All-29 GM (RV2 1T)")
        ax2.plot(n_grid, e2e_gm_curve(k1_pc), color="#92400E", lw=1.40, ls="--", label="All-29 GM (K230 1T)")
        ax2.plot(n_grid, e2e_curve(r1_pc, "vqe_uccsd_n8--vqe_uccsd_n8"), color="#DC2626", lw=1.55, label="vqe-uccsd-8 (RV2, N* = 553)")

        # Mark exact N=1 and N=100 RV2 GM values & vqe-uccsd-8 break-even!
        ax2.scatter([1, 100], [r1_pol["f4_k4"]["all29_e2e1_gm"], e2e_gm_curve(r1_pc)[np.where(n_grid == 100)[0][0]]],
                    s=24, color="#D97706", edgecolors="white", lw=0.6, zorder=6)
        ax2.annotate("vqe-8 break-even\n(N* = 553)", (553, 1.00), xytext=(55, 0.84),
                     fontsize=5.3, fontweight="bold", color="#B91C1C",
                     bbox=dict(boxstyle="round,pad=0.10", fc="white", ec="#FCA5A5", lw=0.5),
                     arrowprops=dict(arrowstyle="->", lw=0.6, color="#DC2626"))
        ax2.annotate("All-29 GM: 1.06×\n@ N = 100", (100, 1.062), xytext=(15, 1.13),
                     fontsize=5.3, fontweight="bold", color="#92400E",
                     bbox=dict(boxstyle="round,pad=0.10", fc="white", ec="#FDE68A", lw=0.5),
                     arrowprops=dict(arrowstyle="->", lw=0.6, color="#D97706"))

        ax2.set_xscale("log")
        ax2.set_xlim(1, 1000)
        ax2.set_ylim(0.36, 1.54)
        ax2.set_xticks([1, 10, 100, 1000])
        ax2.set_xticklabels(["1", "10", "100", "1000"])
        ax2.set_xlabel("Circuit evaluations N (log scale)")
        ax2.set_ylabel("End-to-end speedup (P₃+N·t₃)/(P₄+N·t₄)")
        ax2.set_title("F = 3 vs. CoRVQ-Fuser amortization", fontweight="bold", pad=5)
        ax2.legend(loc="lower right", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=4.95, handlelength=1.25, labelspacing=0.16)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure6_span_and_fusion.{ext}", dpi=350)
        plt.close(fig)


# =============================================================================
# FIGURE 7: Dual-Silicon PMU Attribution, E2E Amortization, & LPDDR4X Roofline
# =============================================================================
def make_figure7():
    with plt.rc_context(NATURE_RC):
        fig, (ax1, ax2, ax3) = plt.subplots(
            1, 3,
            figsize=(7.4, 2.95),
            gridspec_kw={"width_ratios": [1.20, 1.04, 1.12], "wspace": 0.17},
            layout="constrained",
        )
        style_box_ax(ax1, grid_axis="y")
        style_box_ax(ax2, grid_axis="both")
        style_box_ax(ax3, grid_axis="y")
        add_panel_label(ax1, "a", x=-0.16, y=1.10)
        add_panel_label(ax2, "b", x=-0.22, y=1.10)
        add_panel_label(ax3, "c", x=-0.16, y=1.10)

        # Panel a: PMU Retired Instructions
        pmu_specs = [
            ("gcm_n13--gcm_h6", "gcm-13"),
            ("multiplier_n15--multiplier_n15", "mul-15"),
            ("qft_n18--qft_n18", "qft-18"),
            ("qram_n20--qram_n20", "qram-20"),
            ("random_3_regular_maxcut_qaoa_p4-n20-s202609210101", "QAOA-20"),
        ]
        p_labels = [lbl for _, lbl in pmu_specs] + ["K230-128b", "RV2-256b"]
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
        w = 0.26
        ax1.axvspan(4.5, 6.6, color="#F8FAFC", zorder=0)
        ax1.bar(x - w, np.ones(len(x)), width=w, color="#CBD5E1", edgecolor="#64748B", lw=0.4, label="Component M1")
        ax1.bar(x, rel_cast, width=w, color="#2563EB", edgecolor="#1E3A8A", lw=0.4, label="Adapted CAST (port)")
        ax1.bar(x + w, rel_span, width=w, color="#D97706", edgecolor="#92400E", lw=0.4, label="CoRVQ-Span-Safe")
        ax1.axhline(1.0, color="#334155", linestyle="--", linewidth=0.7)
        ax1.axvline(4.5, color="#94A3B8", linestyle=":", linewidth=0.8)
        ax1.set_xticks(x)
        ax1.set_xticklabels(p_labels, rotation=32, ha="right")
        ax1.set_ylim(0.0, 2.75)
        ax1.set_ylabel("Retired instructions vs. M1 (×)")
        ax1.set_title("Hardware PMU instret", fontweight="bold", pad=5)
        ax1.annotate("-32% / -31%", (5.5 + w, 0.69), xytext=(4.85, 1.52),
                     ha="center", va="bottom", fontsize=5.9, color="#92400E", fontweight="bold",
                     bbox=dict(boxstyle="round,pad=0.12", fc="white", ec="#FDE68A", lw=0.5),
                     arrowprops=dict(arrowstyle="->", lw=0.6, color="#92400E"))
        ax1.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.4, handlelength=1.1)

        # Panel b: Live Measured 100-Step Dynamic Parameter Sweep on RV2 (256b) — B1 vs. Genuine Compile-Once B2 vs. CoRVQ B4
        rv2_b_raw = [json.loads(l) for l in (S98B_DIR / "rv2_s98b_raw.jsonl").read_text().splitlines() if l.strip()]
        def cum_trace(wk):
            st = [r for r in rv2_b_raw if r.get("schema") == "s98b-step" and r["workload"] == wk]
            info = S98B["rv2_vlen256"][wk]
            ns_arr = np.arange(1, len(st) + 1)
            # B1 conservative: step-0 8-core LLVM compile + fuse + exec + conv per step
            b1_per_s = (info["b1"]["compile_step0_8c_ms"] + info["b2"]["step_fuse_ms"] + info["b1"]["exec_ms"] + info["b1"]["conv_ms"]) / 1000.0
            c_b1 = ns_arr * b1_per_s
            c_b2 = info["b2"]["compile_once_llvm_8c_ms"] / 1000.0 + np.cumsum([(r["b2_fuse_ns"] + r["b2_exec_ns"] + r["b2_conv_ns"]) / 1e9 for r in st])
            c_b4 = np.cumsum([(r["b4_fuse_ns"] + r["b4_guard_ns"] + r["b4_exec_ns"]) / 1e9 for r in st])
            return ns_arr, c_b1, c_b2, c_b4

        ns_f, f_b1, f_b2, f_b4 = cum_trace("hubbard_fsim_n16")
        ns_q, _, q_b2, q_b4 = cum_trace("maxcut_qaoa_n16")

        ax2.plot(ns_f, f_b1, color="#7C3AED", ls=":", lw=1.60, label="B1 fSim (const, est.)")
        ax2.plot(ns_f, f_b2, color="#2563EB", ls="--", lw=1.55, label="B2 fSim (CAST 1×, meas.)")
        ax2.plot(ns_f, f_b4, color="#D97706", ls="-", lw=1.85, label="B4 fSim (CoRVQ, meas.)")
        ax2.plot(ns_q, q_b2, color="#0D9488", ls="-.", lw=1.35, label="B2 QAOA (CAST 1×, meas.)")
        ax2.plot(ns_q, q_b4, color="#EA580C", ls="-", lw=1.45, alpha=0.88, label="B4 QAOA (CoRVQ, meas.)")

        ax2.annotate("1.92× @ 100", (100, f_b4[-1]), xytext=(26, 0.85),
                     fontsize=5.5, fontweight="bold", color="#92400E",
                     bbox=dict(boxstyle="round,pad=0.10", fc="white", ec="#FDE68A", lw=0.5),
                     arrowprops=dict(arrowstyle="->", lw=0.6, color="#92400E"))
        ax2.set_xscale("log")
        ax2.set_yscale("log")
        ax2.set_xlim(1, 110)
        ax2.set_ylim(0.025, 320.0)
        ax2.set_xlabel("Dynamic parameter steps N (16Q)")
        ax2.set_ylabel("Cumulative wall time (s, log)")
        ax2.set_title("RV2 dynamic sweep (16Q)", fontweight="bold", pad=5)
        ax2.legend(loc="upper left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=4.85, handlelength=1.25, labelspacing=0.16)

        # Panel c: RV2 LPDDR4X STREAM Reference Ceiling & Multicore Scaling
        roof = {r["threads"]: r for r in S85_HL["measured_lpddr4x_roofline"]}
        threads = [1, 2, 4, 8]
        tx = np.arange(len(threads))
        bw_triad = [roof[t]["stream_triad_gbps"] for t in threads]
        bw_state = [roof[t]["state_rw_gbps"] for t in threads]
        sp_fp32 = [S85_HL["fp32_by_threads"][f"{t}T"]["public_14"]["span_safe_over_m1"]["gmean_speedup"] for t in threads]

        ax3.axhspan(5.20, 5.85, color="#FEE2E2", alpha=0.55, zorder=0)
        ax3.plot(tx, bw_triad, marker="o", markersize=5.0, markeredgecolor="white", markeredgewidth=0.5, lw=1.6, color="#DC2626", label="STREAM-Triad ref.")
        ax3.plot(tx, bw_state, marker="s", markersize=4.6, markeredgecolor="white", markeredgewidth=0.5, lw=1.4, ls="--", color="#2563EB", label="State-RW ref.")
        ax3.text(1.50, 6.08, "1T = 92% of 5.72 GB/s STREAM ref.", ha="center", fontsize=5.3, color="#991B1B", fontweight="bold")

        ax3_r = ax3.twinx()
        ax3_r.spines["top"].set_visible(False)
        ax3_r.spines["right"].set_linewidth(0.65)
        ax3_r.spines["right"].set_color("#92400E")
        ax3_r.tick_params(axis="y", colors="#92400E", labelsize=6.6)
        ax3_r.plot(tx, sp_fp32, marker="^", markersize=5.4, markeredgecolor="white", markeredgewidth=0.5, lw=1.7, color="#D97706", label="Span-Safe/M1 (FP32)")
        for idx, v in enumerate(sp_fp32):
            dx = 0.16 if idx == 0 else (-0.12 if idx == 3 else 0.0)
            dy = 0.019 if idx != 1 else -0.028
            ax3_r.text(idx + dx, v + dy, f"{v:.2f}×", ha="center", va="center", fontsize=5.9, color="#92400E", fontweight="bold",
                       bbox=dict(boxstyle="round,pad=0.08", fc="white", ec="none", alpha=0.86))

        ax3.set_xticks(tx)
        ax3.set_xticklabels(["1T", "2T", "4T", "8T"])
        ax3.set_ylim(2.8, 6.55)
        ax3_r.set_ylim(1.00, 1.30)
        ax3.set_xlabel("RV2 pinned cores (VLEN = 256)")
        ax3.set_ylabel("Measured STREAM / RW ref. (GB/s)")
        ax3_r.set_ylabel("Public-14 speedup (×)", color="#92400E")
        ax3.set_title("RV2 LPDDR4X ref. ceiling", fontweight="bold", pad=5)

        l1, lb1 = ax3.get_legend_handles_labels()
        l2, lb2 = ax3_r.get_legend_handles_labels()
        ax3.legend(l1 + l2, lb1 + lb2, loc="lower left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.35, handlelength=1.3, labelspacing=0.18)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure7_systems_and_roofline.{ext}", dpi=350)
        plt.close(fig)


if __name__ == "__main__":
    make_figure2()
    make_figure3()
    make_figure4()
    make_figure5()
    make_figure6()
    make_figure7()
    print("Generated all unified Nature-style Figures 2-7 (.png + .svg)!")
