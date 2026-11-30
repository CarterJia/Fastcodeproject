"""Tests for counter semantics and result aggregation, without plotting hardware data."""
import unittest
from unittest.mock import patch
import subprocess
import sys
import csv
import json
from pathlib import Path
import tempfile
from plot import summarize
from plot import main as plot_main
from run import capture


class RunnerCompatibilityTests(unittest.TestCase):
    def test_capture_works_with_python36_popen_interface(self):
        real_popen = subprocess.Popen

        def legacy_popen(*args, **kwargs):
            if "text" in kwargs:
                raise TypeError("__init__() got an unexpected keyword argument 'text'")
            return real_popen(*args, **kwargs)

        # Exercise a real child process while rejecting the newer Popen keyword.
        with patch("subprocess.Popen", side_effect=legacy_popen):
            self.assertEqual(capture([sys.executable, "-c", "print('compatible')"]), "compatible")


class SummaryTests(unittest.TestCase):
    def row(self, cycles, flops=1920, ns=100):
        return dict(case="tile", mode="packed_avx2", core_cycles=str(cycles),
                    useful_flops=str(flops), flops_per_core_cycle=str(flops / cycles), ns=str(ns))

    def test_uses_core_cycles_not_tsc_ticks(self):
        rows = [self.row(120), self.row(60), self.row(80)]
        for row in rows:
            row["tsc_ticks"] = "100000"
        result = summarize(rows)[0]
        self.assertEqual(result["median_flops_per_core_cycle"], 24)
        self.assertEqual(result["min_flops_per_core_cycle"], 16)
        self.assertEqual(result["max_flops_per_core_cycle"], 32)
        self.assertEqual(result["peak_fraction"], .75)

    def test_rejects_zero_core_cycles(self):
        row = self.row(1)
        row["core_cycles"] = "0"
        with self.assertRaises(ValueError):
            summarize([row])

    def test_rejects_inconsistent_reported_rate(self):
        row = self.row(80)
        row["flops_per_core_cycle"] = "100"
        with self.assertRaises(ValueError):
            summarize([row])


class PlotCompatibilityTests(unittest.TestCase):
    def test_renders_with_matplotlib33_public_interfaces(self):
        try:
            import matplotlib
            matplotlib.use("Agg")
            import matplotlib.pyplot as plt
            from matplotlib.axes import Axes
            from matplotlib.spines import Spines
        except ImportError:
            self.skipTest("matplotlib is optional for non-plotting tests")
        real_subplots, real_ticks = plt.subplots, Axes.set_xticks
        real_spine = Spines.__getitem__

        def legacy_subplots(*args, **kwargs):
            if "layout" in kwargs:
                raise TypeError("Matplotlib 3.3 does not accept layout")
            return real_subplots(*args, **kwargs)

        def legacy_ticks(ax, ticks, *, minor=False):
            return real_ticks(ax, ticks, minor=minor)

        def legacy_spine(spines, key):
            if isinstance(key, (list, tuple)):
                raise TypeError("Matplotlib 3.3 requires one spine name")
            return real_spine(spines, key)

        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            (out / "metadata.json").write_text(json.dumps(dict(prepared_only=False, benchmark_exit_code=0)))
            (out / "cases.json").write_text(json.dumps([dict(case="fixture", n=1, ci=32, co=4, h=1, w=24)]))
            with (out / "raw.csv").open("w") as f:
                fields = ["case", "mode", "core_cycles", "useful_flops", "flops_per_core_cycle", "ns"]
                writer = csv.DictWriter(f, fieldnames=fields)
                writer.writeheader()
                for mode in ("packed_avx2", "scalar_c"):
                    writer.writerow(dict(case="fixture", mode=mode, core_cycles=384,
                                         useful_flops=6144, flops_per_core_cycle=16, ns=200))
            with patch.object(sys, "argv", ["plot.py", str(out)]), \
                    patch.object(plt, "subplots", legacy_subplots), \
                    patch.object(Axes, "set_xticks", legacy_ticks), \
                    patch.object(Spines, "__getitem__", legacy_spine):
                plot_main()
            self.assertGreater((out / "performance.png").stat().st_size, 1000)
            self.assertGreater((out / "performance.svg").stat().st_size, 1000)


if __name__ == "__main__":
    unittest.main()
