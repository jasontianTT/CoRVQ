"""Analyze Campaign S98-C (RV2 8-Core Fixed-Budget Multi-Job Co-Scheduling: 1x8T, 2x4T, 4x2T, 8x1T)."""
import json
import pathlib
import statistics
import sys
from collections import defaultdict

HERE = pathlib.Path(__file__).resolve().parent
ART_ROOT = HERE.parents[1]
RES = ART_ROOT / "results"


def main():
    p = RES / "raw/rv2_s98c_live_multijob.jsonl"
    if not p.exists():
        raise FileNotFoundError(f"Missing S98C raw JSONL: {p}")
    recs = [json.loads(l) for l in p.read_text().splitlines() if l.strip() and '"s98c-multijob"' in l]
    by_cc = defaultdict(list)
    for r in recs:
        by_cc[(r["id"], r["config"])].append(r)

    summary = {}
    print("=== S98-C LIVE ORANGEPI RV2 8-CORE MULTI-JOB CO-SCHEDULING (MEDIAN OF 5 ROUNDS) ===")
    for cid in ("vqe_uccsd_n8", "multiplier_n15", "qft_n18", "qram_n20", "qaoa_n20"):
        summary[cid] = {}
        row = []
        base_tps = None
        for cfg in ("1x8T", "2x4T", "4x2T", "8x1T"):
            rs = by_cc[(cid, cfg)]
            ms = statistics.median([x["makespan_ms"] for x in rs])
            tps = statistics.median([x["throughput_cps"] for x in rs])
            lat = statistics.median([x["mean_job_ms"] for x in rs])
            if base_tps is None:
                base_tps = tps
            gain = tps / base_tps
            summary[cid][cfg] = {
                "batch_jobs": rs[0]["batch_jobs"],
                "makespan_ms": round(ms, 2),
                "throughput_cps": round(tps, 2),
                "mean_job_ms": round(lat, 2),
                "throughput_gain_vs_1x8T": round(gain, 3),
            }
            row.append(f"{cfg}: {tps:6.1f} c/s ({gain:4.2f}x, lat={lat:6.1f}ms)")
        print(f"  {cid:15s} | " + " | ".join(row))
    archived = RES / "S98C_multijob_summary.json"
    if "--write" in sys.argv:
        archived.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
        print(f"Wrote {archived}")
    else:
        ref = json.loads(archived.read_text(encoding="utf-8"))
        assert ref == json.loads(json.dumps(summary)), "Recomputed S98C summary differs from archived S98C_multijob_summary.json!"
        print(f"VERIFIED: Recomputed S98C 8-core summary matches {archived.name} 100%.")


if __name__ == "__main__":
    main()
