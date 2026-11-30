"""Validate SiLU site selection and deduplication independently of timing."""
import csv
import tempfile
import unittest
from pathlib import Path

from run_yolo import collect_cases, WORKLOADS


class YoloCasesTest(unittest.TestCase):
    def test_merge_equal_counts_but_preserve_shapes_and_calls(self):
        fields = ["top_module", "operation", "batch", "output_channels",
                  "output_height", "output_width", "epilogue"]
        rows = [
            ["0", "conv", 1, 16, 10, 10, "folded_BN_bias + SiLU"],
            ["1", "conv", 1, 4, 20, 20, "folded_BN_bias + SiLU"],
            ["2", "conv", 1, 16, 10, 10, "folded_BN_bias + SiLU + residual_add"],
            ["3", "prediction", 1, 80, 10, 10, "bias"],
            ["4", "linear", 1, 80, 10, 10, "bias (no SiLU)"],
        ]
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "workloads.csv"
            with path.open("w", newline="") as target:
                writer = csv.writer(target)
                writer.writerow(fields)
                writer.writerows(rows)
            data = collect_cases(path)
        self.assertEqual(data["total_calls"], 3)
        self.assertEqual(len(data["shapes"]), 2)
        self.assertEqual(len(data["cases"]), 1)
        self.assertEqual(data["cases"][0]["count"], 1600)
        self.assertEqual(data["cases"][0]["calls"], 3)

    def test_project_workload(self):
        data = collect_cases(WORKLOADS)
        self.assertEqual(data["total_calls"], 57)
        self.assertEqual(len(data["shapes"]), 13)
        self.assertEqual(len(data["cases"]), 10)
        self.assertEqual([row["count"] for row in data["cases"]],
                         [25600, 32000, 51200, 102400, 128000, 204800,
                          409600, 512000, 819200, 1638400])
        self.assertEqual(sum(row["calls"] for row in data["cases"]), 57)


if __name__ == "__main__":
    unittest.main()
