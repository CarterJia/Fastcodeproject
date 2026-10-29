"""Catch fabricated cycle rates and wrong 19-FLOP efficiency conversion."""
import csv
import io
import pathlib
import subprocess
import sys
import unittest

HERE = pathlib.Path(__file__).resolve().parent

class RcpReportTests(unittest.TestCase):
    def report(self, cycles='2', outputs='0.5', variant='rcp_u5'):
        data = ('function,variant,count,trials,ns_per_element,cycles_per_element,outputs_per_cycle\n'
                'silu,{0},256,7,1.2,{1},{2}\n'.format(variant, cycles, outputs))
        return subprocess.run([sys.executable, str(HERE/'report_rcp.py')],
                              input=data, universal_newlines=True,
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    def test_half_output_per_cycle_is_9_5_flops_and_50_percent(self):
        r = self.report()
        self.assertEqual(r.returncode, 0, r.stderr)
        row = list(csv.DictReader(io.StringIO(r.stdout)))[0]
        self.assertEqual(float(row['flops_per_core_cycle']), 9.5)
        self.assertEqual(float(row['percent_of_19']), 50.0)

    def test_wall_only_does_not_fabricate_percent(self):
        r = self.report('', '')
        self.assertEqual(r.returncode, 0, r.stderr)
        row = list(csv.DictReader(io.StringIO(r.stdout)))[0]
        self.assertEqual(row['flops_per_core_cycle'], '')
        self.assertEqual(row['percent_of_19'], '')

    def test_original_div_variant_is_not_given_raw_rcp_flop_count(self):
        r = self.report(variant='u5')
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(list(csv.DictReader(io.StringIO(r.stdout))), [])

    def test_inconsistent_output_rate_rejected(self):
        self.assertNotEqual(self.report('2', '0.75').returncode, 0)

if __name__ == '__main__':
    unittest.main()
