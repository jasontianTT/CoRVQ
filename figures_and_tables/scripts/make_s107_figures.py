"""Campaign S107: Publication-grade fixes for Figure 1 and Figure 3 (350 DPI PNG + SVG).

Exact S107 scientific & visual fixes:
  - Figure 1:
      * Replaces the invalid 6x6 illustrative matrix with a genuine 8x8 (h = 3, d = 2^3 = 8)
        fused unitary with block partition [4, 2, 2] (k = 4), paired directly with its
        8-vertex support graph G_U so readers visually distinguish nonzero pattern, support
        graph, max component k = 4, full partition shape [4, 2, 2], and scalar categories.
      * Replaces heavy PPT-style boxes and redundant hardware specs with clean, calm
        minimalist horizontal lanes showing the exact inputs to each layer (never claiming
        k alone determines every execution decision).
  - Figure 3:
      * Explicitly scopes byte offsets (0, 16, 64, 80 B), EMUL = m, and S/L values to FP32
        and states exact FP64 counterparts (16*A(j), EMUL = m/2; S = 4L K230 / 2L RV2).
      * Aligns the Span-Safe Guard strictly with Algorithm 1 Step 3 and Section 3.3:
        replaces "retain M4 gather" with "retain indexed execution at m*".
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
# FIGURE 1: Valid 8x8 Fused Unitary ([4,2,2], k=4) + G_U -> Minimalist Flow
# =============================================================================
def make_s107_figure1():
    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans", "Arial"],
        "font.size": 7.8,
        "mathtext.default": "regular",
        "svg.fonttype": "none",
    })
    FIG_W, FIG_H = 7.45, 3.30
    fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")
    ax = fig.add_axes([0.008, 0.015, 0.984, 0.970])
    ax.set_xlim(0, 1)
    ax.set_ylim(0, 1)
    ax.axis("off")

    ax_w_in = 0.984 * FIG_W
    ax_h_in = 0.970 * FIG_H

    # Clean minimal header line (no heavy outer PPT box!)
    ax.text(
        0.012, 0.972,
        "CoRVQ: Operator-Structure Extraction and Compile-Free RVV Execution",
        transform=ax.transAxes, fontsize=8.9, fontweight="bold",
        color=INK, ha="left", va="top", zorder=4,
    )
    ax.plot([0.012, 0.988], [0.896, 0.896], color="#CBD5E1", lw=0.8, transform=ax.transAxes, zorder=2)

    # =========================================================================
    # LEFT PANEL: Genuine 8x8 Fused Operator (h=3, d=8, shape [4,2,2], k=4)
    #             -> Explicit 8-vertex Support Graph G_U -> 3 Extracted Descriptors
    # =========================================================================
    lx = 0.014
    lw = 0.228
    lcx = lx + lw / 2.0

    # Subtle vertical panel container on left
    ax.add_patch(FancyBboxPatch(
        (lx, 0.032), lw, 0.832,
        boxstyle="round,pad=0.003,rounding_size=0.010",
        facecolor="#F8FAFC", edgecolor="#CBD5E1", linewidth=0.85,
        transform=ax.transAxes, zorder=1,
    ))

    ax.text(lcx, 0.844, r"Fused $8 \times 8$ Unitary $U$ ($h = 3$)",
            transform=ax.transAxes, ha="center", va="top",
            fontsize=7.25, fontweight="bold", color=INK, zorder=4)

    # Valid 8x8 matrix with exact 1:1 physical square cells:
    # Block C1 = {0,1,2,3} (4x4, k=4), C2 = {4,5} (2x2), C3 = {6,7} (2x2)
    # Show distinct shades for +/-1 (darker) vs general complex entries (medium) to illustrate scalar categories!
    cx = 0.0126
    cy = cx * (ax_w_in / ax_h_in)
    ox = lcx - 4.0 * cx
    oy = 0.515

    for r in range(8):
        for c in range(8):
            if r < 4 and c < 4:
                # 4x4 block with realistic sparse/general pattern (e.g. diagonal +/-1 + off-diag general)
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

    # Mini color key under 8x8 matrix (clean 2-line wrap inside left panel!)
    ax.text(lcx, 0.498, "Nonzero pattern & categories\n(0, ±1, general)",
            transform=ax.transAxes, ha="center", va="top",
            fontsize=5.6, color=MUTED, linespacing=1.22, zorder=4)

    # Small downward arrow from 8x8 matrix to explicit 8-vertex Support Graph G_U
    _arrow(ax, lcx, 0.440, lcx, 0.395, color=NAVY, lw=1.2)

    # Draw explicit 8-vertex Support Graph G_U: 4-clique (C1) + 2-edge (C2) + 2-edge (C3)
    ax.text(lcx, 0.390, r"Support Graph $G_U$ (8 basis states)",
            transform=ax.transAxes, ha="center", va="top",
            fontsize=6.55, fontweight="bold", color=NAVY, zorder=4)

    # Coordinates for C1 (square of 4), C2 (vertical pair), C3 (vertical pair)
    g_y_top, g_y_bot = 0.305, 0.215
    c1_pts = [(lcx - 0.072, g_y_top), (lcx - 0.028, g_y_top), (lcx - 0.028, g_y_bot), (lcx - 0.072, g_y_bot)]
    c2_pts = [(lcx + 0.024, g_y_top), (lcx + 0.024, g_y_bot)]
    c3_pts = [(lcx + 0.072, g_y_top), (lcx + 0.072, g_y_bot)]

    # Draw edges
    for i in range(4):
        for j in range(i + 1, 4):
            ax.plot([c1_pts[i][0], c1_pts[j][0]], [c1_pts[i][1], c1_pts[j][1]],
                    color="#93C5FD", lw=1.0, transform=ax.transAxes, zorder=3)
    ax.plot([c2_pts[0][0], c2_pts[1][0]], [c2_pts[0][1], c2_pts[1][1]], color=TEAL, lw=1.4, transform=ax.transAxes, zorder=3)
    ax.plot([c3_pts[0][0], c3_pts[1][0]], [c3_pts[0][1], c3_pts[1][1]], color=AMBER, lw=1.4, transform=ax.transAxes, zorder=3)

    # Draw vertex circles
    rad_x = 0.0082
    rad_y = rad_x * (ax_w_in / ax_h_in)
    for pts, col in [(c1_pts, NAVY), (c2_pts, TEAL), (c3_pts, AMBER)]:
        for (vx, vy) in pts:
            ax.add_patch(mpatches.Ellipse(
                (vx, vy), width=2 * rad_x, height=2 * rad_y,
                facecolor=col, edgecolor="white", linewidth=0.7, transform=ax.transAxes, zorder=5,
            ))

    # Clean structural descriptors derived from U and G_U
    ax.plot([lx + 0.012, lx + lw - 0.012], [0.168, 0.168], color="#CBD5E1", lw=0.7, transform=ax.transAxes, zorder=2)
    ax.text(
        lcx, 0.150,
        r"Max component: $k = 4$" + "\n"
        r"Partition shape: $[4, 2, 2]$" + "\n"
        "Exact scalar categories",
        transform=ax.transAxes, ha="center", va="top",
        fontsize=6.25, fontweight="bold", color=INK, linespacing=1.42, zorder=4,
    )

    # =========================================================================
    # MIDDLE REGION: 4 Calm, Minimalist Horizontal Stages (No Heavy PPT Boxes!)
    # =========================================================================
    px = 0.282
    pw = 0.542
    ys = [0.690, 0.478, 0.266, 0.054]
    sh = 0.170

    # Clean vertical branching spine from left panel to all 4 stages
    bus_x = 0.260
    ax.plot([lx + lw + 0.004, bus_x], [0.240, 0.240], color=SLATE, lw=1.25, transform=ax.transAxes, zorder=4)
    ax.plot([bus_x, bus_x], [ys[-1] + sh / 2, ys[0] + sh / 2], color=SLATE, lw=1.25, transform=ax.transAxes, zorder=4)

    stages = [
        (
            NAVY,
            "1. Register Feasibility  (§3.2, Props. 1–2)",
            r"Uses $k$: component-local writeback bounds live inputs; shared FP32/FP64 $m^*(k)$",
        ),
        (
            BLUE,
            "2. Canonical Kernel Selection & Sweeps  (§3.4–3.5)",
            r"Uses partition shape & categories: $P^\top U P$ (137 exact / 21p / 64p) + 32B guard",
        ),
        (
            TEAL,
            "3. Structure-Gated Four-Qubit Fusion  (§3.4)",
            r"Uses $k \leq 4$ gate + full-support commutation: 4Q fusion with 0 dense fallbacks",
        ),
        (
            AMBER,
            "4. Span-Safe VLA Dispatch & Concurrency  (§3.3, §5.5)",
            r"Uses $m^*$, span $S$, VLEN/SEW, $|\psi|_{\mathrm{bytes}}$, & tiers: vlseg2/gather & partitioning",
        ),
    ]

    for idx, (y_row, (acc, title, desc)) in enumerate(zip(ys, stages)):
        _arrow(ax, bus_x, y_row + sh / 2, px - 0.005, y_row + sh / 2, color=acc, lw=1.25)
        ax.add_patch(mpatches.Rectangle(
            (px, y_row + 0.012), 0.007, sh - 0.024,
            facecolor=acc, edgecolor="none", transform=ax.transAxes, zorder=4,
        ))
        ax.text(
            px + 0.016, y_row + sh - 0.022, title,
            transform=ax.transAxes, ha="left", va="top",
            fontsize=7.25, fontweight="bold", color=acc, zorder=5,
        )
        ax.text(
            px + 0.016, y_row + 0.030, desc,
            transform=ax.transAxes, ha="left", va="bottom",
            fontsize=6.05, color=SLATE, zorder=5,
        )
        if idx < 3:
            ax.plot([px, px + pw], [y_row - 0.021, y_row - 0.021],
                    color="#E2E8F0", lw=0.75, transform=ax.transAxes, zorder=2)

    # =========================================================================
    # RIGHT COLLECTOR: Clean Minimalist Execution Output (No Duplicate HW Table!)
    # =========================================================================
    rx = 0.866
    rw = 0.122
    col_x = 0.844
    for y_row, (acc, _, _) in zip(ys, stages):
        ax.plot([px + pw + 0.004, col_x], [y_row + sh / 2, y_row + sh / 2],
                color="#94A3B8", lw=1.0, transform=ax.transAxes, zorder=4)
    ax.plot([col_x, col_x], [ys[-1] + sh / 2, ys[0] + sh / 2], color="#94A3B8", lw=1.0, transform=ax.transAxes, zorder=4)
    _arrow(ax, col_x, 0.450, rx - 0.004, 0.450, color=SLATE, lw=1.35)

    ax.add_patch(FancyBboxPatch(
        (rx, 0.215), rw, 0.470,
        boxstyle="round,pad=0.003,rounding_size=0.010",
        facecolor="#F8FAFC", edgecolor=SLATE, linewidth=0.95,
        transform=ax.transAxes, zorder=3,
    ))
    rcx = rx + rw / 2.0
    ax.text(rcx, 0.648, "In-Place\nUpdate", transform=ax.transAxes,
            ha="center", va="top", fontsize=7.6, fontweight="bold", color=INK, linespacing=1.22, zorder=5)
    ax.text(rcx, 0.505, r"$|\psi\rangle \leftarrow U|\psi\rangle$", transform=ax.transAxes,
            ha="center", va="top", fontsize=7.0, fontweight="bold", color=NAVY, zorder=5)
    ax.plot([rx + 0.012, rx + rw - 0.012], [0.430, 0.430], color="#CBD5E1", lw=0.7, transform=ax.transAxes, zorder=4)
    ax.text(rcx, 0.395, "FP32 & FP64\nVLA binary\nNo runtime\ncompilation", transform=ax.transAxes,
            ha="center", va="top", fontsize=6.2, color=SLATE, linespacing=1.42, zorder=5)

    for ext in ("png", "svg"):
        fig.savefig(OUT_V7 / f"Figure1_v7_architecture.{ext}", dpi=350, facecolor="white")
    plt.close(fig)
    print("Saved S107 Figure 1 (valid 8x8 [4,2,2] operator + G_U + calm minimalist lanes)!")


# =============================================================================
# FIGURE 3: Explicit FP32/FP64 Scope + Exact Algorithm 1 Step 3 Span-Safe Guard
# =============================================================================
def _draw_bits(ax, ox, oy, cell_w, cell_h, target_bits, title_txt, target_col):
    ax.text(ox, oy + cell_h + 0.020, title_txt, transform=ax.transAxes,
            fontsize=6.45, fontweight="bold", color=INK, ha="left", va="bottom")
    free_idx = 11 - len(target_bits)
    t_idx = len(target_bits) - 1
    for pos in range(12):
        bit = 11 - pos
        x = ox + pos * cell_w
        is_t = bit in target_bits
        fc = target_col if is_t else "#E2E8F0"
        ec = INK if is_t else "#94A3B8"
        tc = "white" if is_t else SLATE
        ax.add_patch(mpatches.Rectangle(
            (x, oy), cell_w * 0.91, cell_h,
            facecolor=fc, edgecolor=ec, linewidth=0.75, transform=ax.transAxes, zorder=3,
        ))
        lbl = f"q{t_idx}" if is_t else f"f{free_idx}"
        if is_t:
            t_idx -= 1
        else:
            free_idx -= 1
        ax.text(x + cell_w * 0.455, oy + cell_h * 0.64, str(bit),
                transform=ax.transAxes, ha="center", va="center",
                fontsize=6.0, fontweight="bold", color=tc, zorder=4)
        ax.text(x + cell_w * 0.455, oy + cell_h * 0.22, lbl,
                transform=ax.transAxes, ha="center", va="center",
                fontsize=5.3, color=tc, zorder=4)


def _draw_mem(ax, ox, oy, cell_w, cell_h, cells, label_txt):
    ax.text(ox, oy + cell_h + 0.018, label_txt, transform=ax.transAxes,
            fontsize=6.35, fontweight="bold", color=SLATE, ha="left", va="bottom")
    centers = {}
    for idx in range(16):
        x = ox + idx * cell_w
        fc, ec, tc, tag = cells[idx]
        ax.add_patch(mpatches.Rectangle(
            (x, oy), cell_w * 0.91, cell_h,
            facecolor=fc, edgecolor=ec, linewidth=0.75, transform=ax.transAxes, zorder=3,
        ))
        ax.text(x + cell_w * 0.455, oy + cell_h * 0.69, str(idx),
                transform=ax.transAxes, ha="center", va="center",
                fontsize=5.7, fontweight="bold", color=tc, zorder=5)
        ax.text(x + cell_w * 0.455, oy + cell_h * 0.23, tag,
                transform=ax.transAxes, ha="center", va="center",
                fontsize=5.1, color=tc, zorder=5)
        centers[idx] = (x + cell_w * 0.455, oy)
    return centers


def _draw_vreg(ax, ox, oy, lane_w, h, n_lanes, labels, title, fc, ec, tc=INK, fs=5.85, title_fs=5.95):
    ax.text(ox - 0.012, oy + h / 2.0, title, transform=ax.transAxes,
            fontsize=title_fs, fontweight="bold", color=ec, ha="right", va="center", linespacing=1.18)
    tops = []
    for i in range(n_lanes):
        x = ox + i * lane_w
        ax.add_patch(mpatches.Rectangle(
            (x, oy), lane_w * 0.94, h,
            facecolor=fc, edgecolor=ec, linewidth=0.85, transform=ax.transAxes, zorder=4,
        ))
        ax.text(x + lane_w * 0.47, oy + h * 0.50, labels[i],
                transform=ax.transAxes, ha="center", va="center",
                fontsize=fs, fontweight="bold", color=tc, zorder=5)
        tops.append((x + lane_w * 0.47, oy + h))
    return tops


def make_s107_figure3():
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

    # =========================================================================
    # PANEL (a): Short Span Q = {0, 2, 4} -> S = 1 (FP32 Example + FP64 Mapping)
    # =========================================================================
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

    _draw_bits(
        ax_a, ox=0.032, oy=0.752, cell_w=0.078, cell_h=0.098,
        target_bits={0, 2, 4},
        title_txt=r"Address bits $A(j) + T(t)$ ($n = 12$): target $q_0 = 0$ breaks contiguity",
        target_col=AMBER_F,
    )
    ax_a.text(0.032, 0.715,
              r"Non-contiguous $A(j) \in \{0, 2, 8, 10, \ldots\}$  ($t = 1$ at $+1$)",
              transform=ax_a.transAxes, fontsize=6.0, color="#9A3412", ha="left", va="center")

    a_t0 = {0: "j0", 2: "j1", 8: "j2", 10: "j3"}
    a_t1 = {1: "t1", 3: "t1", 9: "t1", 11: "t1"}
    cells_a = {}
    for idx in range(16):
        if idx in a_t0:
            cells_a[idx] = (AMBER_F, "#7C2D12", "white", a_t0[idx])
        elif idx in a_t1:
            cells_a[idx] = ("#FFEDD5", "#EA580C", "#9A3412", a_t1[idx])
        else:
            cells_a[idx] = ("#F1F5F9", "#94A3B8", "#64748B", "·")

    mem_a = _draw_mem(
        ax_a, ox=0.028, oy=0.525, cell_w=0.059, cell_h=0.108,
        cells=cells_a,
        label_txt=r"Interleaved complex state $|\psi\rangle$ ([Re | Im], $2b$ bytes/slot):",
    )

    idx_tops = _draw_vreg(
        ax_a, ox=0.255, oy=0.376, lane_w=0.172, h=0.066, n_lanes=4,
        labels=["0 B (j0)", "16 B (j1)", "64 B (j2)", "80 B (j3)"],
        title="v_idx (32b)\nFP32: EMUL=m*",
        fc="#FEF3C7", ec="#B45309", tc="#78350F", fs=5.85, title_fs=5.55,
    )

    for lane_i, m_idx in enumerate([0, 2, 8, 10]):
        sx, sy = mem_a[m_idx]
        tx, ty = idx_tops[lane_i]
        ax_a.add_patch(FancyArrowPatch(
            (sx, sy - 0.005), (tx, ty + 0.005),
            connectionstyle="arc3,rad=0.06",
            arrowstyle="-|>,head_width=2.2,head_length=3.4",
            color=AMBER_F, linewidth=0.95, transform=ax_a.transAxes, zorder=5,
        ))

    ax_a.text(0.585, 0.312, r"vluxseg2ei32.v  (indexed 2-field gather at $m^*$)",
              transform=ax_a.transAxes, ha="center", va="center",
              fontsize=6.1, fontweight="bold", color="#9A3412",
              bbox=dict(boxstyle="round,pad=0.20", fc="#FFEDD5", ec=AMBER_F, lw=0.85), zorder=6)

    ax_a.add_patch(FancyArrowPatch(
        (0.585, 0.372), (0.585, 0.254),
        arrowstyle="-|>,head_width=2.5,head_length=3.6",
        color="#9A3412", linewidth=1.0, transform=ax_a.transAxes, zorder=4,
    ))

    _draw_vreg(
        ax_a, ox=0.255, oy=0.180, lane_w=0.172, h=0.066, n_lanes=4,
        labels=["Re(ψ[0])", "Re(ψ[2])", "Re(ψ[8])", "Re(ψ[10])"],
        title="v_re (m*)",
        fc="#DBEAFE", ec=BLUE_F, tc=NAVY, fs=5.8,
    )
    _draw_vreg(
        ax_a, ox=0.255, oy=0.102, lane_w=0.172, h=0.066, n_lanes=4,
        labels=["Im(ψ[0])", "Im(ψ[2])", "Im(ψ[8])", "Im(ψ[10])"],
        title="v_im (m*)",
        fc="#EDE9FE", ec=PURPLE_F, tc="#4C1D95", fs=5.8,
    )

    # Clean FP32 vs FP64 scope note tucked neatly below v_im (zero arrow overlap!)
    ax_a.text(0.50, 0.062,
              r"FP32 shown: $8A(j)$, EMUL $= m^*$  |  FP64: $16A(j)$ (0, 32, 128, 160 B), EMUL $= m^*/2$",
              transform=ax_a.transAxes, ha="center", va="center", fontsize=5.35, fontweight="bold", color="#92400E")
    ax_a.text(0.50, 0.032,
              r"Crosses $S = 1$ boundaries to fill legal $m^*(k)$ vector lanes",
              transform=ax_a.transAxes, ha="center", va="center", fontsize=5.65, color=SLATE)

    # =========================================================================
    # PANEL (b): Long Span Q = {3, 4, 6} -> S = 8 (Exact Algorithm 1 Step 3!)
    # =========================================================================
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

    _draw_bits(
        ax_b, ox=0.032, oy=0.752, cell_w=0.078, cell_h=0.098,
        target_bits={3, 4, 6},
        title_txt=r"Address bits $A(j) + T(t)$ ($n = 12$): low free bits $f_0, f_1, f_2$ intact",
        target_col=TEAL_F,
    )
    bx0 = 0.032 + 9 * 0.078
    bx1 = 0.032 + 12 * 0.078 - 0.006
    ax_b.plot([bx0, bx0, bx1, bx1], [0.742, 0.727, 0.727, 0.742], color=TEAL_F, linewidth=1.15, transform=ax_b.transAxes)
    ax_b.text((bx0 + bx1) / 2.0, 0.715, r"$S = 2^3 = 8$",
              transform=ax_b.transAxes, fontsize=5.9, fontweight="bold", color="#065F46", ha="center", va="top")
    ax_b.text(0.032, 0.715,
              r"Groups $j = 0 \ldots 7$ contiguous ($t = 1$ at $+8$)",
              transform=ax_b.transAxes, fontsize=6.0, color="#065F46", ha="left", va="center")

    cells_b = {}
    for idx in range(16):
        if idx < 8:
            cells_b[idx] = (TEAL_F, "#065F46", "white", f"j{idx}")
        else:
            cells_b[idx] = ("#D1FAE5", "#059669", "#065F46", "t1")

    _draw_mem(
        ax_b, ox=0.028, oy=0.525, cell_w=0.059, cell_h=0.108,
        cells=cells_b,
        label_txt=r"Contiguous $S = 8$ amplitude span (zero index-vector loads):",
    )

    m0 = 0.028
    m7 = 0.028 + 8 * 0.059 - 0.005
    ax_b.plot([m0, m0, m7, m7], [0.515, 0.500, 0.500, 0.515], color=TEAL_F, linewidth=1.2, transform=ax_b.transAxes)
    ax_b.text(0.030, 0.474,
              r"FP32: $S = 2L$ (K230, M2) / $1L$ (RV2, M1)  |  FP64: $4L$ / $2L$",
              transform=ax_b.transAxes, ha="left", va="center",
              fontsize=5.65, fontweight="bold", color="#065F46")

    ax_b.text(0.555, 0.408, r"vlseg2e32/64.v  (unit-stride; $m = \min(m^*, S/L)$)",
              transform=ax_b.transAxes, ha="center", va="center",
              fontsize=6.05, fontweight="bold", color="#065F46",
              bbox=dict(boxstyle="round,pad=0.20", fc="#D1FAE5", ec=TEAL_F, lw=0.85), zorder=6)

    ax_b.add_patch(FancyArrowPatch(
        (0.265, 0.456), (0.450, 0.428),
        arrowstyle="-|>,head_width=2.2,head_length=3.4",
        color=TEAL_F, linewidth=1.0, transform=ax_b.transAxes, zorder=4,
    ))
    ax_b.add_patch(FancyArrowPatch(
        (0.555, 0.384), (0.555, 0.354),
        arrowstyle="-|>,head_width=2.4,head_length=3.5",
        color=TEAL_F, linewidth=1.0, transform=ax_b.transAxes, zorder=4,
    ))

    _draw_vreg(
        ax_b, ox=0.195, oy=0.288, lane_w=0.097, h=0.060, n_lanes=8,
        labels=[f"R{i}" for i in range(8)],
        title="v_re\n(unit)",
        fc="#DBEAFE", ec=BLUE_F, tc=NAVY, fs=5.95, title_fs=5.9,
    )
    _draw_vreg(
        ax_b, ox=0.195, oy=0.220, lane_w=0.097, h=0.060, n_lanes=8,
        labels=[f"I{i}" for i in range(8)],
        title="v_im\n(unit)",
        fc="#EDE9FE", ec=PURPLE_F, tc="#4C1D95", fs=5.95, title_fs=5.9,
    )

    # Exact Algorithm 1 Step 3 Span-Safe Guard (zero M4 overstatement!)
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
    print("Saved S107 Figure 3 (explicit FP32/FP64 scope + exact Algorithm 1 m* guard)!")


def main():
    make_s107_figure1()
    make_s107_figure3()


if __name__ == "__main__":
    main()
