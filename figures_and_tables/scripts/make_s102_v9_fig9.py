"""Generate Figure 9 (V9 Final Lock-In — Path A Live Dual-Silicon):
Dual-board 100-step dynamic parameter sweeps plotting live-measured CoRVQ with exact 32-byte
structure-guarded plan reuse (B4, solid) alongside live-measured compile-once runtime-coefficient
CAST (B2, dashed) and estimated constant-folded CAST recompilation (B1, dotted), with unambiguous
integer x-axis ticks [1, 10, 100].
"""
import json
import pathlib
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

import sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import make_s100_v7_figures as m100

OUT = m100.OUT
S98B_DIR = m100.S98B_DIR


def make_v9_figure9_dynamic_path_a():
    s98b = json.loads((S98B_DIR / "S98B_SUMMARY.json").read_text(encoding="utf-8"))

    def load_board_traces(raw_name, brd_key):
        raw = [json.loads(l) for l in (S98B_DIR / raw_name).read_text(encoding="utf-8").splitlines() if l.strip()]
        out = {}
        for wk in ("hubbard_fsim_n16", "maxcut_qaoa_n16"):
            st = [r for r in raw if r.get("schema") == "s98b-step" and r["workload"] == wk]
            info = s98b[brd_key][wk]
            ns = np.arange(1, len(st) + 1)
            b1_ps = (info["b1"]["compile_step0_8c_ms"] + info["b2"]["step_fuse_ms"] + info["b1"]["exec_ms"] + info["b1"]["conv_ms"]) / 1000.0
            c_b1 = ns * b1_ps
            c_b2 = info["b2"]["compile_once_llvm_8c_ms"] / 1000.0 + np.cumsum([(r["b2_fuse_ns"] + r["b2_exec_ns"] + r["b2_conv_ns"]) / 1e9 for r in st])
            c_b4 = np.cumsum([(r["b4_fuse_ns"] + r["b4_guard_ns"] + r["b4_exec_ns"]) / 1e9 for r in st])
            r_b4 = info["b2"]["cum_llvm_ms"]["100"] / info["b4"]["cum_ms"]["100"]
            out[wk] = (ns, c_b1, c_b2, c_b4, r_b4)
        return out

    tr_rv2 = load_board_traces("rv2_s98b_raw.jsonl", "rv2_vlen256")
    tr_k230 = load_board_traces("k230_s98b_raw.jsonl", "k230_vlen128")

    with plt.rc_context(m100.RC_V7):
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.45, 2.82), sharey=True, gridspec_kw={"wspace": 0.14}, layout="constrained")
        for ax, tr, lbl, ttl, ann_wk, ann_xy in [
            (ax1, tr_rv2, "a", "OrangePi RV2 (256-bit, 1T): 100-step sweep", "hubbard_fsim_n16", (20, 0.20)),
            (ax2, tr_k230, "b", "Canaan K230 (128-bit, 1T): 100-step sweep", "maxcut_qaoa_n16", (20, 0.22)),
        ]:
            m100.style_box_ax(ax, grid_axis="both")
            m100.add_panel_label(ax, lbl, x=-0.12 if lbl == "a" else -0.06, y=1.10)
            ns_f, f_b1, f_b2, f_b4, rf = tr["hubbard_fsim_n16"]
            ns_q, q_b1, q_b2, q_b4, rq = tr["maxcut_qaoa_n16"]
            ax.plot(ns_f, f_b1, color=m100.PURPLE, ls=":", lw=1.55, label="B1 fSim (const., est.)")
            ax.plot(ns_f, f_b2, color=m100.BLUE, ls="--", lw=1.55, label="B2 fSim (CAST 1×, meas.)")
            ax.plot(ns_f, f_b4, color=m100.AMBER, ls="-", lw=1.85, label=f"B4 fSim (CoRVQ, meas.; {rf:.2f}×)")
            ax.plot(ns_q, q_b2, color=m100.TEAL, ls="-.", lw=1.40, label="B2 QAOA (CAST 1×, meas.)")
            ax.plot(ns_q, q_b4, color="#EA580C", ls="-", lw=1.50, alpha=0.88, label=f"B4 QAOA (CoRVQ, meas.; {rq:.2f}×)")
            target_y = f_b4[-1] if ann_wk == "hubbard_fsim_n16" else q_b4[-1]
            ann_txt = f"B2/B4 @ N=100:\nfSim {rf:.2f}× | QAOA {rq:.2f}×"
            ax.annotate(ann_txt, (100, target_y), xytext=ann_xy,
                        fontsize=5.65, fontweight="bold", color="#92400E",
                        bbox=dict(boxstyle="round,pad=0.14", fc="white", ec="#FDE68A", lw=0.55),
                        arrowprops=dict(arrowstyle="->", lw=0.65, color="#92400E"))
            ax.set_xscale("log")
            ax.set_yscale("log")
            ax.set_xlim(1, 115)
            ax.set_ylim(0.025, 340.0)
            ax.set_xticks([1, 10, 100])
            ax.set_xticklabels(["1", "10", "100"])
            ax.set_xlabel("Dynamic parameter step N (90 continuous + 10 boundary)")
            ax.set_title(ttl, fontweight="bold", pad=5)
            ax.legend(loc="upper left", frameon=True, facecolor="white", edgecolor="#CBD5E1", fontsize=5.15, handlelength=1.30, labelspacing=0.16)
        ax1.set_ylabel("Cumulative wall time (s, log)")

        for ext in ("png", "svg"):
            fig.savefig(OUT / f"Figure9_v9_dynamic_sweeps.{ext}", dpi=350, facecolor="white")
        plt.close(fig)
        print(f"Saved V9 Figure 9 (Path A live B4: RV2 {tr_rv2['hubbard_fsim_n16'][4]:.2f}x/{tr_rv2['maxcut_qaoa_n16'][4]:.2f}x, "
              f"K230 {tr_k230['hubbard_fsim_n16'][4]:.2f}x/{tr_k230['maxcut_qaoa_n16'][4]:.2f}x; ticks=[1, 10, 100])!")


if __name__ == "__main__":
    make_v9_figure9_dynamic_path_a()
