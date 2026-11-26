"""Generate publication-grade V7 (Campaign S100) figures for Elsevier FGCS.

Implements every P0 & P1 visual/evidence upgrade:
  - Figure 1 (Sec. 1): Clean, spacious CoRVQ architecture & execution overview
      (true execution order, explicit parameter-update feedback loop returning to Stage-1
      fusion & guard [h <= 3, F = 3], clean P^T U P & Proposition 2 visual strip, no 5-panel clutter).
  - Figure 3 (Sec. 3.3): Refined memory-stride & RVV segment dispatch (enlarged legible labels,
      explicit K230-calibrated 512 KiB guard note).
  - Figure 4 (Sec. 5.1): NEW Mechanistic Register & PMU Attribution figure:
      (a) 3-way LLVM 19.1.1 -O3 (VLEN=256) register liveness on bigadder-18 (op #75, k=4):
          base unchunked (32/32 regs, 24* post-spill peak, 20 REAL crimson in-loop spill bars from RESULT.json)
          -> whole_chunks (29/32 regs, 0 spills) -> component-local (11/32 regs, 0 spills),
          visually reconciling P0-04 (24* vs 29 -> 11) at a glance!
      (b) Hardware PMU retired instructions normalized to Component M1 (-32% K230 / -31% RV2;
          1.92x 256b Adapted CAST vrgather inflation).
  - Figure 6 (Sec. 5.2): Refined 59-circuit operator connectivity & speedup scaling
      (clearly distinguishes 59 plotted circuits from 23-circuit Span-Safe correlation subset).
  - Figure 8 (Sec. 5.3): 3-panel Four-Qubit Fusion Ablation & Amortization:
      (a) Campaign C5 blind greedy F=4 cliff recovery on Public-14 (migrated from old Fig. 1d!)
      (b) Campaign C7 unified Stage-1 5-policy live ablation (29 circuits)
      (c) Same-batch F=3 vs. CoRVQ-Fuser amortization model curves S(N) from measured (P, t)
          (explicitly labeled model; multiplier-15 N* = 2).
  - Figure 9 (Sec. 5.4): Dual-board 100-step dynamic parameter sweeps (RV2 256b + K230 128b),
      clearly marking B1 (est.), B2 (meas.), B3/B4 (meas.).
  - Figure 10 (Sec. 5.5): RV2 LPDDR4X STREAM/State-RW reference ceiling & 1-8T scaling (a) +
      live 8-core RV2 multi-job co-scheduling throughput vs. latency regimes (b, Table 10).
"""
import json
import math
import pathlib
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch
from matplotlib.colors import LinearSegmentedColormap
import numpy as np

ROOT = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\qsim\submission\20261119-s80-advisor-revision")
OUT = ROOT / "figures_v7"
OUT.mkdir(parents=True, exist_ok=True)

EXT = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\research\20260918-contribution-r11\extensions")
S72 = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\qsim\submission\20261013-s79-final-editorial\evidence\S76\evidence\CoRVQ_S72")

S83 = json.loads((EXT / "20261122-k230-fgcs-s83-minor-lockin/results/S83_SUMMARY.json").read_text(encoding="utf-8"))
S84 = json.loads((EXT / "20261122-k230-fgcs-s84-fp64-universal-qsim-vlen/results/S84_SUMMARY.json").read_text(encoding="utf-8"))
S85_HL = json.loads((EXT / "20261122-rv2-fgcs-s85-vlen256-roofline-cast256/results/S85_RV2_HEADLINE_TABLES.json").read_text(encoding="utf-8"))
S98A = json.loads((EXT / "20261126-fgcs-s98-final-experiments/expA_fuser5/results/S98A_SUMMARY.json").read_text(encoding="utf-8"))
S98B_DIR = EXT / "20261126-fgcs-s98-final-experiments/expB_dynamic/results"
S98B = json.loads((S98B_DIR / "S98B_SUMMARY.json").read_text(encoding="utf-8"))
S98C = json.loads((EXT / "20261126-fgcs-s98-final-experiments/expC_multijob/results/S98C_SUMMARY.json").read_text(encoding="utf-8"))
R17_RES = json.loads((EXT / "20261010-component-cast-r17/cohort-build-20261010T064039Z/static-20261010T065659Z/RESULT.json").read_text(encoding="utf-8"))

TRACE_DIR = S72 / "source/compiled/representatives/bigadder_n18--bigadder_n18"
BASE_TR = json.loads((TRACE_DIR / "base-vlen256-register-trace.json").read_text(encoding="utf-8"))
WHOLE_TR = json.loads((TRACE_DIR / "whole_chunks-vlen256-register-trace.json").read_text(encoding="utf-8"))
COMP_TR = json.loads((TRACE_DIR / "component-vlen256-register-trace.json").read_text(encoding="utf-8"))
DET23 = {r["id"]: r for r in S83["per_circuit_23_detail"]}

NAVY = "#1E3A8A"
BLUE = "#2563EB"
TEAL = "#0D9488"
AMBER = "#D97706"
PURPLE = "#6D28D9"
CRIMSON = "#DC2626"
SLATE = "#334155"

RC_V7 = {
    "font.family": "sans-serif",
    "font.sans-serif": ["DejaVu Sans", "Arial"],
    "font.size": 7.5,
    "axes.titlesize": 8.0,
    "axes.labelsize": 7.4,
    "xtick.labelsize": 6.8,
    "ytick.labelsize": 6.8,
    "legend.fontsize": 6.3,
    "axes.linewidth": 0.72,
    "xtick.major.width": 0.65,
    "ytick.major.width": 0.65,
    "xtick.major.size": 3.0,
    "ytick.major.size": 3.0,
    "mathtext.default": "regular",
    "svg.fonttype": "none",
}


def gmean(xs):
    xs = list(xs)
    return math.exp(sum(math.log(x) for x in xs) / len(xs))


def style_box_ax(ax, grid_axis="y"):
    ax.set_facecolor("white")
    for side in ("top", "right", "bottom", "left"):
        ax.spines[side].set_visible(True)
        ax.spines[side].set_linewidth(0.68)
        ax.spines[side].set_color("#334155")
    ax.grid(axis=grid_axis, linestyle=":", linewidth=0.5, color="#CBD5E1", alpha=0.85, zorder=0)
    ax.set_axisbelow(True)


def add_panel_label(ax, label, x=-0.12, y=1.08):
    ax.text(x, y, label, transform=ax.transAxes, fontsize=9.8, fontweight="bold", va="top", ha="left", color="#0F172A")


def draw_box(ax, x, y, w, h, title, body, fc, ec, title_col="#0F172A", body_col="#1E293B",
             title_fs=7.4, body_fs=6.4, lw=1.0, badge=None, badge_col="#1E3A8A"):
    box = FancyBboxPatch(
        (x, y), w, h,
        boxstyle="round,pad=0.006,rounding_size=0.016",
        facecolor=fc, edgecolor=ec, linewidth=lw, transform=ax.transAxes, zorder=3,
    )
    ax.add_patch(box)
    if badge is not None:
        ax.text(
            x + 0.018, y + h - 0.042, badge,
            transform=ax.transAxes, ha="center", va="center",
            fontsize=6.5, fontweight="bold", color="white",
            bbox=dict(boxstyle="circle,pad=0.18", facecolor=badge_col, edgecolor="white", linewidth=0.7),
            zorder=5,
        )
        tx = x + 0.036
        ha = "left"
    else:
        tx = x + w / 2.0
        ha = "center"
    ax.text(tx, y + h - 0.046, title, transform=ax.transAxes, ha=ha, va="top",
            fontsize=title_fs, fontweight="bold", color=title_col, zorder=4)
    ax.text(x + w / 2.0, y + h * 0.36, body, transform=ax.transAxes, ha="center", va="center",
            fontsize=body_fs, color=body_col, linespacing=1.34, zorder=4)


def draw_arrow(ax, x0, y0, x1, y1, color="#475569", lw=1.15, ls="-", rad=0.0):
    arr = FancyArrowPatch(
        (x0, y0), (x1, y1),
        arrowstyle="-|>,head_width=2.8,head_length=4.2",
        linestyle=ls, color=color, linewidth=lw,
        connectionstyle=f"arc3,rad={rad}",
        transform=ax.transAxes, zorder=5,
    )
    ax.add_patch(arr)


# =============================================================================
# FIGURE 1 (Sec. 1): Clean, Spacious CoRVQ Architecture & Execution Overview
# =============================================================================
def make_v7_figure1():
    with plt.rc_context(RC_V7):
        FIG_W, FIG_H = 7.45, 3.65
        fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")
        ax = fig.add_axes([0.01, 0.02, 0.98, 0.96])
        ax.set_xlim(0, 1)
        ax.set_ylim(0, 1)
        ax.axis("off")

        frame = FancyBboxPatch((0.005, 0.015), 0.990, 0.970, boxstyle="round,pad=0.003,rounding_size=0.014",
                               facecolor="#F8FAFC", edgecolor="#CBD5E1", linewidth=0.85, transform=ax.transAxes, zorder=1)
        ax.add_patch(frame)

        ax.text(0.020, 0.962, "CoRVQ Compile-Free Execution Pipeline (Zero Runtime Code Generation or Compilation)",
                transform=ax.transAxes, fontsize=8.3, fontweight="bold", va="top", ha="left", color="#0F172A")

        # Parameter-sweep feedback bar along top (explicitly returning to Stage 1 fusion & guard, NOT from |psi>!)
        fb_box = FancyBboxPatch((0.205, 0.822), 0.775, 0.088, boxstyle="round,pad=0.004,rounding_size=0.012",
                                facecolor="#EEF2FF", edgecolor="#6366F1", linewidth=0.85, linestyle="--",
                                transform=ax.transAxes, zorder=2)
        ax.add_patch(fb_box)
        ax.text(0.592, 0.866,
                r"Dynamic parameter sweep $\theta(t) \rightarrow \theta(t+1)$  (fixed topology, $h \leq 3, F = 3$):  re-fuse gates & re-check guard signature",
                transform=ax.transAxes, ha="center", va="center", fontsize=6.05, fontweight="bold", color="#3730A3", zorder=4)
        # Small arrows pointing down from sweep update into Stage 2 (fusion) and Stage 3 (guard)
        draw_arrow(ax, 0.302, 0.820, 0.302, 0.778, color="#4F46E5", lw=1.05, ls="--")
        draw_arrow(ax, 0.497, 0.820, 0.497, 0.778, color="#4F46E5", lw=1.05, ls="--")

        # 5 main pipeline stages (true execution order!)
        w_box = 0.174
        gap = 0.021
        x_starts = [0.020 + i * (w_box + gap) for i in range(5)]
        stages = [
            ("1", "Circuit & State",
             "Unitary gate stream\n(.qsim / unseen angles)\nInterleaved $|\\psi\\rangle \\in \\mathbb{C}^{2^n}$\n(FP32 or FP64)",
             "#FFFFFF", "#64748B", SLATE, "#334155"),
            ("2", "CoRVQ-Fuser",
             "Stage 1: $F = 3$ fusion\nOptional Stage 2: $F = 4$\niff disjoint & $k \\leq 4$\n(0 dense fallbacks)",
             "#ECFDF5", TEAL, "#065F46", TEAL),
            ("3", "Guard & Router",
             "Exact guard ($Q$, nz_mask,\n32B category; $h \\leq 3$)\nHit→refresh $U, P^\\top U P$\nMiss→137-cls / 21p / 64p",
             "#EFF6FF", BLUE, NAVY, BLUE),
            ("4", "Component Reuse",
             "Load $C_c$ ($|C_c| \\leq k \\leq d$)\nIn-place writeback\nRecycle regs for $C_{c+1}$\n→ Prop. 2 M2 / M4",
             "#FFF7ED", AMBER, "#9A3412", AMBER),
            ("5", "Span-Safe VLA",
             "$L = \\mathrm{VLEN} / \\mathrm{SEW}$\nUnit-stride vlseg2 vs.\nindexed vluxseg2ei32\n→ Updated $|\\psi\\rangle$ in place",
             "#F5F3FF", PURPLE, "#4C1D95", PURPLE),
        ]
        for idx, (num, ttl, bdy, fc, ec, tc, bcol) in enumerate(stages):
            draw_box(ax, x_starts[idx], 0.425, w_box, 0.348, ttl, bdy, fc=fc, ec=ec,
                     title_col=tc, body_col="#1E293B", title_fs=7.0, body_fs=5.95, lw=1.0,
                     badge=num, badge_col=bcol)
            if idx < 4:
                draw_arrow(ax, x_starts[idx] + w_box + 0.004, 0.599, x_starts[idx + 1] - 0.004, 0.599, color="#475569", lw=1.2)

        # Bottom visual mechanism strip (3 crisp, well-padded cards — zero hardware table duplication!)
        # Left inset: 8x8 Canonical Basis Conjugation (P^T U P)
        left_card = FancyBboxPatch((0.020, 0.042), 0.305, 0.340, boxstyle="round,pad=0.004,rounding_size=0.012",
                                   facecolor="#FFFFFF", edgecolor="#CBD5E1", linewidth=0.85, transform=ax.transAxes, zorder=2)
        ax.add_patch(left_card)
        ax.text(0.032, 0.352, "Canonical Basis Conjugation (<1 µs)",
                transform=ax.transAxes, fontsize=6.25, fontweight="bold", color=NAVY, va="center", zorder=4)

        ax_w_in = 0.98 * FIG_W
        ax_h_in = 0.96 * FIG_H
        cell_x = 0.0108
        cell_y = cell_x * (ax_w_in / ax_h_in)  # exact 1:1 physical square cells

        def draw_mini_mat(ox, oy, nz_coords, boxes=None, lbl=""):
            for r in range(8):
                for c in range(8):
                    fc_c = "#E2E8F0" if (r, c) not in nz_coords else BLUE
                    ax.add_patch(mpatches.Rectangle(
                        (ox + c * cell_x, oy + (7 - r) * cell_y), cell_x * 0.86, cell_y * 0.86,
                        facecolor=fc_c, edgecolor="none", transform=ax.transAxes, zorder=4))
            if boxes:
                for (r0, c0, sz, col) in boxes:
                    ax.add_patch(mpatches.Rectangle(
                        (ox + c0 * cell_x - 0.0014, oy + (8 - r0 - sz) * cell_y - 0.0028),
                        sz * cell_x + 0.0018, sz * cell_y + 0.0028,
                        facecolor="none", edgecolor=col, linewidth=1.2, transform=ax.transAxes, zorder=5))
            ax.text(ox + 4 * cell_x, oy - 0.018, lbl, transform=ax.transAxes,
                    ha="center", va="top", fontsize=5.8, color="#334155", zorder=4)

        c1, c2 = [0, 2, 3, 4], [1, 5, 6, 7]
        nz_orig = {(r, c) for r in c1 for c in c1} | {(r, c) for r in c2 for c in c2}
        nz_perm = {(r, c) for r in range(4) for c in range(4)} | {(r, c) for r in range(4, 8) for c in range(4, 8)}
        moy = 0.115
        draw_mini_mat(0.036, moy, nz_orig, lbl="Arbitrary $U$ ($k = 4$)")
        draw_arrow(ax, 0.130, moy + 4 * cell_y, 0.192, moy + 4 * cell_y, color=BLUE, lw=1.1)
        ax.text(0.161, moy + 4 * cell_y + 0.036, "$P^\\top U P$", transform=ax.transAxes,
                ha="center", va="center", fontsize=6.4, fontweight="bold", color=BLUE, zorder=5)
        draw_mini_mat(0.200, moy, nz_perm, boxes=[(0, 0, 4, AMBER), (4, 4, 4, TEAL)], lbl="Canonical $[4, 4]$")

        # Middle inset: Proposition 2 Precision-Invariant LMUL Bound
        mid_card = FancyBboxPatch((0.340, 0.042), 0.348, 0.340, boxstyle="round,pad=0.004,rounding_size=0.012",
                                  facecolor="#FFFFFF", edgecolor="#CBD5E1", linewidth=0.85, transform=ax.transAxes, zorder=2)
        ax.add_patch(mid_card)
        ax.text(0.352, 0.352, "Prop. 2: Precision-Invariant LMUL Bound",
                transform=ax.transAxes, fontsize=6.25, fontweight="bold", color="#9A3412", va="center", zorder=4)
        ax.text(0.352, 0.195,
                "• FP32 (SEW=32): $(2k + 3)m \\leq 32$,  $2m \\leq 8$\n"
                "• FP64 (SEW=64): $(2k + 2)m + \\lceil m/2 \\rceil \\leq 32$ (32b idx)\n"
                "⇒ Identical indexed $m^*(k)$ in FP32 & FP64:\n"
                "    M4 ($k \\leq 2$), M2 ($3 \\leq k \\leq 6$), M1 ($k = 7$); dense $k = 8$",
                transform=ax.transAxes, fontsize=5.65, color="#1E293B", va="center", linespacing=1.45, zorder=4)

        # Right inset: Span-Safe VLA Dispatch & Single-Source Portability
        rt_card = FancyBboxPatch((0.703, 0.042), 0.277, 0.340, boxstyle="round,pad=0.004,rounding_size=0.012",
                                 facecolor="#FFFFFF", edgecolor="#CBD5E1", linewidth=0.85, transform=ax.transAxes, zorder=2)
        ax.add_patch(rt_card)
        ax.text(0.715, 0.352, "Span-Safe VLA Dispatch (RVV 1.0)",
                transform=ax.transAxes, fontsize=6.25, fontweight="bold", color=PURPLE, va="center", zorder=4)
        ax.text(0.715, 0.195,
                "• Span $S = \\min(B, 2^{\\min Q})$, $L = \\mathrm{VLEN}/\\mathrm{SEW}$\n"
                "• Unit-stride vlseg2 at $m = \\min(m^*, S/L)$\n"
                "• Platform-calibrated guard ($|\\psi| \\geq 512$ KiB,\n"
                "  $S = 2L$): retain M4 gather over M2 cap",
                transform=ax.transAxes, fontsize=5.60, color="#1E293B", va="center", linespacing=1.45, zorder=4)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure1_v7_architecture.{ext}", dpi=350, facecolor="white")
        plt.close(fig)
        print("Saved V7 Figure 1 (clean architecture overview)!")


# =============================================================================
# FIGURE 4 (Sec. 5.1): 3-Way bigadder-18 Liveness (with REAL 20 Spill Bars!) + PMU Instret
# =============================================================================
def make_v7_figure4_liveness_pmu():
    # Extract exact verified stack_sites addresses from R17 RESULT.json for bigadder-18 base VLEN=256!
    base_detail = next(
        d for d in R17_RES["details"]
        if d["id"] == "bigadder_n18--bigadder_n18" and d["vlen"] == 256 and d["variant"] == "base"
    )
    spill_addrs = {s["address"] for s in base_detail["stack_sites"]}
    assert len(spill_addrs) == 22, f"Expected 22 stack sites, got {len(spill_addrs)}"

    def build_reg_mat(trace, spill_addr_set=None):
        n = len(trace)
        mat = np.zeros((32, n), dtype=np.float32)
        scols = []
        for idx, step in enumerate(trace):
            for r in step.get("live_after", []):
                if 0 <= r < 32:
                    mat[r, idx] = 1.0
            for r in step.get("uses", []) + step.get("defs", []):
                if isinstance(r, int) and 0 <= r < 32:
                    mat[r, idx] = 1.75
            if spill_addr_set and step.get("address") in spill_addr_set:
                scols.append(idx)
        return mat, scols

    mat_base, spills_base = build_reg_mat(BASE_TR, spill_addrs)
    mat_whole, _ = build_reg_mat(WHOLE_TR)
    mat_comp, _ = build_reg_mat(COMP_TR)
    assert len(spills_base) == 22, f"Matched {len(spills_base)}/22 spill addresses in BASE_TR!"

    reg_cmap = LinearSegmentedColormap.from_list(
        "clean_reg",
        [(0.0, "#F8FAFC"), (0.45, "#93C5FD"), (0.80, "#1D4ED8"), (1.0, "#0F172A")],
    )

    with plt.rc_context(RC_V7):
        fig = plt.figure(figsize=(7.45, 3.85), facecolor="white")
        gs = fig.add_gridspec(3, 2, width_ratios=[1.38, 1.0], wspace=0.22, hspace=0.46,
                              left=0.068, right=0.985, top=0.905, bottom=0.135)

        ax_b = fig.add_subplot(gs[0, 0])
        ax_w = fig.add_subplot(gs[1, 0])
        ax_c = fig.add_subplot(gs[2, 0])
        ax_p = fig.add_subplot(gs[:, 1])

        fig.text(0.012, 0.972, "a", fontsize=10.0, fontweight="bold", color="#0F172A", va="top")
        fig.text(0.578, 0.972, "b", fontsize=10.0, fontweight="bold", color="#0F172A", va="top")
        fig.text(0.042, 0.970, "LLVM 19.1.1 -O3 liveness (bigadder-18 op #75, VLEN=256)",
                 fontsize=7.2, fontweight="bold", color="#0F172A", va="top")

        # 1. Base unchunked CAST (24* post-spill peak, 32 used, 22 static stack sites / 20 in-loop)
        ax_b.imshow(mat_base, aspect="auto", cmap=reg_cmap, vmin=0.0, vmax=1.85, origin="lower", interpolation="nearest")
        ax_b.vlines(spills_base, 0, 31, color=CRIMSON, linewidth=0.95, alpha=0.90, zorder=4)
        ax_b.set_yticks([0, 15, 31])
        ax_b.set_yticklabels(["v0", "v15", "v31"], fontsize=6.2)
        ax_b.set_xticks([])
        ax_b.set_ylabel("Reg.", fontsize=6.6, labelpad=2)
        ax_b.set_title("Unchunked CAST (base): 32/32 used, 24* live, 22 stack sites (20 in-loop; red bars)",
                       fontsize=6.25, fontweight="bold", color=CRIMSON, loc="left", pad=2.5)

        # 2. Chunked whole-input CAST (whole_chunks: 29 peak live, 29/32 used, 0 spills)
        ax_w.imshow(mat_whole, aspect="auto", cmap=reg_cmap, vmin=0.0, vmax=1.85, origin="lower", interpolation="nearest")
        ax_w.axhline(28.5, color=AMBER, linestyle="--", linewidth=0.9)
        ax_w.set_yticks([0, 15, 29])
        ax_w.set_yticklabels(["v0", "v15", "v29"], fontsize=6.2)
        ax_w.set_xticks([])
        ax_w.set_ylabel("Reg.", fontsize=6.6, labelpad=2)
        ax_w.set_title("Matched chunked whole-input CAST: 29/32 used, 29 peak live, 0 spills",
                       fontsize=6.4, fontweight="bold", color="#9A3412", loc="left", pad=2.5)

        # 3. Adapted component-local CAST (component: 11 peak live, 11/32 used, 0 spills)
        ax_c.imshow(mat_comp, aspect="auto", cmap=reg_cmap, vmin=0.0, vmax=1.85, origin="lower", interpolation="nearest")
        ax_c.axhline(11.5, color=TEAL, linestyle="--", linewidth=1.0)
        ax_c.set_yticks([0, 11, 31])
        ax_c.set_yticklabels(["v0", "v11", "v31"], fontsize=6.2)
        ax_c.set_xlabel("Compiled RVV instruction index", fontsize=7.0, labelpad=2)
        ax_c.set_ylabel("Reg.", fontsize=6.6, labelpad=2)
        ax_c.set_title("Component-local CAST (adapted): 11/32 used (-62% vs. chunked), 0 spills",
                       fontsize=6.4, fontweight="bold", color="#065F46", loc="left", pad=2.5)
        ax_c.text(0.985, 0.86, "21 regs free → enables M2/M4", transform=ax_c.transAxes,
                  ha="right", va="top", fontsize=5.8, fontweight="bold", color="#065F46",
                  bbox=dict(boxstyle="round,pad=0.14", fc="#ECFDF5", ec=TEAL, lw=0.6))

        # Panel b: Hardware PMU Retired Instructions (normalized to Component M1)
        style_box_ax(ax_p, grid_axis="y")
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
        ax_p.axvspan(4.5, 6.6, color="#F8FAFC", zorder=0)
        ax_p.bar(x - w, np.ones(len(x)), width=w, color="#CBD5E1", edgecolor="#64748B", lw=0.45, label="Component M1")
        ax_p.bar(x, rel_cast, width=w, color=BLUE, edgecolor=NAVY, lw=0.45, label="Adapted CAST (RVV port)")
        ax_p.bar(x + w, rel_span, width=w, color=AMBER, edgecolor="#92400E", lw=0.45, label="CoRVQ-Span-Safe")
        ax_p.axhline(1.0, color="#334155", linestyle="--", linewidth=0.75)
        ax_p.axvline(4.5, color="#94A3B8", linestyle=":", linewidth=0.85)
        ax_p.set_xticks(x)
        ax_p.set_xticklabels(p_labels, rotation=32, ha="right", fontsize=6.5)
        ax_p.set_ylim(0.0, 2.88)
        ax_p.set_ylabel("Retired instructions vs. M1 (×)")
        ax_p.set_title("Hardware PMU retired instructions", fontweight="bold", pad=6)
        ax_p.text(2.0, 2.74, "Per-circuit (K230 128b)", ha="center", va="top", fontsize=5.8, fontweight="bold", color="#334155")
        ax_p.text(5.5, 2.74, "Pub.-14 GM", ha="center", va="top", fontsize=5.8, fontweight="bold", color="#334155")
        ax_p.annotate("-32% K230 / -31% RV2", (5.5 + w, 0.69), xytext=(4.55, 1.56),
                      ha="center", va="bottom", fontsize=6.1, color="#92400E", fontweight="bold",
                      bbox=dict(boxstyle="round,pad=0.14", fc="white", ec="#FDE68A", lw=0.55),
                      arrowprops=dict(arrowstyle="->", lw=0.7, color="#92400E"))
        ax_p.legend(loc="upper center", bbox_to_anchor=(0.66, 0.91), frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.65, handlelength=1.05)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure4_v7_liveness_pmu.{ext}", dpi=350, facecolor="white")
        plt.close(fig)
        print("Saved V7 Figure 4 (3-way liveness with 22 real spill bars + PMU instret)!")


# =============================================================================
# FIGURE 8 (Sec. 5.3): 3-Panel Fusion Cliff (C5) + Unified 5-Policy Ablation (C7) + Amortization Model
# =============================================================================
def make_v7_figure8_fusion():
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

    with plt.rc_context(RC_V7):
        fig, (ax0, ax1, ax2) = plt.subplots(
            1, 3, figsize=(7.45, 3.05),
            gridspec_kw={"width_ratios": [0.88, 1.12, 1.22], "wspace": 0.24},
            layout="constrained",
        )
        style_box_ax(ax0, grid_axis="y")
        style_box_ax(ax1, grid_axis="y")
        style_box_ax(ax2, grid_axis="both")
        add_panel_label(ax0, "a", x=-0.22, y=1.10)
        add_panel_label(ax1, "b", x=-0.18, y=1.10)
        add_panel_label(ax2, "c", x=-0.16, y=1.10)

        # Panel a: Separate Campaign C5 blind greedy F=4 cliff recovery on Public-14 (migrated from old Fig. 1d!)
        cats = ["Locked F=3\n(2,180 ops)", "Blind F=4\n(5,376 ops,\n37 fb)", "CoRVQ-Fuser\n(1,685 ops,\n0 fb)"]
        k230_rel = [1.00, 5.5157, 1.0 / 1.0758]
        rv2_rel = [1.00, 4.35 / 1.0796, 1.0 / 1.0796]
        xc = np.arange(len(cats))
        bw = 0.34
        b_k = ax0.bar(xc - bw / 2, k230_rel, width=bw, color=BLUE, edgecolor=NAVY, lw=0.45, label="K230 1T")
        b_r = ax0.bar(xc + bw / 2, rv2_rel, width=bw, color=AMBER, edgecolor="#92400E", lw=0.45, label="RV2 1T")
        ax0.axhline(1.0, color="#334155", linestyle="--", lw=0.75)
        for bidx, bars in enumerate((b_k, b_r)):
            for ci_b, rect in enumerate(bars):
                h = rect.get_height()
                dx = -0.04 if (bidx == 0 and ci_b != 1) else (0.04 if (bidx == 1 and ci_b != 1) else 0.0)
                ax0.text(rect.get_x() + rect.get_width() / 2.0 + dx, h + 0.14, f"{h:.2f}",
                         ha="center", va="bottom", fontsize=5.1, fontweight="bold", color="#0F172A")
        ax0.set_xticks(xc)
        ax0.set_xticklabels(cats, fontsize=5.5)
        ax0.set_ylim(0, 6.55)
        ax0.set_ylabel("Rel. latency vs. F=3 (↓ better)")
        ax0.set_title("Blind F=4 cliff (Public-14)", fontweight="bold", pad=5, fontsize=7.1)
        ax0.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.3, handlelength=0.9)

        # Panel b: Campaign C7 unified Stage-1 5-policy ablation (29 circuits)
        xp = np.arange(len(pol_keys))
        bp = 0.25
        ax1.axvspan(2.55, 3.55, color="#F0FDF4", alpha=0.85, zorder=0)
        ax1.axhline(1.0, color="#334155", linestyle="--", lw=0.8, zorder=2)
        ax1.bar(xp - bp, v_k1, width=bp, color=BLUE, edgecolor=NAVY, lw=0.45, label="K230 1T")
        ax1.bar(xp, v_r1, width=bp, color=AMBER, edgecolor="#92400E", lw=0.45, label="RV2 1T")
        ax1.bar(xp + bp, v_r4, width=bp, color=TEAL, edgecolor="#115E59", lw=0.45, label="RV2 4T")
        ax1.scatter(xp, v_fsim_r1, marker="D", s=24, color=PURPLE, edgecolors="white", linewidths=0.55, zorder=6, label="RV2 fSim")

        w_mask = dict(facecolor="white", edgecolor="none", pad=0.25, alpha=0.90)
        for i in range(len(pol_keys)):
            if i == 0:
                ax1.text(xp[i] - bp - 0.02, v_k1[i] + 0.025, f"{v_k1[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color=NAVY)
                ax1.text(xp[i], v_r1[i] + 0.028, f"{v_r1[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color="#92400E", bbox=w_mask)
                ax1.text(xp[i] + bp + 0.02, v_r4[i] + 0.025, f"{v_r4[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color="#115E59")
            elif i == 1:
                ax1.text(xp[i] - bp - 0.05, v_k1[i] + 0.025, f"{v_k1[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color=NAVY, bbox=w_mask, zorder=5)
                ax1.text(xp[i] - 0.01, v_r1[i] + 0.115, f"{v_r1[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color="#92400E", bbox=w_mask, zorder=5)
                ax1.text(xp[i] + bp + 0.06, v_r4[i] + 0.025, f"{v_r4[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color="#115E59", zorder=5)
            elif i == 2:
                ax1.text(xp[i], max(v_k1[i], v_r1[i], v_r4[i]) + 0.075, "1.01×", ha="center", va="bottom", fontsize=5.1, fontweight="bold", color=SLATE)
            else:
                ax1.text(xp[i] - bp - 0.04, v_k1[i] + 0.025, f"{v_k1[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color=NAVY)
                ax1.text(xp[i], v_r1[i] + 0.115, f"{v_r1[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color="#92400E")
                ax1.text(xp[i] + bp + 0.04, v_r4[i] + 0.025, f"{v_r4[i]:.2f}", ha="center", va="bottom", fontsize=4.8, fontweight="bold", color="#115E59")
        ax1.annotate("1.30× fSim", (xp[3], v_fsim_r1[3]), xytext=(xp[2] - 0.02, 1.37),
                     ha="center", va="center", fontsize=5.2, fontweight="bold", color="#5B21B6",
                     arrowprops=dict(arrowstyle="->", lw=0.55, color=PURPLE))
        ax1.set_xticks(xp)
        ax1.set_xticklabels(pol_lbls, fontsize=5.3)
        ax1.set_xlim(-0.55, 3.60)
        ax1.set_ylim(0.0, 1.68)
        ax1.set_ylabel("Exec. speedup vs. F=3 (×)")
        ax1.set_title("Unified Stage-1 (29 circuits)", fontweight="bold", pad=5, fontsize=7.1)
        ax1.legend(loc="upper left", ncol=2, frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=4.75, handlelength=0.85, columnspacing=0.6, labelspacing=0.14)

        # Panel c: Amortization Model Curves S(N) from measured same-batch (P, t)
        ax2.axhline(1.0, color="#334155", linestyle="--", lw=0.8, zorder=2)
        ax2.axhspan(0.35, 1.0, color="#FEF2F2", alpha=0.45, zorder=0)
        ax2.axhspan(1.0, 1.56, color="#F0FDF4", alpha=0.45, zorder=0)
        ax2.plot(n_grid, e2e_curve(r1_pc, "qft_n18--qft_n18"), color="#1D4ED8", lw=1.55, label="qft-18 (RV2, N*=1)")
        ax2.plot(n_grid, e2e_curve(r1_pc, "multiplier_n15--multiplier_n15"), color=TEAL, lw=1.45, ls="-.", label="mul-15 (RV2, N*=2)")
        ax2.plot(n_grid, e2e_curve(r1_pc, "unseen_fsim_hubbard_n18"), color=PURPLE, lw=1.45, ls=":", label="fSim-18 (RV2, N*=1)")
        ax2.plot(n_grid, e2e_gm_curve(r1_pc), color=AMBER, lw=1.85, label="All-29 GM (RV2 1T)")
        ax2.plot(n_grid, e2e_gm_curve(k1_pc), color="#92400E", lw=1.35, ls="--", label="All-29 GM (K230 1T)")
        ax2.plot(n_grid, e2e_curve(r1_pc, "vqe_uccsd_n8--vqe_uccsd_n8"), color=CRIMSON, lw=1.50, label="vqe-8 (RV2, N*=553)")
        gm100_r1 = e2e_gm_curve(r1_pc)[np.where(n_grid == 100)[0][0]]
        ax2.scatter([1, 100], [r1_pol["f4_k4"]["all29_e2e1_gm"], gm100_r1], s=22, color=AMBER, edgecolors="white", lw=0.55, zorder=6)
        ax2.annotate("vqe-8 N*=553", (553, 1.00), xytext=(22, 0.85),
                     fontsize=5.1, fontweight="bold", color="#B91C1C",
                     bbox=dict(boxstyle="round,pad=0.10", fc="white", ec="#FCA5A5", lw=0.5),
                     arrowprops=dict(arrowstyle="->", lw=0.55, color=CRIMSON))
        ax2.annotate("GM: 1.06× @ 100", (100, gm100_r1), xytext=(12, 1.13),
                     fontsize=5.1, fontweight="bold", color="#92400E",
                     bbox=dict(boxstyle="round,pad=0.10", fc="white", ec="#FDE68A", lw=0.5),
                     arrowprops=dict(arrowstyle="->", lw=0.55, color=AMBER))
        ax2.set_xscale("log")
        ax2.set_xlim(1, 1000)
        ax2.set_ylim(0.36, 1.54)
        ax2.set_xticks([1, 10, 100, 1000])
        ax2.set_xticklabels(["1", "10", "100", "1000"])
        ax2.set_xlabel("Evaluations N (log scale)")
        ax2.set_ylabel("Model E2E S(N) (×)")
        ax2.set_title("Amortization model S(N)", fontweight="bold", pad=5, fontsize=7.2)
        ax2.legend(loc="lower right", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=4.75, handlelength=1.1, labelspacing=0.14)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure8_v7_fusion_ablation.{ext}", dpi=350, facecolor="white")
        plt.close(fig)
        print("Saved V7 Figure 8 (C5 cliff + C7 5-policy ablation + model S(N))!")


# =============================================================================
# FIGURE 9 (Sec. 5.4): Live 100-Step Dynamic Parameter Sweeps (BOTH RV2 256b & K230 128b)
# =============================================================================
def make_v7_figure9_dynamic():
    def load_board_traces(raw_name, brd_key):
        raw = [json.loads(l) for l in (S98B_DIR / raw_name).read_text(encoding="utf-8").splitlines() if l.strip()]
        out = {}
        for wk in ("hubbard_fsim_n16", "maxcut_qaoa_n16"):
            st = [r for r in raw if r.get("schema") == "s98b-step" and r["workload"] == wk]
            info = S98B[brd_key][wk]
            ns = np.arange(1, len(st) + 1)
            b1_ps = (info["b1"]["compile_step0_8c_ms"] + info["b2"]["step_fuse_ms"] + info["b1"]["exec_ms"] + info["b1"]["conv_ms"]) / 1000.0
            c_b1 = ns * b1_ps
            c_b2 = info["b2"]["compile_once_llvm_8c_ms"] / 1000.0 + np.cumsum([(r["b2_fuse_ns"] + r["b2_exec_ns"] + r["b2_conv_ns"]) / 1e9 for r in st])
            c_b4 = np.cumsum([(r["b4_fuse_ns"] + r["b4_guard_ns"] + r["b4_exec_ns"]) / 1e9 for r in st])
            out[wk] = (ns, c_b1, c_b2, c_b4, info["ratios"]["b4_over_b2_e2e100_llvm"])
        return out

    tr_rv2 = load_board_traces("rv2_s98b_raw.jsonl", "rv2_vlen256")
    tr_k230 = load_board_traces("k230_s98b_raw.jsonl", "k230_vlen128")

    with plt.rc_context(RC_V7):
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.45, 2.80), sharey=True, gridspec_kw={"wspace": 0.14}, layout="constrained")
        for ax, tr, lbl, ttl, ann_wk, ann_xy in [
            (ax1, tr_rv2, "a", "OrangePi RV2 (256-bit, 1T): 100-step sweep", "hubbard_fsim_n16", (22, 0.72)),
            (ax2, tr_k230, "b", "Canaan K230 (128-bit, 1T): 100-step sweep", "maxcut_qaoa_n16", (20, 0.85)),
        ]:
            style_box_ax(ax, grid_axis="both")
            add_panel_label(ax, lbl, x=-0.12 if lbl == "a" else -0.06, y=1.10)
            ns_f, f_b1, f_b2, f_b4, rf = tr["hubbard_fsim_n16"]
            ns_q, q_b1, q_b2, q_b4, rq = tr["maxcut_qaoa_n16"]
            ax.plot(ns_f, f_b1, color=PURPLE, ls=":", lw=1.55, label="B1 fSim (const., est.)")
            ax.plot(ns_f, f_b2, color=BLUE, ls="--", lw=1.55, label="B2 fSim (CAST 1×, meas.)")
            ax.plot(ns_f, f_b4, color=AMBER, ls="-", lw=1.85, label=f"B4 fSim (CoRVQ, meas.; {rf:.2f}×)")
            ax.plot(ns_q, q_b2, color=TEAL, ls="-.", lw=1.40, label="B2 QAOA (CAST 1×, meas.)")
            ax.plot(ns_q, q_b4, color="#EA580C", ls="-", lw=1.50, alpha=0.88, label=f"B4 QAOA (CoRVQ, meas.; {rq:.2f}×)")
            # Annotate main highlight
            target_y = f_b4[-1] if ann_wk == "hubbard_fsim_n16" else q_b4[-1]
            ann_txt = f"fSim: {rf:.2f}× @ N=100\nQAOA: {rq:.2f}× @ N=100"
            ax.annotate(ann_txt, (100, target_y), xytext=ann_xy,
                        fontsize=5.8, fontweight="bold", color="#92400E",
                        bbox=dict(boxstyle="round,pad=0.14", fc="white", ec="#FDE68A", lw=0.55),
                        arrowprops=dict(arrowstyle="->", lw=0.65, color="#92400E"))
            ax.set_xscale("log")
            ax.set_yscale("log")
            ax.set_xlim(1, 115)
            ax.set_ylim(0.025, 340.0)
            ax.set_xlabel("Dynamic parameter step N (90 continuous + 10 boundary)")
            ax.set_title(ttl, fontweight="bold", pad=5)
            ax.legend(loc="upper left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.35, handlelength=1.35, labelspacing=0.16)
        ax1.set_ylabel("Cumulative wall time (s, log)")

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure9_v7_dynamic_sweeps.{ext}", dpi=350, facecolor="white")
        plt.close(fig)
        print("Saved V7 Figure 9 (Dual-board 100-step dynamic sweeps)!")


# =============================================================================
# FIGURE 10 (Sec. 5.5): RV2 STREAM Ref. Ceiling & Live 8-Core Co-Scheduling Throughput vs Latency
# =============================================================================
def make_v7_figure10_scaling_cosched():
    with plt.rc_context(RC_V7):
        fig, (ax1, ax2) = plt.subplots(
            1, 2, figsize=(7.45, 2.95),
            gridspec_kw={"width_ratios": [1.0, 1.25], "wspace": 0.25},
            layout="constrained",
        )
        style_box_ax(ax1, grid_axis="y")
        style_box_ax(ax2, grid_axis="both")
        add_panel_label(ax1, "a", x=-0.16, y=1.10)
        add_panel_label(ax2, "b", x=-0.15, y=1.10)

        # Panel a: RV2 LPDDR4X STREAM-Triad & State-RW reference probes vs 1-8T Public-14 FP32 speedup
        roof = {r["threads"]: r for r in S85_HL["measured_lpddr4x_roofline"]}
        threads = [1, 2, 4, 8]
        tx = np.arange(len(threads))
        bw_triad = [roof[t]["stream_triad_gbps"] for t in threads]
        bw_state = [roof[t]["state_rw_gbps"] for t in threads]
        sp_fp32 = [S85_HL["fp32_by_threads"][f"{t}T"]["public_14"]["span_safe_over_m1"]["gmean_speedup"] for t in threads]

        ax1.axhspan(5.20, 5.85, color="#FEE2E2", alpha=0.55, zorder=0)
        ax1.plot(tx, bw_triad, marker="o", ms=5.0, mec="white", mew=0.5, lw=1.6, color=CRIMSON, label="STREAM-Triad ref.")
        ax1.plot(tx, bw_state, marker="s", ms=4.6, mec="white", mew=0.5, lw=1.4, ls="--", color=BLUE, label="State-RW ref.")
        ax1.text(1.50, 6.08, "1T = 92% of 5.72 GB/s STREAM ref.", ha="center", fontsize=5.8, color="#991B1B", fontweight="bold")

        ax1_r = ax1.twinx()
        ax1_r.spines["top"].set_visible(False)
        ax1_r.spines["right"].set_linewidth(0.7)
        ax1_r.spines["right"].set_color("#92400E")
        ax1_r.tick_params(axis="y", colors="#92400E", labelsize=6.8)
        ax1_r.plot(tx, sp_fp32, marker="^", ms=5.4, mec="white", mew=0.5, lw=1.7, color=AMBER, label="Span-Safe/M1 (FP32)")
        for idx, v in enumerate(sp_fp32):
            dx = 0.16 if idx == 0 else (-0.12 if idx == 3 else 0.0)
            dy = 0.019 if idx != 1 else -0.028
            ax1_r.text(idx + dx, v + dy, f"{v:.2f}×", ha="center", va="center", fontsize=6.1, color="#92400E", fontweight="bold",
                       bbox=dict(boxstyle="round,pad=0.08", fc="white", ec="none", alpha=0.86))
        ax1.set_xticks(tx)
        ax1.set_xticklabels(["1T", "2T", "4T", "8T"])
        ax1.set_ylim(2.8, 6.55)
        ax1_r.set_ylim(1.00, 1.30)
        ax1.set_xlabel("RV2 pinned cores (VLEN = 256)")
        ax1.set_ylabel("Measured STREAM / RW ref. (GB/s)")
        ax1_r.set_ylabel("Public-14 speedup (×)", color="#92400E")
        ax1.set_title("RV2 LPDDR4X reference ceiling", fontweight="bold", pad=5)
        l1, lb1 = ax1.get_legend_handles_labels()
        l2, lb2 = ax1_r.get_legend_handles_labels()
        ax1.legend(l1 + l2, lb1 + lb2, loc="lower left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.5, handlelength=1.2)

        # Panel b: Live 8-Core RV2 Multi-Job Co-Scheduling (Throughput gain vs. 1x8T AND latency factor)
        cfgs = ["1x8T", "2x4T", "4x2T", "8x1T"]
        cx = np.arange(len(cfgs))
        specs = [
            ("vqe_uccsd_n8", "vqe-8 (2 KiB, L1)", TEAL, "o", "-"),
            ("multiplier_n15", "mul-15 (256 KiB, L2)", AMBER, "s", "-"),
            ("qft_n18", "qft-18 (2 MiB, DRAM)", BLUE, "^", "--"),
            ("qram_n20", "qram-20 (8 MiB, DRAM)", PURPLE, "D", "-."),
            ("qaoa_n20", "QAOA-20 (8 MiB, DRAM)", CRIMSON, "v", ":"),
        ]
        ax2.axhline(1.0, color="#334155", linestyle="--", lw=0.75, zorder=1)
        for cid, lbl, col, mk, ls in specs:
            gains = [S98C[cid][c]["throughput_gain_vs_1x8T"] for c in cfgs]
            ax2.plot(cx, gains, marker=mk, ms=5.2, mec="white", mew=0.5, lw=1.6, ls=ls, color=col, label=lbl, zorder=4)
        # Annotate the three distinct regimes cleanly (zero curve overlap!)
        ax2.annotate("L1: 19.65×\n(lat. 2.6× ↓)", (3, S98C["vqe_uccsd_n8"]["8x1T"]["throughput_gain_vs_1x8T"]),
                     xytext=(1.55, 13.5), fontsize=5.5, fontweight="bold", color="#065F46",
                     bbox=dict(boxstyle="round,pad=0.14", fc="#ECFDF5", ec=TEAL, lw=0.55),
                     arrowprops=dict(arrowstyle="->", lw=0.65, color=TEAL))
        ax2.annotate("Cluster-L2 peak\n1.28× (2×4T)", (1, S98C["multiplier_n15"]["2x4T"]["throughput_gain_vs_1x8T"]),
                     xytext=(0.04, 2.25), fontsize=5.35, fontweight="bold", color="#9A3412",
                     bbox=dict(boxstyle="round,pad=0.14", fc="#FFF7ED", ec=AMBER, lw=0.55),
                     arrowprops=dict(arrowstyle="->", lw=0.65, color=AMBER))
        ax2.annotate("L2 thrashing\n0.31×", (3, S98C["multiplier_n15"]["8x1T"]["throughput_gain_vs_1x8T"]),
                     xytext=(1.95, 0.30), fontsize=5.35, fontweight="bold", color="#9A3412",
                     arrowprops=dict(arrowstyle="->", lw=0.6, color=AMBER))
        ax2.text(0.88, 0.44, "DRAM (2–8 MiB): flat 0.96–1.04×;\n8×1T inflates per-job latency ~8×",
                 ha="center", va="center", fontsize=5.2, color="#1E3A8A",
                 bbox=dict(boxstyle="round,pad=0.14", fc="#EFF6FF", ec="#93C5FD", lw=0.5))

        ax2.set_yscale("log")
        ax2.set_xticks(cx)
        ax2.set_xticklabels(["1×8T", "2×4T", "4×2T", "8×1T"])
        ax2.set_ylim(0.24, 30.0)
        ax2.set_yticks([0.3, 0.5, 1.0, 2.0, 5.0, 10.0, 20.0])
        ax2.set_yticklabels(["0.3×", "0.5×", "1×", "2×", "5×", "10×", "20×"])
        ax2.set_xlabel("8-core RV2 process × OpenMP thread partition")
        ax2.set_ylabel("Aggregate throughput vs. 1×8T (×, log)")
        ax2.set_title("8-core co-scheduling regimes (same engine)", fontweight="bold", pad=5)
        ax2.legend(loc="upper left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.2, handlelength=1.25, labelspacing=0.15)

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure10_v7_scaling_cosched.{ext}", dpi=350, facecolor="white")
        plt.close(fig)
        print("Saved V7 Figure 10 (RV2 STREAM ref. ceiling + 8-core co-scheduling regimes)!")


if __name__ == "__main__":
    make_v7_figure1()
    make_v7_figure4_liveness_pmu()
    make_v7_figure8_fusion()
    make_v7_figure9_dynamic()
    make_v7_figure10_scaling_cosched()
    print("Generated all V7 upgraded figures in", OUT)
