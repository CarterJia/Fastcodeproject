import csv
from pathlib import Path
import tempfile
import unittest
from plot_both_full import read_results

class BothPlotScopeTests(unittest.TestCase):
    def fixture(self,path,methods):
        with path.open('w',newline='') as f:
            writer=csv.DictWriter(f,fieldnames=['cin','cout','h','w','method','mr','flops_per_core_cycle'])
            writer.writeheader()
            for method,mr in methods:
                writer.writerow(dict(cin=32,cout=32,h=160,w=160,method=method,mr=mr,flops_per_core_cycle=25))

    def test_accepts_exactly_two_both_scopes_and_pytorch(self):
        with tempfile.TemporaryDirectory() as d:
            path=Path(d)/'data.csv'
            self.fixture(path,[('pytorch',0)]+[(scope,mr) for scope in ('both_full_included','both_prepacked_compute') for mr in (4,5,6,10)])
            self.assertEqual(len(read_results(path)[(32,32,160,160)]),9)

    def test_rejects_input_only_and_incomplete_results(self):
        with tempfile.TemporaryDirectory() as d:
            path=Path(d)/'data.csv'
            for methods in ([('input_full_pack',4)],[('pytorch',0)]):
                self.fixture(path,methods)
                with self.assertRaises(ValueError): read_results(path)
