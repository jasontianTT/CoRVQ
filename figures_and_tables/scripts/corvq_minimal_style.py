"""Shared plotting defaults and export functions."""
import pathlib
import numpy as np
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import matplotlib.patheffects as pe
from matplotlib.path import Path
from matplotlib.colors import LinearSegmentedColormap

ART_ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT_ART = ART_ROOT / "build" / "figures"
OUT_ART.mkdir(parents=True, exist_ok=True)

INK          = "#1E293B"
INK_DARK     = "#0F172A"
SLATE        = "#475569"
MUTED        = "#7A8699"
SPINE        = "#334155"
GRID         = "#EDF1F5"
RULE         = "#E2E8F0"
SURFACE      = "#F8FAFC"
MIST         = "#D5DDE6"
MIST_LT      = "#EEF2F6"

BLUE         = "#2F5D8A"
BLUE_DK      = "#1E3F60"
BLUE_MD      = "#8AA8C7"
BLUE_LT      = "#EFF4FA"

CORAL        = "#D95F43"
CORAL_DK     = "#A93F27"
CORAL_MD     = "#EBA796"
CORAL_LT     = "#FCF2EF"

TEAL         = "#2B8A7E"
TEAL_DK      = "#1B635A"
TEAL_MD      = "#8AC8C0"
TEAL_LT      = "#EEF7F5"

SKY          = "#5694BE"
SKY_DK       = "#356B91"
VIOLET       = "#7C6A9A"
VIOLET_DK    = "#554570"
VIOLET_LT    = "#F4F1F8"
OCHRE        = "#D89236"
OCHRE_DK     = "#9B6318"
OCHRE_LT     = "#FDF6EA"

MINIMAL_DIV_CMAP = LinearSegmentedColormap.from_list(
    "minimal_coral_slate",
    [
        (0.00, "#C9523B"),
        (0.25, "#F2B5A5"),
        (0.50, "#FFFFFF"),
        (0.70, "#CBE1EE"),
        (0.88, "#4B82B0"),
        (1.00, "#23496D"),
    ],
)

MINIMAL_PANEL_A_CMAP = LinearSegmentedColormap.from_list(
    "minimal_panel_a",
    [
        (0.000, "#F1ADA0"),   # 0.95x gentle blush
        (0.088, "#FFFFFF"),   # 1.00x pure white
        (0.320, "#DCEBF4"),   # ~1.13x mist blue
        (0.580, "#8EB8D6"),   # ~1.28x calm sky-slate
        (0.820, "#4377A3"),   # ~1.42x slate-blue
        (1.000, "#23496D"),   # 1.52x refined deep navy
    ],
)

RC_MINIMAL = {
    "font.family": "sans-serif",
    "font.sans-serif": ["Segoe UI", "Arial", "DejaVu Sans"],
    "font.size": 7.5,
    "axes.titlesize": 8.2,
    "axes.titleweight": "bold",
    "axes.labelsize": 7.5,
    "xtick.labelsize": 6.8,
    "ytick.labelsize": 6.8,
    "legend.fontsize": 6.4,
    "axes.edgecolor": SPINE,
    "axes.linewidth": 0.68,
    "xtick.color": SLATE,
    "ytick.color": SLATE,
    "xtick.major.width": 0.60,
    "ytick.major.width": 0.60,
    "xtick.major.size": 2.8,
    "ytick.major.size": 2.8,
    "xtick.direction": "out",
    "ytick.direction": "out",
    "text.color": INK,
    "axes.labelcolor": INK,
    "mathtext.fontset": "dejavusans",
    "mathtext.default": "regular",
    "savefig.dpi": 400,
    "pdf.fonttype": 42,
    "svg.fonttype": "none",
}

HALO_SUBTLE = [
    pe.Stroke(linewidth=2.8, foreground="white", alpha=0.92),
    pe.Normal(),
]


def despine_ax(ax, grid_axis="y", keep_right=False):
    ax.set_facecolor("white")
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(keep_right)
    ax.spines["left"].set_visible(True)
    ax.spines["bottom"].set_visible(True)
    for side in ("left", "bottom"):
        ax.spines[side].set_color(SPINE)
        ax.spines[side].set_linewidth(0.68)
    if keep_right:
        ax.spines["right"].set_color(SPINE)
        ax.spines["right"].set_linewidth(0.68)
    ax.tick_params(top=False, right=keep_right, direction="out", length=2.8, width=0.60, colors=SLATE)
    if grid_axis:
        ax.grid(axis=grid_axis, linestyle="-", linewidth=0.48, color=GRID, alpha=0.95, zorder=0)
    else:
        ax.grid(False)
    ax.set_axisbelow(True)


def add_panel_label(ax, letter, x=-0.12, y=1.08):
    ax.text(
        x, y, letter, transform=ax.transAxes,
        fontsize=11.0, fontweight="bold", fontfamily="Segoe UI",
        va="top", ha="left", color=INK_DARK,
    )


def draw_ortho_branch(ax, x_start, y_start, x_bus, y_targets, x_end, aspect,
                      trunk_color="#94A3B8", branch_colors=None, lw=1.05, r=0.008, arrow=True, zorder=4):
    """Connect the input to each row with a rounded branch."""
    if branch_colors is None:
        branch_colors = [trunk_color] * len(y_targets)
    ry = r * aspect

    # Horizontal feeder from x_start to x_bus
    ax.plot([x_start, x_bus], [y_start, y_start], color=trunk_color, lw=lw,
            solid_capstyle="round", transform=ax.transAxes, zorder=zorder)

    # Vertical spine spanning inner rounded corners
    y_min, y_max = min(y_targets), max(y_targets)
    y_lo = min(y_min + ry, y_start)
    y_hi = max(y_max - ry, y_start)
    if y_hi > y_lo:
        ax.plot([x_bus, x_bus], [y_lo, y_hi], color=trunk_color, lw=lw,
                solid_capstyle="round", transform=ax.transAxes, zorder=zorder)

    for yt, col in zip(y_targets, branch_colors):
        if abs(yt - y_min) < 1e-6 or abs(yt - y_max) < 1e-6:
            # Smooth quarter-circle corner from vertical spine into horizontal arm
            sgn = 1.0 if yt > y_start else -1.0
            y_corner_start = yt - sgn * ry
            verts = [
                (x_bus, y_corner_start),
                (x_bus, yt),
                (x_bus + r, yt),
            ]
            codes = [Path.MOVETO, Path.CURVE3, Path.CURVE3]
            ax.add_patch(mpatches.PathPatch(
                Path(verts, codes), facecolor="none", edgecolor=col, lw=lw,
                capstyle="round", transform=ax.transAxes, zorder=zorder + 0.2,
            ))
            arm_x0 = x_bus + r
        else:
            arm_x0 = x_bus

        if arrow:
            ax.add_patch(mpatches.FancyArrowPatch(
                (arm_x0, yt), (x_end, yt),
                arrowstyle="-|>,head_width=2.1,head_length=3.5",
                facecolor=col, edgecolor=col, linewidth=lw,
                transform=ax.transAxes, zorder=zorder + 0.4,
            ))
        else:
            ax.plot([arm_x0, x_end], [yt, yt], color=col, lw=lw,
                    solid_capstyle="round", transform=ax.transAxes, zorder=zorder + 0.4)


def draw_ortho_merge(ax, x_start, y_sources, x_bus, y_end, x_end, aspect,
                     color="#94A3B8", lw=1.0, r=0.008, zorder=4):
    """Join the input rows at a common output arrow."""
    ry = r * aspect
    y_min, y_max = min(y_sources), max(y_sources)
    ax.plot([x_bus, x_bus], [y_min + ry, y_max - ry], color=color, lw=lw,
            solid_capstyle="round", transform=ax.transAxes, zorder=zorder)
    for ys in y_sources:
        if abs(ys - y_min) < 1e-6 or abs(ys - y_max) < 1e-6:
            sgn = 1.0 if ys > y_end else -1.0
            ax.plot([x_start, x_bus - r], [ys, ys], color=color, lw=lw,
                    solid_capstyle="round", transform=ax.transAxes, zorder=zorder)
            verts = [(x_bus - r, ys), (x_bus, ys), (x_bus, ys - sgn * ry)]
            ax.add_patch(mpatches.PathPatch(
                Path(verts, [Path.MOVETO, Path.CURVE3, Path.CURVE3]),
                facecolor="none", edgecolor=color, lw=lw,
                capstyle="round", transform=ax.transAxes, zorder=zorder,
            ))
        else:
            ax.plot([x_start, x_bus], [ys, ys], color=color, lw=lw,
                    solid_capstyle="round", transform=ax.transAxes, zorder=zorder)
    ax.add_patch(mpatches.FancyArrowPatch(
        (x_bus, y_end), (x_end, y_end),
        arrowstyle="-|>,head_width=2.2,head_length=3.6",
        facecolor=color, edgecolor=color, linewidth=lw + 0.1,
        transform=ax.transAxes, zorder=zorder + 0.5,
    ))


def save_dual(fig, art_stem):
    for ext in ("png", "svg"):
        fig.savefig(OUT_ART / f"{art_stem}.{ext}", dpi=400, facecolor="white")
    plt.close(fig)
