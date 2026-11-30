import unittest

from layer_diagnostics import sample_spread, batch_timing


class LayerDiagnosticsTests(unittest.TestCase):
    def test_reports_median_and_full_trial_range(self):
        self.assertEqual(sample_spread([2.0, 1.0, 3.0]),
                         dict(median=2.0, minimum=1.0, maximum=3.0, relative_range=1.0))

    def test_batch_times_are_paired_and_normalized_by_call_count(self):
        result = batch_timing(10000000, 4000000, 10)
        self.assertEqual(result['batch_wall_seconds_per_call'], 0.001)
        self.assertEqual(result['batch_thread_cpu_seconds_per_call'], 0.0004)
        self.assertEqual(result['batch_thread_cpu_fraction'], 0.4)

    def test_rejects_invalid_measurements(self):
        for samples in ([], [0], [-1], [float('nan')], [float('inf')]):
            with self.assertRaises(ValueError):
                sample_spread(samples)
        for values in ((0, 1, 1), (1, 0, 1), (1, 1, 0)):
            with self.assertRaises(ValueError):
                batch_timing(*values)


if __name__ == '__main__':
    unittest.main()
