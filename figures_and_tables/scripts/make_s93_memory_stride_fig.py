"""Generate publication-grade flat-vector Figure 2 for Elsevier FGCS (Campaign S93).

Pirova Figs. 3-4 + Vallero Fig. 3 style pedagogical memory-layout & RVV 1.0 vector-access schematic:
  (a) Short contiguous span Q = {0, 2, 4} (min Q = 0 -> S = 1 < L):
      Bit-insertion A(j) + T(t) scatters consecutive amplitude groups across interleaved memory,
      requiring 32-bit byte-offset index vector v_idx and indexed segment gather vluxseg2ei32.v.
  (b) Long contiguous span Q = {3, 4, 6} (min Q = 3 -> S = 8 >= L):
      Low free bits f_0, f_1, f_2 keep 8 consecutive groups contiguous in memory, enabling
      index-free unit-stride de-interleaving via vlseg2e32.v (with explicit 512 KiB DRAM M2-cap guard).
"""
import pathlib
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

ROOT = pathlib.Path(r"e:\PT-RVV\RVV\pathtune-rvv\segq\qsim\submission\20261119-s80-advisor-revision")
FIG_DIR = ROOT / "figures"
FIG_DIR.mkdir(parents=True, exist_ok=True)


def draw_bit_strip(ax, ox, oy, cell_w, cell_h, target_bits, title_txt, target_col, free_col="#E2E8F0"):
    """Draw a 12-bit address strip (bits 11 down to 0) showing target bits Q vs. free bits f."""
    ax.text(ox, oy + cell_h + 0.025, title_txt, transform=ax.transAxes,
            fontsize=5.8, fontweight="bold", color="#0F172A", ha="left", va="bottom")
    free_idx = 11 - len(target_bits)
    t_idx = len(target_bits) - 1
    for pos in range(12):
        bit = 11 - pos
        x = ox + pos * cell_w
        is_t = bit in target_bits
        fc = target_col if is_t else free_col
        ec = "#0F172A" if is_t else "#94A3B8"
        tc = "white" if is_t else "#334155"
        rect = mpatches.Rectangle((x, oy), cell_w * 0.92, cell_h,
                                  facecolor=fc, edgecolor=ec, linewidth=0.75,
                                  transform=ax.transAxes, zorder=3)
        ax.add_patch(rect)
        # Bit number above/inside
        lbl = f"q{t_idx}" if is_t else f"f{free_idx}"
        if is_t:
            t_idx -= 1
        else:
            free_idx -= 1
        ax.text(x + cell_w * 0.46, oy + cell_h * 0.62, str(bit),
                transform=ax.transAxes, ha="center", va="center",
                fontsize=5.4, fontweight="bold", color=tc, zorder=4)
        ax.text(x + cell_w * 0.46, oy + cell_h * 0.22, lbl,
                transform=ax.transAxes, ha="center", va="center",
                fontsize=4.6, color=tc, zorder=4)


def draw_mem_strip(ax, ox, oy, cell_w, cell_h, cells, label_txt):
    """Draw 16 interleaved complex [Re|Im] state amplitudes ψ[0..15]."""
    ax.text(ox, oy + cell_h + 0.022, label_txt, transform=ax.transAxes,
            fontsize=5.7, fontweight="bold", color="#334155", ha="left", va="bottom")
    centers = {}
    for idx in range(16):
        x = ox + idx * cell_w
        fc, ec, tc, tag = cells[idx]
        # Draw split Re / Im sub-cell hint
        rect = mpatches.Rectangle((x, oy), cell_w * 0.92, cell_h,
                                  facecolor=fc, edgecolor=ec, linewidth=0.75,
                                  transform=ax.transAxes, zorder=3)
        ax.add_patch(rect)
        # Subtle vertical dashed divider inside each complex slot for Re|Im
        ax.plot([x + cell_w * 0.46, x + cell_w * 0.46], [oy + 0.004, oy + cell_h * 0.44],
                color=ec, linestyle=":", linewidth=0.45, alpha=0.65, transform=ax.transAxes, zorder=4)
        ax.text(x + cell_w * 0.46, oy + cell_h * 0.69, str(idx),
                transform=ax.transAxes, ha="center", va="center",
                fontsize=5.0, fontweight="bold", color=tc, zorder=5)
        ax.text(x + cell_w * 0.46, oy + cell_h * 0.23, tag,
                transform=ax.transAxes, ha="center", va="center",
                fontsize=4.3, color=tc, zorder=5)
        centers[idx] = (x + cell_w * 0.46, oy)
    return centers


def draw_vec_reg(ax, ox, oy, lane_w, h, n_lanes, labels, title, fc, ec, tc="#0F172A"):
    """Draw a vector register with n_lanes elements."""
    ax.text(ox - 0.012, oy + h / 2.0, title, transform=ax.transAxes,
            fontsize=5.6, fontweight="bold", color=ec, ha="right", va="center")
    tops = []
    for i in range(n_lanes):
        x = ox + i * lane_w
        rect = mpatches.Rectangle((x, oy), lane_w * 0.94, h,
                                  facecolor=fc, edgecolor=ec, linewidth=0.8,
                                  transform=ax.transAxes, zorder=4)
        ax.add_patch(rect)
        ax.text(x + lane_w * 0.47, oy + h * 0.50, labels[i],
                transform=ax.transAxes, ha="center", va="center",
                fontsize=5.1, fontweight="bold", color=tc, zorder=5)
        tops.append((x + lane_w * 0.47, oy + h))
    return tops


def make_figure2_memory_stride():
    NAVY = "#1E3A8A"
    BLUE = "#0072B2"
    TEAL = "#009E73"
    AMBER = "#D55E00"
    PURPLE = "#6D28D9"

    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans", "Arial"],
        "font.size": 6.8,
        "mathtext.default": "regular",
        "svg.fonttype": "none",
    })

    FIG_W, FIG_H = 7.45, 3.65
    fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")

    # =========================================================================
    # PANEL (a): Short Span Q = {0, 2, 4} -> S = 1 (Indexed Gather vluxseg2ei32.v)
    # =========================================================================
    ax_a = fig.add_axes([0.012, 0.025, 0.478, 0.945])
    ax_a.set_xlim(0, 1)
    ax_a.set_ylim(0, 1)
    ax_a.axis("off")

    ax_a.text(0.008, 0.992, "a", transform=ax_a.transAxes, fontsize=10.2, fontweight="bold", color="#0F172A", va="top")
    ax_a.text(0.056, 0.985, "Short span: $Q = \\{0, 2, 4\\}$, $\\min Q = 0 \\Rightarrow S = 1 < L$",
              transform=ax_a.transAxes, fontsize=7.5, fontweight="bold", color="#0F172A", va="top")

    frame_a = FancyBboxPatch((0.008, 0.015), 0.984, 0.905,
                             boxstyle="round,pad=0.004,rounding_size=0.016",
                             facecolor="#FFFBF5", edgecolor="#FDBA74", linewidth=0.85,
                             transform=ax_a.transAxes, zorder=1)
    ax_a.add_patch(frame_a)

    # 12-bit address layout
    draw_bit_strip(
        ax_a, ox=0.035, oy=0.745, cell_w=0.0775, cell_h=0.102,
        target_bits={0, 2, 4},
        title_txt="Bit-insertion index $A(j) + T(t)$ ($n = 12$): target bit $q_0 = 0$ breaks contiguity",
        target_col=AMBER,
    )
    ax_a.text(0.035, 0.708,
              "Free bits $f$: non-contiguous offsets $A(j) \\in \\{0, 2, 8, 10, \\ldots\\}$  ($t=0$ active; $t=1$ at $+T(1)=+1$)",
              transform=ax_a.transAxes, fontsize=5.15, color="#9A3412", ha="left", va="center")

    # Interleaved memory strip ψ[0..15]
    # For Q = {0, 2, 4}, A(0)=0, A(1)=2, A(2)=8, A(3)=10 (t=0); T(1)=1 -> 1, 3, 9, 11
    a_t0 = {0: "j0", 2: "j1", 8: "j2", 10: "j3"}
    a_t1 = {1: "t1", 3: "t1", 9: "t1", 11: "t1"}
    cells_a = {}
    for idx in range(16):
        if idx in a_t0:
            cells_a[idx] = (AMBER, "#7C2D12", "white", a_t0[idx])
        elif idx in a_t1:
            cells_a[idx] = ("#FFEDD5", "#EA580C", "#9A3412", a_t1[idx])
        else:
            cells_a[idx] = ("#F1F5F9", "#94A3B8", "#64748B", "·")

    mem_a = draw_mem_strip(
        ax_a, ox=0.030, oy=0.515, cell_w=0.0588, cell_h=0.112,
        cells=cells_a,
        label_txt="Interleaved complex state $|\\psi\\rangle$ in memory (each slot = [Re | Im], $2b$ bytes):",
    )

    # Index vector v_idx (32-bit byte offsets 8*A(j) for FP32)
    idx_tops = draw_vec_reg(
        ax_a, ox=0.220, oy=0.345, lane_w=0.165, h=0.072, n_lanes=4,
        labels=["0 B (j0)", "16 B (j1)", "64 B (j2)", "80 B (j3)"],
        title="v_idx (32b)\nEMUL = m",
        fc="#FEF3C7", ec="#B45309", tc="#78350F",
    )

    # Draw scattered gather arrows from memory indices 0, 2, 8, 10 to v_idx lanes
    scatter_src = [0, 2, 8, 10]
    for lane_i, m_idx in enumerate(scatter_src):
        sx, sy = mem_a[m_idx]
        tx, ty = idx_tops[lane_i]
        arr = FancyArrowPatch((sx, sy - 0.004), (tx, ty + 0.005),
                              connectionstyle="arc3,rad=0.06",
                              arrowstyle="-|>,head_width=2.2,head_length=3.4",
                              color=AMBER, linewidth=0.95, transform=ax_a.transAxes, zorder=5)
        ax_a.add_patch(arr)

    # Instruction badge between v_idx and de-interleaved v_re / v_im
    ax_a.text(0.550, 0.295, "vluxseg2ei32.v  (indexed 2-field segment gather across non-unit strides)",
              transform=ax_a.transAxes, ha="center", va="center",
              fontsize=5.4, fontweight="bold", color="#9A3412",
              bbox=dict(boxstyle="round,pad=0.22", fc="#FFEDD5", ec=AMBER, lw=0.8), zorder=6)

    # Downward arrow from v_idx to output regs
    arr_g = FancyArrowPatch((0.550, 0.340), (0.550, 0.225),
                            arrowstyle="-|>,head_width=2.6,head_length=3.6",
                            color="#9A3412", linewidth=1.05, transform=ax_a.transAxes, zorder=4)
    ax_a.add_patch(arr_g)

    # De-interleaved RVV registers v_re & v_im (showing L=4 K230 M1 lanes; scales to M4 = 16 lanes)
    draw_vec_reg(
        ax_a, ox=0.220, oy=0.140, lane_w=0.165, h=0.068, n_lanes=4,
        labels=["Re(ψ[0])", "Re(ψ[2])", "Re(ψ[8])", "Re(ψ[10])"],
        title="v_re (M1..M4)",
        fc="#DBEAFE", ec=BLUE, tc=NAVY,
    )
    draw_vec_reg(
        ax_a, ox=0.220, oy=0.062, lane_w=0.165, h=0.068, n_lanes=4,
        labels=["Im(ψ[0])", "Im(ψ[2])", "Im(ψ[8])", "Im(ψ[10])"],
        title="v_im (M1..M4)",
        fc="#EDE9FE", ec=PURPLE, tc="#4C1D95",
    )

    # Bottom caption strip in Panel (a)
    ax_a.text(0.50, 0.034,
              "FP32: $L=4$ (K230) / $L=8$ (RV2) per M1; component reuse frees regs for M2/M4 gather ($-74\\%$ insts)",
              transform=ax_a.transAxes, ha="center", va="center", fontsize=4.65, color="#475569")

    # =========================================================================
    # PANEL (b): Long Span Q = {3, 4, 6} -> S = 8 (Unit-Stride vlseg2e32.v + DRAM Guard)
    # =========================================================================
    ax_b = fig.add_axes([0.506, 0.025, 0.482, 0.945])
    ax_b.set_xlim(0, 1)
    ax_b.set_ylim(0, 1)
    ax_b.axis("off")

    ax_b.text(0.008, 0.992, "b", transform=ax_b.transAxes, fontsize=10.2, fontweight="bold", color="#0F172A", va="top")
    ax_b.text(0.056, 0.985, "Long span: $Q = \\{3, 4, 6\\}$, $\\min Q = 3 \\Rightarrow S = 8 \\geq L$",
              transform=ax_b.transAxes, fontsize=7.5, fontweight="bold", color="#0F172A", va="top")

    frame_b = FancyBboxPatch((0.008, 0.015), 0.984, 0.905,
                             boxstyle="round,pad=0.004,rounding_size=0.016",
                             facecolor="#F4FBF8", edgecolor="#6EE7B7", linewidth=0.85,
                             transform=ax_b.transAxes, zorder=1)
    ax_b.add_patch(frame_b)

    # 12-bit address layout
    draw_bit_strip(
        ax_b, ox=0.035, oy=0.745, cell_w=0.0775, cell_h=0.102,
        target_bits={3, 4, 6},
        title_txt="Bit-insertion index $A(j) + T(t)$ ($n = 12$): untouched low free bits $f_0, f_1, f_2$",
        target_col=TEAL,
    )
    # Highlight bracket over bits 2,1,0
    bx0 = 0.035 + 9 * 0.0775
    bx1 = 0.035 + 12 * 0.0775 - 0.006
    ax_b.plot([bx0, bx0, bx1, bx1], [0.735, 0.720, 0.720, 0.735],
              color=TEAL, linewidth=1.1, transform=ax_b.transAxes)
    ax_b.text((bx0 + bx1) / 2.0, 0.708, "$S = 2^3 = 8$ contiguous",
              transform=ax_b.transAxes, fontsize=4.95, fontweight="bold", color="#065F46", ha="center", va="top")
    ax_b.text(0.035, 0.708,
              "Groups $j = 0 \\ldots 7$ contiguous ($t=1$ at $+T(1)=+8$)",
              transform=ax_b.transAxes, fontsize=5.0, color="#065F46", ha="left", va="center")

    # Interleaved memory strip ψ[0..15]: 0..7 are contiguous t=0 (j0..j7); 8..15 are contiguous t=1
    cells_b = {}
    for idx in range(16):
        if idx < 8:
            cells_b[idx] = (TEAL, "#065F46", "white", f"j{idx}")
        else:
            cells_b[idx] = ("#D1FAE5", "#059669", "#065F46", f"t1")

    mem_b = draw_mem_strip(
        ax_b, ox=0.030, oy=0.515, cell_w=0.0588, cell_h=0.112,
        cells=cells_b,
        label_txt="Contiguous $S = 8$ amplitude span in memory (zero index-vector loads):",
    )

    # Bracket underneath slots 0..7 showing 2xL (K230) / 1xL (RV2)
    m0 = 0.030
    m7 = 0.030 + 8 * 0.0588 - 0.005
    ax_b.plot([m0, m0, m7, m7], [0.506, 0.490, 0.490, 0.506],
              color=TEAL, linewidth=1.15, transform=ax_b.transAxes)
    ax_b.text(0.032, 0.466,
              "8 contiguous pairs = 2×$L$ (K230 128b, M2) = 1×$L$ (RV2 256b, M1)",
              transform=ax_b.transAxes, ha="left", va="center",
              fontsize=4.95, fontweight="bold", color="#065F46")

    # Instruction badge for vlseg2e32.v
    ax_b.text(0.540, 0.398, "vlseg2e32.v / vlseg2e64.v  (unit-stride 2-field de-interleave; no v_idx)",
              transform=ax_b.transAxes, ha="center", va="center",
              fontsize=5.3, fontweight="bold", color="#065F46",
              bbox=dict(boxstyle="round,pad=0.22", fc="#D1FAE5", ec=TEAL, lw=0.8), zorder=6)

    arr_u = FancyArrowPatch((0.265, 0.448), (0.500, 0.418),
                            arrowstyle="-|>,head_width=2.3,head_length=3.4",
                            color=TEAL, linewidth=1.0, transform=ax_b.transAxes, zorder=4)
    ax_b.add_patch(arr_u)
    arr_u2 = FancyArrowPatch((0.540, 0.376), (0.540, 0.338),
                             arrowstyle="-|>,head_width=2.5,head_length=3.5",
                             color=TEAL, linewidth=1.05, transform=ax_b.transAxes, zorder=4)
    ax_b.add_patch(arr_u2)

    # 8-lane de-interleaved vector registers (showing full 8 contiguous elements!)
    draw_vec_reg(
        ax_b, ox=0.185, oy=0.268, lane_w=0.098, h=0.064, n_lanes=8,
        labels=[f"Re[{i}]" for i in range(8)],
        title="v_re\n(unit)",
        fc="#DBEAFE", ec=BLUE, tc=NAVY,
    )
    draw_vec_reg(
        ax_b, ox=0.185, oy=0.196, lane_w=0.098, h=0.064, n_lanes=8,
        labels=[f"Im[{i}]" for i in range(8)],
        title="v_im\n(unit)",
        fc="#EDE9FE", ec=PURPLE, tc="#4C1D95",
    )

    # Bottom Span-Safe DRAM Guard comparison box (high editorial value!)
    g_box = FancyBboxPatch((0.030, 0.034), 0.940, 0.136,
                           boxstyle="round,pad=0.005,rounding_size=0.012",
                           facecolor="#FFFFFF", edgecolor="#0F766E", linewidth=0.85,
                           transform=ax_b.transAxes, zorder=3)
    ax_b.add_patch(g_box)
    ax_b.text(0.044, 0.145, "Platform-Calibrated Span-Safe Guard (K230 L2; Section 3.3):",
              transform=ax_b.transAxes, fontsize=5.35, fontweight="bold", color="#0F766E", va="center", zorder=4)
    ax_b.text(0.044, 0.078,
              "• L2-resident ($|\\psi| < 512$ KiB) or $S \\geq 4L$: unit-stride vlseg2 ($+63\\%$ on $n=12$, $-57\\%$ insts).\n"
              "• DRAM ($|\\psi| \\geq 512$ KiB) & $S = 2L$: keep M4 gather over M2 cap ($+23$–$27\\%$; recalibrate on larger L2).",
              transform=ax_b.transAxes, fontsize=4.60, color="#1E293B", va="center", linespacing=1.36, zorder=4)

    png_path = FIG_DIR / "Figure2_memory_stride.png"
    svg_path = FIG_DIR / "Figure2_memory_stride.svg"
    fig.savefig(png_path, dpi=350, facecolor="white")
    fig.savefig(svg_path, facecolor="white")
    plt.close(fig)
    print(f"Saved flat-vector Figure 2: {png_path} ({png_path.stat().st_size:,} B), {svg_path} ({svg_path.stat().st_size:,} B)")
    return png_path.read_bytes()


if __name__ == "__main__":
    make_figure2_memory_stride()
