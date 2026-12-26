"""Draw the simulator, register allocation, and memory layout."""
import pathlib
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import corvq_minimal_style as ms


def _thin_arrow(ax, x0, y0, x1, y1, color=ms.MUTED, lw=0.95, ls="-", rad=0.0, hw=2.0, hl=3.3, zorder=5):
    ax.add_patch(FancyArrowPatch(
        (x0, y0), (x1, y1),
        arrowstyle=f"-|>,head_width={hw},head_length={hl}",
        linestyle=ls, color=color, linewidth=lw,
        connectionstyle=f"arc3,rad={rad}",
        transform=ax.transAxes, zorder=zorder,
    ))


# Figure 1 — Simulator architecture
def make_figure1():
    with plt.rc_context(ms.RC_MINIMAL):
        FIG_W, FIG_H = 7.45, 3.05
        fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")
        ax = fig.add_axes([0.008, 0.014, 0.984, 0.972])
        ax.set_xlim(0, 1)
        ax.set_ylim(0, 1)
        ax.axis("off")

        aspect = (0.984 * FIG_W) / (0.972 * FIG_H)

        lx, lw = 0.008, 0.228
        lcx = lx + lw / 2.0

        ax.add_patch(FancyBboxPatch(
            (lx, 0.032), lw, 0.936,
            boxstyle="round,pad=0.0,rounding_size=0.012",
            facecolor=ms.SURFACE, edgecolor=ms.RULE, linewidth=0.75,
            transform=ax.transAxes, zorder=1,
        ))

        ax.text(lcx, 0.936, r"$U = \mathrm{diag}(H \otimes H, H, H)$ (h = 3)",
                transform=ax.transAxes, ha="center", va="top",
                fontsize=6.75, fontweight="bold", color=ms.INK_DARK, zorder=4)

        # The blocks of diag(H ⊗ H, H, H) have sizes 4, 2, and 2.
        cx = 0.0134
        cy = cx * aspect
        ox = lcx - 4.0 * cx
        oy = 0.592

        h2 = [[1, 1], [1, -1]]
        h4 = [[h2[r // 2][c // 2] * h2[r % 2][c % 2] for c in range(4)] for r in range(4)]

        for r in range(8):
            for c in range(8):
                if r < 4 and c < 4:
                    fc = ms.BLUE if h4[r][c] > 0 else "#9CC0DF"
                elif 4 <= r < 6 and 4 <= c < 6:
                    fc = ms.TEAL if h2[r - 4][c - 4] > 0 else "#98D1CA"
                elif 6 <= r < 8 and 6 <= c < 8:
                    fc = ms.CORAL if h2[r - 6][c - 6] > 0 else "#F0B4A6"
                else:
                    fc = "#EAEFF5"
                ax.add_patch(mpatches.Rectangle(
                    (ox + c * cx, oy + (7 - r) * cy), cx * 0.85, cy * 0.85,
                    facecolor=fc, edgecolor="none", transform=ax.transAxes, zorder=3,
                ))

        # Subtle micro key (0, +c, -c)
        leg_y = 0.556
        sw = 0.0082
        sh = sw * aspect
        for sx, col, lbl in [
            (lx + 0.026, "#EAEFF5", "0"),
            (lx + 0.080, ms.BLUE, "+c"),
            (lx + 0.140, "#9CC0DF", "−c"),
        ]:
            ax.add_patch(mpatches.Rectangle(
                (sx, leg_y - sh * 0.5), sw, sh,
                facecolor=col, edgecolor=ms.RULE if col == "#EAEFF5" else "none",
                lw=0.45, transform=ax.transAxes, zorder=4,
            ))
            ax.text(sx + sw + 0.005, leg_y, lbl, transform=ax.transAxes,
                    ha="left", va="center", fontsize=5.6, color=ms.MUTED, zorder=4)

        _thin_arrow(ax, lcx, 0.520, lcx, 0.464, color=ms.MUTED, lw=1.0, hw=2.0, hl=3.2)

        ax.text(lcx, 0.452, r"Support Graph $G_U$ (8 states)",
                transform=ax.transAxes, ha="center", va="top",
                fontsize=6.65, fontweight="bold", color=ms.BLUE_DK, zorder=4)

        gy_t, gy_b = 0.354, 0.244
        c1_pts = [(lcx - 0.072, gy_t), (lcx - 0.028, gy_t), (lcx - 0.028, gy_b), (lcx - 0.072, gy_b)]
        c2_pts = [(lcx + 0.022, gy_t), (lcx + 0.022, gy_b)]
        c3_pts = [(lcx + 0.070, gy_t), (lcx + 0.070, gy_b)]

        for i in range(4):
            for j in range(i + 1, 4):
                ax.plot([c1_pts[i][0], c1_pts[j][0]], [c1_pts[i][1], c1_pts[j][1]],
                        color="#B8CCE0", lw=1.0, transform=ax.transAxes, zorder=3)
        ax.plot([c2_pts[0][0], c2_pts[1][0]], [c2_pts[0][1], c2_pts[1][1]], color=ms.TEAL_MD, lw=1.5, transform=ax.transAxes, zorder=3)
        ax.plot([c3_pts[0][0], c3_pts[1][0]], [c3_pts[0][1], c3_pts[1][1]], color=ms.CORAL_MD, lw=1.5, transform=ax.transAxes, zorder=3)

        rx_n = 0.0080
        ry_n = rx_n * aspect
        for pts, col in [(c1_pts, ms.BLUE), (c2_pts, ms.TEAL), (c3_pts, ms.CORAL)]:
            for vx, vy in pts:
                ax.add_patch(mpatches.Ellipse(
                    (vx, vy), width=2 * rx_n, height=2 * ry_n,
                    facecolor=col, edgecolor="white", linewidth=0.9,
                    transform=ax.transAxes, zorder=5,
                ))

        ax.plot([lx + 0.016, lx + lw - 0.016], [0.188, 0.188], color=ms.RULE, lw=0.65, transform=ax.transAxes, zorder=2)
        ax.text(lcx, 0.162, "Max component: k = 4", transform=ax.transAxes,
                ha="center", va="top", fontsize=6.35, fontweight="bold", color=ms.INK, zorder=4)
        ax.text(lcx, 0.112, "Partition shape: [4, 2, 2]", transform=ax.transAxes,
                ha="center", va="top", fontsize=6.15, color=ms.SLATE, zorder=4)
        ax.text(lcx, 0.064, "Exact scalar categories", transform=ax.transAxes,
                ha="center", va="top", fontsize=6.0, color=ms.MUTED, zorder=4)

        px, pw = 0.284, 0.530
        ax.text(px + 0.004, 0.968, "Four Coordinated Design Decisions",
                transform=ax.transAxes, ha="left", va="top",
                fontsize=8.1, fontweight="bold", color=ms.INK_DARK, zorder=4)
        ax.text(px + pw, 0.964, "Structure- & hardware-guided",
                transform=ax.transAxes, ha="right", va="top",
                fontsize=6.15, style="italic", color=ms.MUTED, zorder=4)
        ax.plot([px, px + pw], [0.902, 0.902], color=ms.RULE, lw=0.75, transform=ax.transAxes, zorder=2)

        row_h = 0.184
        row_gap = 0.032
        ys = [0.032 + i * (row_h + row_gap) for i in range(3, -1, -1)]
        y_mids = [y + row_h / 2.0 for y in ys]

        decisions = [
            (
                ms.BLUE, ms.BLUE_LT,
                "Register Feasibility", "§3.2, Props. 1–2",
                "k bounds live inputs; shared FP32/FP64 indexed m*(k)",
                "M4 / M2 budget",
            ),
            (
                ms.TEAL, ms.TEAL_LT,
                "Gated Four-Qubit Fusion", "§3.4",
                "k ≤ 4 library gate + full-support commutation",
                "k ≤ 4 gate",
            ),
            (
                ms.SKY_DK, ms.BLUE_LT,
                "Canonical Routing & Sweeps", "§3.4–3.5",
                "Partition shape & categories route PᵀUP + 32B guard",
                "137 · 21p · 64p",
            ),
            (
                ms.CORAL, ms.CORAL_LT,
                "Span-Safe & Tier Execution", "§3.3, §5.5",
                r"m*, span S, VLEN/SEW, $|\psi|_{\mathrm{bytes}}$, cache guard",
                "vlseg2 / gather",
            ),
        ]

        ms.draw_ortho_branch(
            ax,
            x_start=lx + lw + 0.002, y_start=0.310,
            x_bus=0.256, y_targets=y_mids, x_end=px - 0.005,
            aspect=aspect,
            trunk_color="#8A9BB0",
            branch_colors=["#8A9BB0"] * 4,
            lw=1.05, r=0.009, arrow=True,
        )

        rx, rw = 0.864, 0.128
        ms.draw_ortho_merge(
            ax,
            x_start=px + pw + 0.006, y_sources=y_mids,
            x_bus=0.838, y_end=0.460, x_end=rx - 0.005,
            aspect=aspect, color="#8A9BB0", lw=1.05, r=0.009,
        )

        for idx, (y_row, (acc, tint, ttl, sec, desc, tag)) in enumerate(zip(ys, decisions)):
            ax.add_patch(FancyBboxPatch(
                (px, y_row + 0.022), 0.0055, row_h - 0.044,
                boxstyle="round,pad=0.0,rounding_size=0.002",
                facecolor=acc, edgecolor="none", transform=ax.transAxes, zorder=4,
            ))

            ax.text(px + 0.018, y_row + row_h - 0.022, ttl,
                    transform=ax.transAxes, ha="left", va="top",
                    fontsize=7.3, fontweight="bold", color=ms.INK_DARK, zorder=5)
            ax.text(px + 0.365, y_row + row_h - 0.026, sec,
                    transform=ax.transAxes, ha="right", va="top",
                    fontsize=5.8, color=ms.MUTED, zorder=5)
            ax.text(px + 0.018, y_row + 0.026, desc,
                    transform=ax.transAxes, ha="left", va="bottom",
                    fontsize=6.05, color=ms.SLATE, zorder=5)

            tx0, tw = px + 0.382, 0.146
            ax.add_patch(FancyBboxPatch(
                (tx0, y_row + 0.044), tw, row_h - 0.088,
                boxstyle="round,pad=0.0,rounding_size=0.008",
                facecolor=tint, edgecolor="none", transform=ax.transAxes, zorder=3,
            ))
            is_code = (idx == 3)
            ax.text(tx0 + tw / 2.0, y_row + row_h / 2.0, tag,
                    transform=ax.transAxes, ha="center", va="center",
                    fontsize=5.85 if is_code else 6.0, fontweight="bold",
                    fontfamily="Consolas" if is_code else "Segoe UI",
                    color=acc, zorder=5)

            if idx < 3:
                ax.plot([px + 0.016, px + pw], [y_row - row_gap / 2.0, y_row - row_gap / 2.0],
                        color=ms.GRID, lw=0.7, transform=ax.transAxes, zorder=2)

        ry, rh = 0.165, 0.590
        rcx = rx + rw / 2.0
        ax.add_patch(FancyBboxPatch(
            (rx, ry), rw, rh,
            boxstyle="round,pad=0.0,rounding_size=0.014",
            facecolor=ms.BLUE_LT, edgecolor=ms.BLUE_MD, linewidth=0.9,
            transform=ax.transAxes, zorder=3,
        ))
        ax.text(rcx, ry + rh - 0.055, "In-Place\nUpdate", transform=ax.transAxes,
                ha="center", va="top", fontsize=7.5, fontweight="bold", color=ms.BLUE_DK,
                linespacing=1.20, zorder=5)
        ax.text(rcx, ry + 0.345, r"$|\psi\rangle \leftarrow U|\psi\rangle$", transform=ax.transAxes,
                ha="center", va="center", fontsize=7.6, fontweight="bold", color=ms.INK_DARK, zorder=5)
        ax.plot([rx + 0.016, rx + rw - 0.016], [ry + 0.275, ry + 0.275],
                color=ms.BLUE_MD, lw=0.65, alpha=0.7, transform=ax.transAxes, zorder=4)
        ax.text(rcx, ry + 0.145, "FP32 & FP64\nSingle VLA\n0 ms JIT", transform=ax.transAxes,
                ha="center", va="center", fontsize=6.15, color=ms.SLATE, linespacing=1.55, zorder=5)

        ms.save_dual(fig, "Figure1_architecture")
        print("Saved Figure 1")


# Figure 2 — Component writeback and register allocation
def make_figure2():
    with plt.rc_context(ms.RC_MINIMAL):
        fig = plt.figure(figsize=(7.40, 4.35), facecolor="white")

        ax_a = fig.add_axes([0.044, 0.550, 0.272, 0.375])
        ax_a.set_xlim(-0.4, 9.25)
        ax_a.set_ylim(8.6, -1.25)
        ax_a.set_aspect("equal")
        ax_a.set_axis_off()
        ms.add_panel_label(ax_a, "a", x=-0.14, y=1.08)
        ax_a.text(4.0, -0.82, "8 × 8 fused U (d = 8, k = 2)",
                  ha="center", va="center", fontsize=7.8, fontweight="bold", color=ms.INK_DARK)

        blk_cols = [ms.BLUE, ms.TEAL, ms.SKY, "#59A9A0"]
        for r in range(8):
            for c in range(8):
                comp_id = r // 2
                in_blk = (c // 2 == comp_id)
                fc = blk_cols[comp_id] if in_blk else "#F2F5F8"
                al = (0.94 if comp_id == 0 else 0.72) if in_blk else 1.0
                ax_a.add_patch(FancyBboxPatch(
                    (c + 0.06, r + 0.06), 0.88, 0.88,
                    boxstyle="round,pad=0.0,rounding_size=0.10",
                    facecolor=fc, edgecolor="white", linewidth=0.65, alpha=al,
                ))
        ax_a.add_patch(FancyBboxPatch(
            (-0.08, -0.08), 2.16, 2.16,
            boxstyle="round,pad=0.0,rounding_size=0.14",
            facecolor="none", edgecolor=ms.BLUE_DK, linewidth=1.1,
        ))
        for bi, sub in enumerate(("C₁", "C₂", "C₃", "C₄")):
            ax_a.text(8.36, bi * 2 + 1.00, sub, ha="left", va="center",
                      fontsize=6.6, fontweight="bold", color=blk_cols[bi])
        ax_a.text(4.0, 8.44, r"4 independent 2 × 2 components ($k = 2 \ll d = 8$)",
                  ha="center", va="top", fontsize=6.25, color=ms.SLATE)

        # Panel b: Writeback order
        ax_b = fig.add_axes([0.360, 0.550, 0.616, 0.375])
        ax_b.set_xlim(0, 10.0)
        ax_b.set_ylim(0, 4.45)
        ax_b.set_axis_off()
        ms.add_panel_label(ax_b, "b", x=-0.04, y=1.07)
        ax_b.text(5.0, 4.20, "In-place writeback lifecycle: complete C₁ before reusing registers for C₂–C₄",
                  ha="center", va="center", fontsize=7.8, fontweight="bold", color=ms.INK_DARK)

        ax_b.add_patch(FancyBboxPatch(
            (0.45, 2.95), 6.10, 0.62, boxstyle="round,pad=0.0,rounding_size=0.12",
            facecolor=ms.BLUE_LT, edgecolor=ms.BLUE_MD, lw=0.8, zorder=3,
        ))
        ax_b.text(3.50, 3.26, "RVV input regs hold old (x₀, x₁) ONLY during C₁",
                  ha="center", va="center", fontsize=6.75, fontweight="bold", color=ms.BLUE_DK, zorder=4)

        ax_b.add_patch(FancyBboxPatch(
            (7.15, 2.95), 2.55, 0.62, boxstyle="round,pad=0.0,rounding_size=0.12",
            facecolor=ms.TEAL_LT, edgecolor=ms.TEAL_MD, lw=0.8, zorder=3,
        ))
        ax_b.text(8.42, 3.26, "Same regs recycled\nfor C₂–C₄",
                  ha="center", va="center", fontsize=6.2, color=ms.TEAL_DK, linespacing=1.18, zorder=4)
        ax_b.annotate("", xy=(7.10, 3.26), xytext=(6.60, 3.26),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.20,head_length=0.32", lw=1.1, color=ms.TEAL))

        stages = [
            (0.55, "1. Load C₁ inputs", ms.BLUE_LT, ms.BLUE_LT, ms.BLUE_MD, ms.BLUE_MD, "x₀", "x₁", ms.BLUE_DK, ms.BLUE_DK),
            (3.75, "2. Store y₀ (x₁ live)", ms.CORAL_LT, ms.BLUE_LT, ms.CORAL_MD, ms.BLUE_MD, "y₀", "x₁", ms.CORAL_DK, ms.BLUE_DK),
            (6.95, "3. Store y₁ & release", ms.CORAL_LT, ms.CORAL_LT, ms.CORAL_MD, ms.CORAL_MD, "y₀", "y₁", ms.CORAL_DK, ms.CORAL_DK),
        ]
        for sx, stitle, c0, c1, e0, e1, t0, t1, tc0, tc1 in stages:
            for dx_c, fc_c, ec_c, txt_c, tcol_c in [(0.0, c0, e0, t0, tc0), (1.10, c1, e1, t1, tc1)]:
                ax_b.add_patch(FancyBboxPatch(
                    (sx + dx_c, 1.05), 1.02, 0.86, boxstyle="round,pad=0.0,rounding_size=0.10",
                    facecolor=fc_c, edgecolor=ec_c, lw=0.85, zorder=3,
                ))
                ax_b.text(sx + dx_c + 0.51, 1.48, txt_c, ha="center", va="center",
                          fontsize=8.2, fontweight="bold", color=tcol_c, zorder=4)
            ax_b.text(sx + 1.06, 0.56, stitle, ha="center", va="center", fontsize=6.4, color=ms.SLATE, zorder=4)

        ax_b.annotate("", xy=(3.60, 1.48), xytext=(2.82, 1.48),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.18,head_length=0.30", lw=0.95, color="#94A3B8"))
        ax_b.annotate("", xy=(6.80, 1.48), xytext=(6.02, 1.48),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.18,head_length=0.30", lw=0.95, color="#94A3B8"))
        ax_b.annotate("", xy=(1.60, 2.88), xytext=(1.60, 1.98),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.18,head_length=0.30", lw=0.95, color=ms.BLUE))
        ax_b.annotate("", xy=(4.26, 1.98), xytext=(4.26, 2.88),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.18,head_length=0.30", lw=0.95, color=ms.CORAL))
        ax_b.annotate("", xy=(8.02, 1.98), xytext=(6.35, 2.88),
                      arrowprops=dict(arrowstyle="-|>,head_width=0.18,head_length=0.30", lw=0.95, color=ms.CORAL,
                                      connectionstyle="arc3,rad=-0.10"))

        ax_c = fig.add_axes([0.028, 0.032, 0.948, 0.456])
        ax_c.set_xlim(0, 100)
        ax_c.set_ylim(0, 33.8)
        ax_c.set_axis_off()
        ms.add_panel_label(ax_c, "c", x=-0.01, y=1.04)
        ax_c.text(50, 31.6, "Architectural 32-register allocation (v0–v31) on k = 2: identical legal M4 across FP32 & FP64",
                  ha="center", va="center", fontsize=7.8, fontweight="bold", color=ms.INK_DARK)

        configs = [
            ("Whole-input · M1 (FP32)", 16, 2, 1, "19 / 32 regs", "1× VL · no M2/M4 room", ms.SLATE),
            ("Component · M1 (FP32)", 4, 2, 1, "7 / 32 regs", "−12 regs (−63%) · 25 free", ms.TEAL),
            ("CoRVQ · M4 (FP32, SEW=32)", 16, 8, 4, "28 / 32 regs", "4× VL · 0 stack spills", ms.BLUE),
            ("CoRVQ · M4 (FP64, SEW=64)", 16, 8, 2, "26 / 32 regs", "EMUL = M2 idx · identical M4", ms.VIOLET),
        ]
        for ci, (ctitle, n_in, n_acc, n_idx, badge_txt, sub_txt, accent) in enumerate(configs):
            x0 = 1.2 + ci * 24.9
            ax_c.add_patch(FancyBboxPatch(
                (x0, 5.4), 23.2, 23.2, boxstyle="round,pad=0.0,rounding_size=0.8",
                facecolor=ms.SURFACE, edgecolor=ms.RULE, lw=0.7, zorder=1,
            ))
            ax_c.text(x0 + 11.6, 26.3, ctitle, ha="center", va="center", fontsize=6.55, fontweight="bold", color=ms.INK, zorder=4)

            for r_idx in range(32):
                rr, cc = r_idx // 8, r_idx % 8
                rx = x0 + 1.40 + cc * 2.58
                ry = 21.1 - rr * 3.12
                if r_idx < n_in:
                    fc, ec = ms.BLUE, "none"
                elif r_idx < n_in + n_acc:
                    fc, ec = ms.OCHRE, "none"
                elif r_idx < n_in + n_acc + n_idx:
                    fc, ec = ms.VIOLET, "none"
                else:
                    fc, ec = "#FFFFFF", "#DCE3EB"
                ax_c.add_patch(FancyBboxPatch(
                    (rx, ry), 2.14, 2.34, boxstyle="round,pad=0.0,rounding_size=0.26",
                    facecolor=fc, edgecolor=ec, lw=0.55 if ec != "none" else 0.0, zorder=3,
                ))

            ax_c.text(x0 + 11.6, 9.3, badge_txt, ha="center", va="center", fontsize=7.5, fontweight="bold", color=accent, zorder=4)
            ax_c.text(x0 + 11.6, 6.8, sub_txt, ha="center", va="center", fontsize=6.0, color=ms.MUTED, zorder=4)

        leg_items = [
            (5.5, ms.BLUE, "none", "Live inputs (2k·m)"),
            (25.8, ms.OCHRE, "none", "Accumulators (2m)"),
            (46.2, ms.VIOLET, "none", r"32-bit indices (m FP32, $\lceil m/2 \rceil$ FP64)"),
            (80.8, "#FFFFFF", "#CBD5E1", "Free RVV regs"),
        ]
        for lx_i, fc, ec, ltxt in leg_items:
            ax_c.add_patch(FancyBboxPatch(
                (lx_i, 1.05), 1.95, 1.95, boxstyle="round,pad=0.0,rounding_size=0.25",
                facecolor=fc, edgecolor=ec, lw=0.6 if ec != "none" else 0.0,
            ))
            ax_c.text(lx_i + 2.6, 2.02, ltxt, ha="left", va="center", fontsize=6.3, color=ms.SLATE)

        ms.save_dual(fig, "Figure2_component_lifecycle")
        print("Saved Figure 2")


# Figure 3 — Memory layout and stride
def _draw_clean_bits(ax, ox, oy, cw, ch, target_bits, title_txt, accent):
    ax.text(ox, oy + ch + 0.046, title_txt, transform=ax.transAxes,
            fontsize=6.9, color=ms.SLATE, ha="left", va="bottom")
    t_idx = len(target_bits) - 1
    for pos in range(12):
        bit = 11 - pos
        x = ox + pos * cw
        is_t = bit in target_bits
        fc = accent if is_t else "#F4F6F9"
        ec = accent if is_t else "#E6EBF1"
        tc = "white" if is_t else ms.MUTED
        ax.text(x + cw * 0.43, oy + ch + 0.012, str(bit), transform=ax.transAxes,
                ha="center", va="bottom", fontsize=5.6,
                fontweight="bold" if is_t else "normal",
                color=accent if is_t else "#94A3B8", zorder=4)
        ax.add_patch(FancyBboxPatch(
            (x, oy), cw * 0.86, ch, boxstyle="round,pad=0.0,rounding_size=0.010",
            facecolor=fc, edgecolor=ec, lw=0.6, transform=ax.transAxes, zorder=3,
        ))
        if is_t:
            ax.text(x + cw * 0.43, oy + ch * 0.50, f"q{t_idx}", transform=ax.transAxes,
                    ha="center", va="center", fontsize=6.8, fontweight="bold", color=tc, zorder=4)
            t_idx -= 1
        else:
            ax.text(x + cw * 0.43, oy + ch * 0.50, "·", transform=ax.transAxes,
                    ha="center", va="center", fontsize=8.0, color="#CBD5E1", zorder=4)


def _draw_clean_mem(ax, ox, oy, cw, ch, cells, label_txt):
    ax.text(ox, oy + ch + 0.024, label_txt, transform=ax.transAxes,
            fontsize=6.9, color=ms.SLATE, ha="left", va="bottom")
    centers = {}
    for idx in range(16):
        x = ox + idx * cw
        fc, ec, tc, is_hi = cells[idx]
        ax.add_patch(FancyBboxPatch(
            (x, oy), cw * 0.86, ch, boxstyle="round,pad=0.0,rounding_size=0.008",
            facecolor=fc, edgecolor=ec, lw=0.6, transform=ax.transAxes, zorder=3,
        ))
        ax.text(x + cw * 0.43, oy + ch * 0.50, str(idx), transform=ax.transAxes,
                ha="center", va="center", fontsize=6.4, fontweight="bold" if is_hi else "normal",
                color=tc, zorder=5)
        centers[idx] = (x + cw * 0.43, oy)
    return centers


def _draw_clean_vreg(ax, ox, oy, lw_lane, h, n_lanes, labels, title, fc, ec, tc, fs=6.7, title_fs=6.5):
    ax.text(ox - 0.020, oy + h / 2.0, title, transform=ax.transAxes,
            fontsize=title_fs, color=ms.SLATE, ha="right", va="center", linespacing=1.18)
    tops = []
    for i in range(n_lanes):
        x = ox + i * lw_lane
        ax.add_patch(FancyBboxPatch(
            (x, oy), lw_lane * 0.91, h, boxstyle="round,pad=0.0,rounding_size=0.010",
            facecolor=fc, edgecolor=ec, lw=0.72, transform=ax.transAxes, zorder=4,
        ))
        ax.text(x + lw_lane * 0.455, oy + h * 0.50, labels[i], transform=ax.transAxes,
                ha="center", va="center", fontsize=fs, fontweight="bold", color=tc, zorder=5)
        tops.append((x + lw_lane * 0.455, oy + h))
    return tops


def make_figure3():
    with plt.rc_context(ms.RC_MINIMAL):
        FIG_W, FIG_H = 7.45, 3.60
        fig = plt.figure(figsize=(FIG_W, FIG_H), facecolor="white")

        ax_bg = fig.add_axes([0.0, 0.0, 1.0, 1.0])
        ax_bg.set_xlim(0, 1); ax_bg.set_ylim(0, 1); ax_bg.axis("off")
        ax_bg.plot([0.500, 0.500], [0.115, 0.950], color=ms.RULE, lw=0.75, zorder=1)
        ax_bg.plot([0.022, 0.978], [0.092, 0.092], color=ms.RULE, lw=0.70, zorder=1)

        # Guard condition from PickSpanSafeSlot (Alg. 1, Step 3)
        ax_bg.text(
            0.500, 0.046,
            r"Span-Safe dispatch (Alg. 1, Step 3): unit-stride (M4 if m*=4 and S ≥ 4L; M2 if S ≥ 2L; else M1) when S ≥ L and ¬($|\psi|_{\mathrm{bytes}}$ ≥ 512 KiB and S = 2L); else indexed at m*",
            fontsize=5.85, color=ms.SLATE, va="center", ha="center", zorder=4,
        )

        # PANEL (a): Short Span Q = {0, 2, 4} -> S = 1 < L
        ax_a = fig.add_axes([0.014, 0.112, 0.470, 0.858])
        ax_a.set_xlim(0, 1); ax_a.set_ylim(0, 1); ax_a.axis("off")

        ax_a.text(0.004, 0.990, "a", transform=ax_a.transAxes, fontsize=11.0, fontweight="bold", color=ms.INK_DARK, va="top")
        ax_a.text(0.058, 0.982, "Short span: Q = {0, 2, 4} → S = 1 < L",
                  transform=ax_a.transAxes, fontsize=8.2, fontweight="bold", color=ms.INK_DARK, va="top")

        _draw_clean_bits(
            ax_a, ox=0.022, oy=0.742, cw=0.080, ch=0.095,
            target_bits={0, 2, 4},
            title_txt="Address bits (n = 12)",
            accent=ms.CORAL,
        )
        # Bracket for q0 = 0
        q0x0 = 0.022 + 11 * 0.080
        q0x1 = q0x0 + 0.080 * 0.86
        ax_a.plot([q0x0, q0x0, q0x1, q0x1], [0.728, 0.710, 0.710, 0.728], color=ms.CORAL, lw=1.0, transform=ax_a.transAxes)
        ax_a.text((q0x0 + q0x1) / 2.0, 0.698, "S = 1", transform=ax_a.transAxes,
                  fontsize=6.4, fontweight="bold", color=ms.CORAL_DK, ha="center", va="top")
        ax_a.text(0.022, 0.716, "q₀ = 0 breaks contiguity", transform=ax_a.transAxes,
                  fontsize=6.5, color=ms.CORAL_DK, ha="left", va="top")

        a_hi = {0, 2, 8, 10}
        a_nb = {1, 3, 9, 11}
        cells_a = {}
        for idx in range(16):
            if idx in a_hi:
                cells_a[idx] = (ms.CORAL, ms.CORAL, "white", True)
            elif idx in a_nb:
                cells_a[idx] = (ms.CORAL_LT, ms.CORAL_MD, ms.CORAL_DK, False)
            else:
                cells_a[idx] = ("#F8FAFC", "#E8EDF3", "#B0BAC7", False)

        mem_a = _draw_clean_mem(
            ax_a, ox=0.020, oy=0.498, cw=0.060, ch=0.104,
            cells=cells_a,
            label_txt=r"Interleaved state $|\psi\rangle$ (non-contiguous bases)",
        )

        idx_tops = _draw_clean_vreg(
            ax_a, ox=0.220, oy=0.312, lw_lane=0.188, h=0.084, n_lanes=4,
            labels=["0 B", "16 B", "64 B", "80 B"],
            title="v_idx (FP32)\n8A(j)",
            fc=ms.OCHRE_LT, ec=ms.OCHRE, tc=ms.OCHRE_DK, fs=6.7, title_fs=6.2,
        )

        # Map gathered slots to v_idx
        for lane_i, m_idx in enumerate([0, 2, 8, 10]):
            sx, sy = mem_a[m_idx]
            tx, ty = idx_tops[lane_i]
            _thin_arrow(ax_a, sx, sy - 0.010, tx, ty + 0.010, color=ms.CORAL, lw=0.95, rad=0.05, hw=1.9, hl=3.0)

        cx_a = 0.220 + 2.0 * 0.188 - 0.008
        ax_a.plot([cx_a, cx_a], [0.305, 0.268], color=ms.CORAL_DK, lw=0.95, transform=ax_a.transAxes, zorder=5)
        ax_a.text(cx_a - 0.008, 0.244, "vluxseg2ei32.v", transform=ax_a.transAxes, ha="right", va="center",
                  fontsize=6.8, fontweight="bold", fontfamily="Consolas", color=ms.CORAL_DK)
        ax_a.text(cx_a + 0.008, 0.244, "(indexed, m*)", transform=ax_a.transAxes, ha="left", va="center",
                  fontsize=6.5, color=ms.SLATE)
        _thin_arrow(ax_a, cx_a, 0.218, cx_a, 0.178, color=ms.CORAL_DK, lw=0.95, hw=2.0, hl=3.1)

        _draw_clean_vreg(
            ax_a, ox=0.220, oy=0.098, lw_lane=0.188, h=0.072, n_lanes=4,
            labels=["R0", "R2", "R8", "R10"],
            title="v_re", fc=ms.BLUE_LT, ec=ms.BLUE_MD, tc=ms.BLUE_DK, fs=6.7, title_fs=6.6,
        )
        _draw_clean_vreg(
            ax_a, ox=0.220, oy=0.012, lw_lane=0.188, h=0.072, n_lanes=4,
            labels=["I0", "I2", "I8", "I10"],
            title="v_im", fc=ms.VIOLET_LT, ec="#B9ACCE", tc=ms.VIOLET_DK, fs=6.7, title_fs=6.6,
        )

        # PANEL (b): Long Span Q = {3, 4, 6} -> S = 8 >= L
        ax_b = fig.add_axes([0.516, 0.112, 0.470, 0.858])
        ax_b.set_xlim(0, 1); ax_b.set_ylim(0, 1); ax_b.axis("off")

        ax_b.text(0.004, 0.990, "b", transform=ax_b.transAxes, fontsize=11.0, fontweight="bold", color=ms.INK_DARK, va="top")
        ax_b.text(0.058, 0.982, "Long span: Q = {3, 4, 6} → S = 8 ≥ L",
                  transform=ax_b.transAxes, fontsize=8.2, fontweight="bold", color=ms.INK_DARK, va="top")

        _draw_clean_bits(
            ax_b, ox=0.022, oy=0.742, cw=0.080, ch=0.095,
            target_bits={3, 4, 6},
            title_txt="Address bits (n = 12)",
            accent=ms.TEAL,
        )
        bx0 = 0.022 + 9 * 0.080
        bx1 = 0.022 + 12 * 0.080 - 0.011
        ax_b.plot([bx0, bx0, bx1, bx1], [0.728, 0.710, 0.710, 0.728], color=ms.TEAL, lw=1.0, transform=ax_b.transAxes)
        ax_b.text((bx0 + bx1) / 2.0, 0.698, "S = 2³ = 8", transform=ax_b.transAxes,
                  fontsize=6.4, fontweight="bold", color=ms.TEAL_DK, ha="center", va="top")
        ax_b.text(0.022, 0.716, "3 low free bits intact", transform=ax_b.transAxes,
                  fontsize=6.5, color=ms.TEAL_DK, ha="left", va="top")

        cells_b = {}
        for idx in range(16):
            if idx < 8:
                cells_b[idx] = (ms.TEAL, ms.TEAL, "white", True)
            else:
                cells_b[idx] = (ms.TEAL_LT, ms.TEAL_MD, ms.TEAL_DK, False)

        _draw_clean_mem(
            ax_b, ox=0.020, oy=0.498, cw=0.060, ch=0.104,
            cells=cells_b,
            label_txt="Contiguous S = 8 span (index-free)",
        )

        m0, m7 = 0.020, 0.020 + 8 * 0.060 - 0.009
        ax_b.plot([m0, m0, m7, m7], [0.482, 0.462, 0.462, 0.482], color=ms.TEAL, lw=1.0, transform=ax_b.transAxes)
        ax_b.text((m0 + m7) / 2.0, 0.448, "S/L = 2 (K230 → M2) · 1 (RV2 → M1)",
                  transform=ax_b.transAxes, ha="center", va="top", fontsize=6.15, color=ms.TEAL_DK)

        cx_b = 0.165 + 4.0 * 0.102 - 0.005
        span_cx = (m0 + m7) / 2.0
        ax_b.plot([span_cx, span_cx, cx_b], [0.398, 0.340, 0.340], color=ms.TEAL, lw=0.95,
                  solid_capstyle="round", solid_joinstyle="round", transform=ax_b.transAxes, zorder=4)
        _thin_arrow(ax_b, cx_b, 0.340, cx_b, 0.272, color=ms.TEAL, lw=0.95, hw=2.0, hl=3.1)

        ax_b.text(cx_b - 0.008, 0.244, "vlseg2e32/64.v", transform=ax_b.transAxes, ha="right", va="center",
                  fontsize=6.8, fontweight="bold", fontfamily="Consolas", color=ms.TEAL_DK)
        ax_b.text(cx_b + 0.008, 0.244, "(unit-stride, M1/M2/M4 by S/L)", transform=ax_b.transAxes, ha="left", va="center",
                  fontsize=6.2, color=ms.SLATE)
        _thin_arrow(ax_b, cx_b, 0.218, cx_b, 0.178, color=ms.TEAL_DK, lw=0.95, hw=2.0, hl=3.1)

        _draw_clean_vreg(
            ax_b, ox=0.165, oy=0.098, lw_lane=0.102, h=0.072, n_lanes=8,
            labels=[f"R{i}" for i in range(8)],
            title="v_re", fc=ms.BLUE_LT, ec=ms.BLUE_MD, tc=ms.BLUE_DK, fs=6.5, title_fs=6.6,
        )
        _draw_clean_vreg(
            ax_b, ox=0.165, oy=0.012, lw_lane=0.102, h=0.072, n_lanes=8,
            labels=[f"I{i}" for i in range(8)],
            title="v_im", fc=ms.VIOLET_LT, ec="#B9ACCE", tc=ms.VIOLET_DK, fs=6.5, title_fs=6.6,
        )

        ms.save_dual(fig, "Figure3_memory_stride")
        print("Saved Figure 3")


if __name__ == "__main__":
    make_figure1()
    make_figure2()
    make_figure3()
