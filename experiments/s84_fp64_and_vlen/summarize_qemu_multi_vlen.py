"""Recompute the QEMU vector counts and retain the recorded build metadata."""
import json
from analyze_s84 import RES, analyze_multi_vlen


def analyze():
    prep = json.loads((RES / "PREPARE_SUMMARY.json").read_text())
    bld = json.loads((RES / "BUILD_SUMMARY.json").read_text())
    mv = analyze_multi_vlen()

    return {
        "campaign": "20261122-k230-fgcs-s84-fp64-universal-qsim-vlen",
        "prepare_summary": prep,
        "static_code_size_bytes": bld["text_sizes"],
        "static_code_size_kib": {k: round(v / 1024.0, 2) for k, v in bld["text_sizes"].items()},
        "gcc15_qsim_rvv_mnemonic_counts": bld["gcc15_qsim_rvv_mnemonic_counts"],
        "k230_bundle_ready": {
            "path": 'archive/20260918-contribution-r11\\extensions\\20261122-k230-fgcs-s84-fp64-universal-qsim-vlen\\build\\s84_bundle.tar.xz',
            "bytes": bld["bundle_tar_xz_bytes"],
            "sha256": bld["bundle_sha256"],
        },
        "qemu_multi_vlen_128_256_512": mv,
    }


if __name__ == "__main__":
    print(json.dumps(analyze(), indent=2))
