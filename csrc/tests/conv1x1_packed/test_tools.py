"""Tests for counter semantics and result aggregation, without plotting hardware data."""
import unittest
from plot import summarize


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


if __name__ == "__main__":
    unittest.main()
