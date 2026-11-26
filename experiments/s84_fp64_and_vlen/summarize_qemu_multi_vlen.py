"""Summarize completed Campaign S84 static artifacts & multi-VLEN (128/256/512) QEMU RVV 1.0 sweep."""
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from analyze_s84 import analyze_multi_vlen

GEN = ROOT / "generated"
BLD = ROOT / "build"
RES = ROOT / "results"


def main():
    prep = json.loads((GEN / "PREPARE_SUMMARY.json").read_text())
    bld = json.loads((BLD / "BUILD_SUMMARY.json").read_text())
    mv = analyze_multi_vlen()

    out = {
        "campaign": "20261122-k230-fgcs-s84-fp64-universal-qsim-vlen",
        "prepare_summary": prep,
        "static_code_size_bytes": bld["text_sizes"],
        "static_code_size_kib": {k: round(v / 1024.0, 2) for k, v in bld["text_sizes"].items()},
        "gcc15_qsim_rvv_mnemonic_counts": bld["gcc15_qsim_rvv_mnemonic_counts"],
        "k230_bundle_ready": {
            "path": str(BLD / "s84_bundle.tar.xz"),
            "bytes": bld["bundle_tar_xz_bytes"],
            "sha256": bld["bundle_sha256"],
        },
        "qemu_multi_vlen_128_256_512": mv,
    }
    dst = RES / "QEMU_MULTI_VLEN_AND_STATIC_SUMMARY.json"
    dst.write_text(json.dumps(out, indent=2) + "\n")
    print(f"Wrote {dst} ({dst.stat().st_size} bytes)")
    for prec in ["fp32", "fp64"]:
        for vl in ["128", "256", "512"]:
            m = mv[prec][vl]
            print(
                f"  {prec.upper()} VLEN={vl}: admissions={m['admissions']}, worst_err={m['worst_error']:.3e}, "
                f"M1/Span vloop ratio={m['vloop_scaling_metrics']['m1_over_span_vloop_ratio_23_circuits']:.3f}x, "
                f"unit-stride share={m['vloop_scaling_metrics']['span_unit_stride_share_pct_23_circuits']:.1f}%"
            )


if __name__ == "__main__":
    main()
