"""Campaign S108: Final Publication-Grade Polish for Figure 1 and Figure 3 (350 DPI PNG + SVG).

Exact S108 refinements (all other 8 figures untouched):
  - Figure 1:
      * Keeps the valid 8x8 (h = 3, d = 8) fused unitary ([4, 2, 2], k = 4) and its
        explicit 8-vertex support graph G_U + scalar categories.
      * Removes the decorative PPT banner title and verbose sentence blurbs.
      * Reframes the right-hand tracks as 'Four Coordinated Design Decisions' with NO
        sequential 1./2./3./4. execution numbering (never implying wrong execution order).
  - Figure 3:
      * Explicitly scopes K230's M2 example in Panel (b) to legal m* >= 2:
        'FP32: S/L = 2 (K230, M2 if m* >= 2) / 1 (RV2, M1) | FP64: 4 / 2'.
      * Retains exact FP32/FP64 byte-offset & EMUL mapping and verbatim Algorithm 1 Step 3
        Span-Safe Guard ('retain indexed execution at m*').
"""
import pathlib
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

ROOT = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\qsim\submission\20261119-s80-advisor-revision")
OUT_V7 = ROOT / "figures_v7"
OUT_FIG = ROOT / "figures"
OUT_V7.mkdir(parents=True, exist_ok=True)
OUT_FIG.mkdir(parents=True, exist_ok=True)

NAVY = "#1E3A8A"
BLUE = "#2563EB"
TEAL = "#0F766E"
AMBER = "#B45309"
SLATE = "#334155"
INK = "#0F172A"
MUTED = "#475569"


def _arrow(ax, x0, y0, x1, y1, color="#475569", lw=1.2, ls="-", rad=0.0):
    ax.add_patch(FancyArrowPatch(
        (x0, y0), (x1, y1),
        arrowstyle="-|>,head_width=2.6,head_length=4.2",
        linestyle=ls, color=color, linewidth=lw,
        connectionstyle=f"arc3,rad={rad}",
        transform=ax.transAxes, zorder=6,
    ))


# =============================================================================
# FIGURE 1: Valid 8x8 ([4,2,2], k=4) + G_U -> Four Coordinated Design Decisions
# =============================================================================
def make_s108_figure1():
    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans", "Arial"],
        "font.size": 7.6,
        "mathtext.default": "regular",
        "svg.fonttype": "none",
    })
    FIG_W, FIG_H = 7.45, 3.05
    fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")
    ax = fig.add_axes([0.008, 0.018, 0.984, 0.964])
    ax.set_xlim(0, 1)
    ax.set_ylim(0, 1)
    ax.axis("off")

    ax_w_in = 0.984 * FIG_W
    ax_h_in = 0.964 * FIG_H

    # =========================================================================
    # LEFT: Genuine 8x8 Unitary (h=3, d=8, [4,2,2], k=4) -> 8-vertex G_U
    # =========================================================================
    lx, lw = 0.012, 0.232
    lcx = lx + lw / 2.0

    ax.add_patch(FancyBboxPatch(
        (lx, 0.025), lw, 0.950,
        boxstyle="round,pad=0.003,rounding_size=0.010",
        facecolor="#F8FAFC", edgecolor="#CBD5E1", linewidth=0.85,
        transform=ax.transAxes, zorder=1,
    ))

    ax.text(lcx, 0.955, r"Fused $8 \times 8$ Unitary $U$ ($h = 3$)",
            transform=ax.transAxes, ha="center", va="top",
            fontsize=7.3, fontweight="bold", color=INK, zorder=4)

    cx = 0.0130
    cy = cx * (ax_w_in / ax_h_in)
    ox = lcx - 4.0 * cx
    oy = 0.568

    for r in range(8):
        for c in range(8):
            if r < 4 and c < 4:
                fc = NAVY if r == c else "#60A5FA"
            elif 4 <= r < 6 and 4 <= c < 6:
                fc = TEAL if r == c else "#5EEAD4"
            elif 6 <= r < 8 and 6 <= c < 8:
                fc = AMBER if r == c else "#FCD34D"
            else:
                fc = "#E2E8F0"
            ax.add_patch(mpatches.Rectangle(
                (ox + c * cx, oy + (7 - r) * cy), cx * 0.85, cy * 0.85,
                facecolor=fc, edgecolor="none", transform=ax.transAxes, zorder=3,
            ))

    ax.text(lcx, 0.548, "Nonzero pattern & categories\n(0, ±1, general)",
            transform=ax.transAxes, ha="center", va="top",
            fontsize=5.65, color=MUTED, linespacing=1.24, zorder=4)

    _arrow(ax, lcx, 0.478, lcx, 0.425, color=NAVY, lw=1.2)

    ax.text(lcx, 0.418, r"Support Graph $G_U$ (8 states)",
            transform=ax.transAxes, ha="center", va="top",
            fontsize=6.6, fontweight="bold", color=NAVY, zorder=4)

    g_y_top, g_y_bot = 0.326, 0.228
    c1_pts = [(lcx - 0.072, g_y_top), (lcx - 0.028, g_y_top), (lcx - 0.028, g_y_bot), (lcx - 0.072, g_y_bot)]
    c2_pts = [(lcx + 0.024, g_y_top), (lcx + 0.024, g_y_bot)]
    c3_pts = [(lcx + 0.072, g_y_top), (lcx + 0.072, g_y_bot)]

    for i in range(4):
        for j in range(i + 1, 4):
            ax.plot([c1_pts[i][0], c1_pts[j][0]], [c1_pts[i][1], c1_pts[j][1]],
                    color="#93C5FD", lw=1.0, transform=ax.transAxes, zorder=3)
    ax.plot([c2_pts[0][0], c2_pts[1][0]], [c2_pts[0][1], c2_pts[1][1]], color=TEAL, lw=1.4, transform=ax.transAxes, zorder=3)
    ax.plot([c3_pts[0][0], c3_pts[1][0]], [c3_pts[0][1], c3_pts[1][1]], color=AMBER, lw=1.4, transform=ax.transAxes, zorder=3)

    rad_x = 0.0082
    rad_y = rad_x * (ax_w_in / ax_h_in)
    for pts, col in [(c1_pts, NAVY), (c2_pts, TEAL), (c3_pts, AMBER)]:
        for (vx, vy) in pts:
            ax.add_patch(mpatches.Ellipse(
                (vx, vy), width=2 * rad_x, height=2 * rad_y,
                facecolor=col, edgecolor="white", linewidth=0.7, transform=ax.transAxes, zorder=5,
            ))

    ax.plot([lx + 0.012, lx + lw - 0.012], [0.175, 0.175], color="#CBD5E1", lw=0.7, transform=ax.transAxes, zorder=2)
    ax.text(
        lcx, 0.158,
        r"Max component: $k = 4$" + "\n"
        r"Partition shape: $[4, 2, 2]$" + "\n"
        "Exact scalar categories",
        transform=ax.transAxes, ha="center", va="top",
        fontsize=6.25, fontweight="bold", color=INK, linespacing=1.42, zorder=4,
    )

    # =========================================================================
    # MIDDLE: Four Coordinated Design Decisions (No Sequential Stage Numbers!)
    # =========================================================================
    px, pw = 0.286, 0.538
    ax.text(px + 0.002, 0.962, "Four Coordinated Design Decisions",
            transform=ax.transAxes, ha="left", va="top",
            fontsize=7.4, fontweight="bold", color=SLATE, zorder=4)
    ax.plot([px, px + pw], [0.900, 0.900], color="#CBD5E1", lw=0.8, transform=ax.transAxes, zorder=2)

    sh = 0.178
    ys = [0.695, 0.478, 0.261, 0.044]

    bus_x = 0.264
    ax.plot([lx + lw + 0.004, bus_x], [0.240, 0.240], color=SLATE, lw=1.2, transform=ax.transAxes, zorder=4)
    ax.plot([bus_x, bus_x], [ys[-1] + sh / 2, ys[0] + sh / 2], color=SLATE, lw=1.2, transform=ax.transAxes, zorder=4)

    decisions = [
        (
            NAVY,
            "Register Feasibility  (§3.2, Props. 1–2)",
            r"$k$  →  component-local writeback; shared FP32/FP64 indexed $m^*(k)$",
        ),
        (
            TEAL,
            "Gated Four-Qubit Fusion  (§3.4)",
            r"$k \leq 4$ library gate + full-support commutation  →  0 dense fallbacks",
        ),
        (
            BLUE,
            "Canonical Routing & Sweeps  (§3.4–3.5)",
            r"Partition shape & categories  →  $P^\top U P$ (137 / 21p / 64p) + 32B guard",
        ),
        (
            AMBER,
            "Span-Safe & Tier Execution  (§3.3, §5.5)",
            r"$m^*$, span $S$, VLEN/SEW, $|\psi|_{\mathrm{bytes}}$, cache tiers  →  vlseg2 / gather",
        ),
    ]

    for idx, (y_row, (acc, title, desc)) in enumerate(zip(ys, decisions)):
        _arrow(ax, bus_x, y_row + sh / 2, px - 0.005, y_row + sh / 2, color=acc, lw=1.2)
        ax.add_patch(mpatches.Rectangle(
            (px, y_row + 0.014), 0.007, sh - 0.028,
            facecolor=acc, edgecolor="none", transform=ax.transAxes, zorder=4,
        ))
        ax.text(px + 0.018, y_row + sh - 0.020, title,
                transform=ax.transAxes, ha="left", va="top",
                fontsize=7.3, fontweight="bold", color=acc, zorder=5)
        ax.text(px + 0.018, y_row + 0.028, desc,
                transform=ax.transAxes, ha="left", va="bottom",
                fontsize=6.25, color=SLATE, zorder=5)
        if idx < 3:
            ax.plot([px, px + pw], [y_row - 0.020, y_row - 0.020],
                    color="#E2E8F0", lw=0.75, transform=ax.transAxes, zorder=2)

    # =========================================================================
    # RIGHT: Clean Minimalist Target Outcome
    # =========================================================================
    rx, rw = 0.864, 0.124
    col_x = 0.844
    for y_row in ys:
        ax.plot([px + pw + 0.004, col_x], [y_row + sh / 2, y_row + sh / 2],
                color="#94A3B8", lw=1.0, transform=ax.transAxes, zorder=4)
    ax.plot([col_x, col_x], [ys[-1] + sh / 2, ys[0] + sh / 2], color="#94A3B8", lw=1.0, transform=ax.transAxes, zorder=4)
    _arrow(ax, col_x, 0.455, rx - 0.004, 0.455, color=SLATE, lw=1.3)

    ax.add_patch(FancyBboxPatch(
        (rx, 0.215), rw, 0.480,
        boxstyle="round,pad=0.003,rounding_size=0.010",
        facecolor="#F8FAFC", edgecolor=SLATE, linewidth=0.95,
        transform=ax.transAxes, zorder=3,
    ))
    rcx = rx + rw / 2.0
    ax.text(rcx, 0.658, "In-Place\nUpdate", transform=ax.transAxes,
            ha="center", va="top", fontsize=7.6, fontweight="bold", color=INK, linespacing=1.22, zorder=5)
    ax.text(rcx, 0.506, r"$|\psi\rangle \leftarrow U|\psi\rangle$", transform=ax.transAxes,
            ha="center", va="top", fontsize=7.0, fontweight="bold", color=NAVY, zorder=5)
    ax.plot([rx + 0.012, rx + rw - 0.012], [0.428, 0.428], color="#CBD5E1", lw=0.7, transform=ax.transAxes, zorder=4)
    ax.text(rcx, 0.390, "FP32 & FP64\nVLA binary\nNo runtime\ncompilation", transform=ax.transAxes,
            ha="center", va="top", fontsize=6.2, color=SLATE, linespacing=1.42, zorder=5)

    for ext in ("png", "svg"):
        fig.savefig(OUT_V7 / f"Figure1_v7_architecture.{ext}", dpi=350, facecolor="white")
    plt.close(fig)
    print("Saved S108 Figure 1 (clean 8x8 + G_U + Four Coordinated Design Decisions)!")


# =============================================================================
# FIGURE 3: Explicit K230 M2-if-m*>=2 & Exact Algorithm 1 Step 3 Span-Safe Guard
# =============================================================================
def make_s108_figure3():
    import sys
    sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
    import make_s107_figures as m107

    BLUE_F = "#0072B2"
    TEAL_F = "#009E73"
    AMBER_F = "#D55E00"
    PURPLE_F = "#6D28D9"

    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans", "Arial"],
        "font.size": 7.3,
        "mathtext.default": "regular",
        "svg.fonttype": "none",
    })

    FIG_W, FIG_H = 7.45, 3.85
    fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")

    # Panel (a)
    ax_a = fig.add_axes([0.010, 0.018, 0.480, 0.960])
    ax_a.set_xlim(0, 1)
    ax_a.set_ylim(0, 1)
    ax_a.axis("off")

    ax_a.text(0.008, 0.992, "a", transform=ax_a.transAxes, fontsize=10.4, fontweight="bold", color=INK, va="top")
    ax_a.text(0.056, 0.986, r"Short span: $Q = \{0, 2, 4\}$, $\min Q = 0 \Rightarrow S = 1 < L$",
              transform=ax_a.transAxes, fontsize=7.8, fontweight="bold", color=INK, va="top")
    ax_a.add_patch(FancyBboxPatch(
        (0.008, 0.015), 0.984, 0.908,
        boxstyle="round,pad=0.004,rounding_size=0.014",
        facecolor="#FFFBF5", edgecolor="#FDBA74", linewidth=0.9, transform=ax_a.transAxes, zorder=1,
    ))
    m107._draw_bits(ax_a, 0.032, 0.752, 0.078, 0.098, {0, 2, 4},
                    r"Address bits $A(j) + T(t)$ ($n = 12$): target $q_0 = 0$ breaks contiguity", AMBER_F)
    ax_a.text(0.032, 0.715, r"Non-contiguous $A(j) \in \{0, 2, 8, 10, \ldots\}$  ($t = 1$ at $+1$)",
              transform=ax_a.transAxes, fontsize=6.0, color="#9A3412", ha="left", va="center")
    a_t0 = {0: "j0", 2: "j1", 8: "j2", 10: "j3"}
    a_t1 = {1: "t1", 3: "t1", 9: "t1", 11: "t1"}
    cells_a = {
        idx: (AMBER_F, "#7C2D12", "white", a_t0[idx]) if idx in a_t0
        else ("#FFEDD5", "#EA580C", "#9A3412", a_t1[idx]) if idx in a_t1
        else ("#F1F5F9", "#94A3B8", "#64748B", "·")
        for idx in range(16)
    }
    mem_a = m107._draw_mem(ax_a, 0.028, 0.525, 0.059, 0.108, cells_a,
                           r"Interleaved complex state $|\psi\rangle$ ([Re | Im], $2b$ bytes/slot):")
    idx_tops = m107._draw_vreg(ax_a, 0.255, 0.376, 0.172, 0.066, 4,
                               ["0 B (j0)", "16 B (j1)", "64 B (j2)", "80 B (j3)"],
                               "v_idx (32b)\nFP32: EMUL=m*", "#FEF3C7", "#B45309", "#78350F", 5.85, 5.55)
    for lane_i, m_idx in enumerate([0, 2, 8, 10]):
        sx, sy = mem_a[m_idx]
        tx, ty = idx_tops[lane_i]
        ax_a.add_patch(FancyArrowPatch(
            (sx, sy - 0.005), (tx, ty + 0.005), connectionstyle="arc3,rad=0.06",
            arrowstyle="-|>,head_width=2.2,head_length=3.4", color=AMBER_F, linewidth=0.95,
            transform=ax_a.transAxes, zorder=5,
        ))
    ax_a.text(0.585, 0.312, r"vluxseg2ei32.v  (indexed 2-field gather at $m^*$)",
              transform=ax_a.transAxes, ha="center", va="center", fontsize=6.1, fontweight="bold",
              color="#9A3412", bbox=dict(boxstyle="round,pad=0.20", fc="#FFEDD5", ec=AMBER_F, lw=0.85), zorder=6)
    ax_a.add_patch(FancyArrowPatch((0.585, 0.372), (0.585, 0.254),
                                   arrowstyle="-|>,head_width=2.5,head_length=3.6",
                                   color="#9A3412", linewidth=1.0, transform=ax_a.transAxes, zorder=4))
    m107._draw_vreg(ax_a, 0.255, 0.180, 0.172, 0.066, 4,
                    ["Re(ψ[0])", "Re(ψ[2])", "Re(ψ[8])", "Re(ψ[10])"], "v_re (m*)", "#DBEAFE", BLUE_F, NAVY, 5.8)
    m107._draw_vreg(ax_a, 0.255, 0.102, 0.172, 0.066, 4,
                    ["Im(ψ[0])", "Im(ψ[2])", "Im(ψ[8])", "Im(ψ[10])"], "v_im (m*)", "#EDE9FE", PURPLE_F, "#4C1D95", 5.8)
    ax_a.text(0.50, 0.062,
              r"FP32 shown: $8A(j)$, EMUL $= m^*$  |  FP64: $16A(j)$ (0, 32, 128, 160 B), EMUL $= m^*/2$",
              transform=ax_a.transAxes, ha="center", va="center", fontsize=5.35, fontweight="bold", color="#92400E")
    ax_a.text(0.50, 0.032,
              r"Crosses $S = 1$ boundaries to fill legal $m^*(k)$ vector lanes",
              transform=ax_a.transAxes, ha="center", va="center", fontsize=5.65, color=SLATE)

    # Panel (b)
    ax_b = fig.add_axes([0.508, 0.018, 0.482, 0.960])
    ax_b.set_xlim(0, 1)
    ax_b.set_ylim(0, 1)
    ax_b.axis("off")

    ax_b.text(0.008, 0.992, "b", transform=ax_b.transAxes, fontsize=10.4, fontweight="bold", color=INK, va="top")
    ax_b.text(0.056, 0.986, r"Long span: $Q = \{3, 4, 6\}$, $\min Q = 3 \Rightarrow S = 8 \geq L$",
              transform=ax_b.transAxes, fontsize=7.8, fontweight="bold", color=INK, va="top")
    ax_b.add_patch(FancyBboxPatch(
        (0.008, 0.015), 0.984, 0.908,
        boxstyle="round,pad=0.004,rounding_size=0.014",
        facecolor="#F4FBF8", edgecolor="#6EE7B7", linewidth=0.9, transform=ax_b.transAxes, zorder=1,
    ))
    m107._draw_bits(ax_b, 0.032, 0.752, 0.078, 0.098, {3, 4, 6},
                    r"Address bits $A(j) + T(t)$ ($n = 12$): low free bits $f_0, f_1, f_2$ intact", TEAL_F)
    bx0, bx1 = 0.032 + 9 * 0.078, 0.032 + 12 * 0.078 - 0.006
    ax_b.plot([bx0, bx0, bx1, bx1], [0.742, 0.727, 0.727, 0.742], color=TEAL_F, linewidth=1.15, transform=ax_b.transAxes)
    ax_b.text((bx0 + bx1) / 2.0, 0.715, r"$S = 2^3 = 8$",
              transform=ax_b.transAxes, fontsize=5.9, fontweight="bold", color="#065F46", ha="center", va="top")
    ax_b.text(0.032, 0.715, r"Groups $j = 0 \ldots 7$ contiguous ($t = 1$ at $+8$)",
              transform=ax_b.transAxes, fontsize=6.0, color="#065F46", ha="left", va="center")
    cells_b = {
        idx: (TEAL_F, "#065F46", "white", f"j{idx}") if idx < 8
        else ("#D1FAE5", "#059669", "#065F46", "t1")
        for idx in range(16)
    }
    m107._draw_mem(ax_b, 0.028, 0.525, 0.059, 0.108, cells_b,
                   r"Contiguous $S = 8$ amplitude span (zero index-vector loads):")
    m0, m7 = 0.028, 0.028 + 8 * 0.059 - 0.005
    ax_b.plot([m0, m0, m7, m7], [0.515, 0.500, 0.500, 0.515], color=TEAL_F, linewidth=1.2, transform=ax_b.transAxes)
    # Explicit K230 M2 conditioned on legal m* >= 2!
    ax_b.text(0.030, 0.474,
              r"FP32: $S/L = 2$ (K230, M2 if $m^* \geq 2$) / $1$ (RV2, M1)  |  FP64: $4$ / $2$",
              transform=ax_b.transAxes, ha="left", va="center",
              fontsize=5.35, fontweight="bold", color="#065F46")
    ax_b.text(0.555, 0.408, r"vlseg2e32/64.v  (unit-stride; $m = \min(m^*, S/L)$)",
              transform=ax_b.transAxes, ha="center", va="center", fontsize=6.05, fontweight="bold",
              color="#065F46", bbox=dict(boxstyle="round,pad=0.20", fc="#D1FAE5", ec=TEAL_F, lw=0.85), zorder=6)
    ax_b.add_patch(FancyArrowPatch((0.265, 0.456), (0.450, 0.428),
                                   arrowstyle="-|>,head_width=2.2,head_length=3.4",
                                   color=TEAL_F, linewidth=1.0, transform=ax_b.transAxes, zorder=4))
    ax_b.add_patch(FancyArrowPatch((0.555, 0.384), (0.555, 0.354),
                                   arrowstyle="-|>,head_width=2.4,head_length=3.5",
                                   color=TEAL_F, linewidth=1.0, transform=ax_b.transAxes, zorder=4))
    m107._draw_vreg(ax_b, 0.195, 0.288, 0.097, 0.060, 8, [f"R{i}" for i in range(8)],
                    "v_re\n(unit)", "#DBEAFE", BLUE_F, NAVY, 5.95, 5.9)
    m107._draw_vreg(ax_b, 0.195, 0.220, 0.097, 0.060, 8, [f"I{i}" for i in range(8)],
                    "v_im\n(unit)", "#EDE9FE", PURPLE_F, "#4C1D95", 5.95, 5.9)
    ax_b.add_patch(FancyBboxPatch(
        (0.026, 0.030), 0.948, 0.166,
        boxstyle="round,pad=0.004,rounding_size=0.010",
        facecolor="#FFFFFF", edgecolor="#0F766E", linewidth=0.9, transform=ax_b.transAxes, zorder=3,
    ))
    ax_b.text(0.042, 0.172, "Span-Safe Guard (Algorithm 1, Step 3; K230 512 KiB L2):",
              transform=ax_b.transAxes, fontsize=6.05, fontweight="bold", color="#0F766E", va="center", zorder=4)
    ax_b.text(
        0.042, 0.092,
        r"• If $S \geq L$ and $\neg(|\psi|_{\mathrm{bytes}} \geq 512\ \mathrm{KiB} \wedge S = 2L)$: unit-stride at $m = \min(m^*, S/L)$" + "\n"
        r"• Otherwise ($S < L$, or $|\psi|_{\mathrm{bytes}} \geq 512\ \mathrm{KiB} \wedge S = 2L$): retain indexed execution at $m^*$" + "\n"
        "  (512 KiB threshold is K230-calibrated; recalibrate on larger L2 caches)",
        transform=ax_b.transAxes, fontsize=5.35, color=INK, va="center", linespacing=1.42, zorder=4,
    )

    for out_dir, stem in [(OUT_FIG, "Figure2_memory_stride"), (OUT_V7, "Figure3_v7_memory_stride")]:
        for ext in ("png", "svg"):
            fig.savefig(out_dir / f"{stem}.{ext}", dpi=350, facecolor="white")
    plt.close(fig)
    print("Saved S108 Figure 3 (K230 M2 conditioned on m* >= 2 + exact Algorithm 1 guard)!")


def main():
    make_s108_figure1()
    make_s108_figure3()


if __name__ == "__main__":
    main()
