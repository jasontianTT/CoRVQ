"""Regression tests for incomplete or inconsistent copies of recorded runs."""

from contextlib import redirect_stdout
import io
import json
from pathlib import Path
import runpy
import shutil
from tempfile import TemporaryDirectory
import unittest

ROOT = Path(__file__).resolve().parents[1]


class ReplayTests(unittest.TestCase):
    def check_rejection(self, study, mutate, reason):
        script, = (ROOT / "experiments").glob(f"*/analyze_s98{study}.py")
        main = runpy.run_path(str(script))["main"]
        with TemporaryDirectory() as tmp, redirect_stdout(io.StringIO()):
            results = Path(tmp)
            raw = results / "raw"
            raw.mkdir()
            for p in (ROOT / "results").glob(f"S98{study.upper()}*.json"):
                shutil.copy(p, results)
            for p in (ROOT / "results/raw").glob(f"*s98{study}*.jsonl"):
                shutil.copy(p, raw)
            main.__globals__["RES"] = results
            main()
            log = sorted(raw.glob("*.jsonl"))[0]
            rows = [json.loads(line) for line in log.read_text(encoding="utf-8").splitlines()]
            mutate(rows)
            log.write_text("".join(json.dumps(r) + "\n" for r in rows), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, reason):
                main()

    def test_failed_observation(self):
        def fail(rows):
            next(r for r in rows if r["schema"] == "s98a-obs")["correct"] = False
        self.check_rejection("a", fail, "ABBA")

    def test_duplicate_abba_slot(self):
        def duplicate(rows):
            i = next(i for i, r in enumerate(rows) if r["schema"] == "s98a-obs")
            rows[i+1] = rows[i]
        self.check_rejection("a", duplicate, "ABBA")

    def test_repeated_step(self):
        self.check_rejection("b", lambda rows: rows[3].update(step=1), "invalid step")

    def test_unreported_time(self):
        def alter(rows):
            rows[4]["b2_exec_ns"] += 1500
        self.check_rejection("b", alter, "timing total")

    def test_duplicate_round(self):
        self.check_rejection("c", lambda rows: rows[1].update(round=1), "per round")

    def test_missing_footer(self):
        self.check_rejection("c", lambda rows: rows.pop(), "completion record")


if __name__ == "__main__":
    unittest.main()
