"""Summarize five rounds per circuit and worker configuration on RV2."""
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
    recs = [json.loads(line) for line in p.read_text(encoding="utf-8").splitlines() if line.strip()]
    batches = {"vqe_uccsd_n8": 32, "multiplier_n15": 16, "qft_n18": 8, "qram_n20": 8, "qaoa_n20": 8}
    configs = ("1x8T", "2x4T", "4x2T", "8x1T")
    if not recs or recs[-1] != {"schema": "s98c-done", "correct": True}:
        raise ValueError("Missing RV2 completion record")
    if len({r["boot_id"] for r in recs[:-1]}) != 1:
        raise ValueError("Expected one RV2 boot for the concurrent jobs")
    by_cc = defaultdict(list)
    for r in recs[:-1]:
        cid, cfg = r["id"], r["config"]
        if (r["schema"] != "s98c-multijob" or cid not in batches or r["batch_jobs"] != batches[cid]
                or cfg not in configs or cfg != f"{r['n_procs']}x{r['threads']}T"
                or r["n_procs"] * r["threads"] != 8
                or not all(0 < r[k] < float("inf") for k in ("makespan_ms", "throughput_cps", "mean_job_ms"))):
            raise ValueError(f"{cid}/{cfg}: inconsistent worker configuration or measurements")
        # Both printed quantities are rounded to 0.001 in the benchmark.
        ms, cps = r["makespan_ms"], r["throughput_cps"]
        if not (ms - .0005) * (cps - .0005) <= batches[cid] * 1000 <= (ms + .0005) * (cps + .0005):
            raise ValueError(f"{cid}/{cfg}: throughput disagrees with batch size and makespan")
        by_cc[(cid, cfg)].append(r)

    summary = {}
    print("RV2 concurrent jobs, median of five rounds")
    for cid in batches:
        summary[cid] = {}
        row = []
        base_tps = None
        for cfg in configs:
            rs = by_cc[(cid, cfg)]
            if sorted(x["round"] for x in rs) != [1, 2, 3, 4, 5]:
                raise ValueError(f"{cid}/{cfg}: expected one measurement per round (1-5)")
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
        if ref != json.loads(json.dumps(summary)):
            raise ValueError(f"Recomputed results differ from {archived.name}")
        print(f"Matched {archived.name}")


if __name__ == "__main__":
    main()
