"""Validate summaries for the scalar reference and default SiLU kernel."""
import contextlib
import csv
import io
import json
import tempfile
import unittest
from pathlib import Path

from summarize import summarize

MODES = ("scalar", "vector40")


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

    def test_default_kernel_throughput_and_scalar_speedup(self):
        result = self.run_summary()
        row = next(line for line in result.splitlines()
                   if line.startswith("| 96 | vector40 |"))
        self.assertIn("9.000", row)
        self.assertIn("2.00x", row)
        self.assertIn("weighted", result)

    def test_missing_trial_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(omit=("vector40", 1))

    def test_missing_kernel_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(modes=("scalar",))

    def test_removed_experiment_is_rejected(self):
        with self.assertRaises(ValueError):
            self.run_summary(modes=("scalar", "vector40", "vector40_sched"))


if __name__ == "__main__":
    unittest.main()
