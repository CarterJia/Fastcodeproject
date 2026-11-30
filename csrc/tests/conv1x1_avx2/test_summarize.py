import contextlib
import csv
import importlib.util
import io
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

spec = importlib.util.spec_from_file_location("tile_summary", Path(__file__).with_name("summarize.py"))
summary = importlib.util.module_from_spec(spec)
spec.loader.exec_module(summary)


class VanillaSummaryTests(unittest.TestCase):
    def test_reports_four_tiles_with_each_tiles_useful_work(self):
        self.check_summary("vanilla", "baseline")

    def test_reports_four_both_packed_tiles_with_compact_input(self):
        self.check_summary("both", "both_packed")

    def check_summary(self, mode, method):
        fields = "layer layout h w model_cout variant method scope trial cin mr nr spatial_stride input_stride output_stride repetitions useful_flops core_cycles_per_call ns_per_call flops_per_core_cycle percent_of_32 enabled_ns running_ns".split()
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "raw.csv"
            with path.open("w", newline="") as handle:
                writer = csv.DictWriter(handle, fieldnames=fields)
                writer.writeheader()
                for mr, nr in ((5,16), (6,16), (10,8), (4,24)):
                    for trial in range(3):
                        flops = 2*mr*nr*32
                        writer.writerow(dict(zip(fields, ["shape", "nchw", 20, 20, 64, f"{mr}x{nr}", method, "microkernel_packing_excluded", trial, 32, mr, nr, 400, nr if mode == "both" else 400, 400, 100, flops, 200+trial, 100, flops/(200+trial), 100*flops/(200+trial)/32, 1000, 1000])))
            output = io.StringIO()
            with patch("sys.argv", ["summarize.py", str(path), mode]), contextlib.redirect_stdout(output):
                summary.main()
            row = next(csv.DictReader(output.getvalue().splitlines()))
            self.assertAlmostEqual(float(row["4x24_flops_per_cycle"]), 2*4*24*32/201, places=3)
            self.assertEqual(float(row["4x24_core_cycles"]), 201)
            self.assertIn("5x16_percent32", row)


if __name__ == "__main__":
    unittest.main()
