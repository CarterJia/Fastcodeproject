import csv
import io
import pathlib
import subprocess
import sys
import unittest

HERE = pathlib.Path(__file__).resolve().parent
FIELDS = ['function', 'variant', 'count', 'trial', 'repetitions', 'wall_ns',
          'core_cycles', 'enabled_ns', 'running_ns', 'checksum']


def run_summary(rows, fields=FIELDS):
    data = io.StringIO()
    writer = csv.DictWriter(data, fieldnames=fields)
    writer.writeheader()
    writer.writerows(rows)
    return subprocess.run([sys.executable, str(HERE / 'summarize.py')],
                          input=data.getvalue(), universal_newlines=True,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE)


def row(trial=0, wall=400, cycles='200'):
    return dict(zip(FIELDS, ['silu', 'u5', '40', str(trial), '2', str(wall),
                            cycles, '1000' if cycles else '',
                            '1000' if cycles else '', '1.25']))


class SummaryTests(unittest.TestCase):
    def test_known_medians_and_real_cycles(self):
        result = run_summary([row(0, 400), row(1, 800, '400'), row(2, 600, '300')])
        self.assertEqual(result.returncode, 0, result.stderr)
        out = list(csv.DictReader(io.StringIO(result.stdout)))[0]
        self.assertAlmostEqual(float(out['ns_per_element']), 7.5)
        self.assertAlmostEqual(float(out['cycles_per_element']), 3.75)
        self.assertAlmostEqual(float(out['outputs_per_cycle']), 1 / 3.75)
        self.assertEqual(out['trials'], '3')

    def test_wall_only_has_no_invented_cycles(self):
        result = run_summary([row(cycles='')])
        self.assertEqual(result.returncode, 0, result.stderr)
        out = list(csv.DictReader(io.StringIO(result.stdout)))[0]
        self.assertEqual(out['cycles_per_element'], '')
        self.assertEqual(out['outputs_per_cycle'], '')

    def test_reject_invalid_counts_and_times(self):
        for field, bad in [('count', '0'), ('repetitions', '-1'),
                           ('wall_ns', 'nan'), ('wall_ns', '0'),
                           ('checksum', 'inf'), ('trial', '-1')]:
            with self.subTest(field=field, bad=bad):
                r = row(); r[field] = bad
                self.assertNotEqual(run_summary([r]).returncode, 0)

    def test_reject_partial_or_unscheduled_counters(self):
        for field, bad in [('running_ns', '999'), ('running_ns', '0'),
                           ('enabled_ns', ''), ('core_cycles', '0')]:
            with self.subTest(field=field):
                r = row(); r[field] = bad
                self.assertNotEqual(run_summary([r]).returncode, 0)

    def test_reject_mixed_counter_availability_and_duplicate_trials(self):
        self.assertNotEqual(run_summary([row(0), row(1, cycles='')]).returncode, 0)
        self.assertNotEqual(run_summary([row(0), row(0)]).returncode, 0)

    def test_reject_missing_schema(self):
        self.assertNotEqual(run_summary([], FIELDS[:-1]).returncode, 0)


class RunnerTests(unittest.TestCase):
    def test_invalid_mode(self):
        result = subprocess.run(['bash', str(HERE / 'run.sh'), 'not-a-mode'],
                                universal_newlines=True,
                                stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        self.assertEqual(result.returncode, 2)

    @unittest.skipIf(sys.platform == 'linux' and __import__('platform').machine() == 'x86_64',
                     'Native platform should run the real native tests instead.')
    def test_native_mode_refuses_other_platforms(self):
        result = subprocess.run(['bash', str(HERE / 'run.sh'), 'check'],
                                universal_newlines=True,
                                stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        self.assertEqual(result.returncode, 77)
        self.assertIn('Linux x86-64', result.stderr)


if __name__ == '__main__':
    unittest.main()
