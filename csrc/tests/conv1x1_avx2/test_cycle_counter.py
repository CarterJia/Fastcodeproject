"""Reporting regressions; hardware coverage runs through bench-layer-c2f on Linux."""
import unittest

from cycle_counter import CounterValue, checked_sample


class CycleReportingTests(unittest.TestCase):
    def test_uses_deltas_for_cumulative_perf_times_and_divides_by_calls(self):
        # IOC_RESET resets cycles, but not cumulative enabled/running time.
        sample = checked_sample(CounterValue(999, 1000, 900),
                                CounterValue(2400, 1600, 1500), 4)
        self.assertEqual(sample, dict(core_cycles_per_call=600.0,
                                     enabled_ns=600, running_ns=600, cycle_repetitions=4))

    def test_rejects_multiplexing_instead_of_scaling_cycles(self):
        with self.assertRaises(RuntimeError):
            checked_sample(CounterValue(0, 1000, 1000), CounterValue(2400, 1600, 1500), 4)

    def test_rejects_zero_unscheduled_or_backwards_samples(self):
        for after in (CounterValue(0, 1600, 1600), CounterValue(10, 1000, 1000),
                      CounterValue(10, 900, 900)):
            with self.subTest(after=tuple(after)):
                with self.assertRaises(RuntimeError):
                    checked_sample(CounterValue(0, 1000, 1000), after, 4)

    def test_rejects_nonpositive_repetitions(self):
        for repetitions in (0, -1):
            with self.assertRaises(ValueError):
                checked_sample(CounterValue(0, 0, 0), CounterValue(100, 10, 10), repetitions)


if __name__ == '__main__':
    unittest.main()
