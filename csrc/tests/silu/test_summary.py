"""Exercise comparison summaries for experimental and legacy benchmark CSVs."""
import contextlib
import csv
import io
import json
import tempfile
import unittest
from pathlib import Path

from summarize import summarize

MODES = ("scalar", "vector8", "staged40", "vector40", "vector32c3", "vector24c6", "vector40_mask", "vector40_sched")


class SummaryTest(unittest.TestCase):
    def run_summary(self, modes=MODES, omit=None):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "raw.csv"
            manifest = Path(directory) / "cases.json"
            manifest.write_text(json.dumps({"cases": [dict(count=96, calls=2)]}))
            with path.open("w", newline="") as target:
                fields = ["count", "mode", "trial", "repetitions", "cpu",
                          "ns", "core_cycles", "elements_per_core_cycle"]
                writer = csv.DictWriter(target, fieldnames=fields)
                writer.writeheader()
                for i, mode in enumerate(modes):
                    for trial in range(3):
                        if (mode, trial) == omit:
                            continue
                        writer.writerow(dict(count=96, mode=mode, trial=trial,
                                             repetitions=10, cpu=2, ns=600/(i+1),
                                             core_cycles=192, elements_per_core_cycle=0.5))
            result = io.StringIO()
            with contextlib.redirect_stdout(result):
                summarize(path, manifest)
            return result.getvalue()

    def test_all_candidates_have_throughput_and_baseline_comparisons(self):
        result = self.run_summary()
        for mode in MODES:
            self.assertIn(mode, result)
        self.assertIn("9.000", result)
        self.assertIn("Speedup / vector40", result)
        # vector24c6 median 100ns versus vector40 median 150ns.
        row = next(line for line in result.splitlines()
                   if line.startswith("| 96 | vector24c6 |"))
        self.assertIn("1.50x", row)
        self.assertIn("6.00x", row)

    def test_missing_candidate_trial_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(omit=("vector24c6", 1))

    def test_incomplete_candidate_pair_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(modes=MODES[:5])

    def test_missing_scheduling_candidate_trial_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(omit=("vector40_sched", 1))

    def test_incomplete_scheduling_pair_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(modes=MODES[:-1])

    def test_legacy_six_mode_csv(self):
        self.assertIn("vector24c6", self.run_summary(modes=MODES[:6]))

    def test_legacy_three_and_four_mode_csv(self):
        for modes in (MODES[:4], ("scalar", "vector8", "vector40")):
            result = self.run_summary(modes=modes)
            self.assertIn("vector40", result)
            self.assertIn("weighted", result)


if __name__ == "__main__":
    unittest.main()
