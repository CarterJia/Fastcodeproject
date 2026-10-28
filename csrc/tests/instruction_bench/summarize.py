"""Summarize raw rows without converting TSC ticks into core cycles."""
import csv
import math
from pathlib import Path
import statistics
import sys


def summarize(path):
    lines = Path(path).read_text().splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith('case,trial,')), None)
    if start is None:
        raise ValueError('No measurement header found')
    groups = {}
    for row in csv.DictReader(lines[start:]):
        metric = 'tsc_ticks_per_step' if row['core_cycles_per_step'] == 'NA' else 'core_cycles_per_step'
        value = float(row[metric])
        if not math.isfinite(value) or value <= 0:
            raise ValueError('Nonpositive/nonfinite measurement')
        groups.setdefault((row['case'], metric), []).append(value)
    if not groups:
        raise ValueError('No measurement rows')
    print('case,metric,samples,min,median,max')
    for (name, metric), values in sorted(groups.items()):
        print(f'{name},{metric},{len(values)},{min(values):.6f},'
              f'{statistics.median(values):.6f},{max(values):.6f}')
    print('# Pointer/broadcast rows are COMPOSITE dependency-chain costs, not isolated load latency.')
    print('# Only independent_ymm_loads measures a load-throughput workload; reciprocal cycles/step gives loads/cycle.')
    print('# TSC ticks are never converted to core cycles.')


if __name__ == '__main__':
    if len(sys.argv) != 2:
        raise SystemExit('Usage: python3 summarize.py raw.csv')
    try:
        summarize(sys.argv[1])
    except (ValueError, KeyError, OSError) as exc:
        raise SystemExit(str(exc))
