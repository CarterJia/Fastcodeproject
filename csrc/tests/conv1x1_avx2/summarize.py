"""Aggregate full-tile microkernel results by Cin and variant."""
import csv
import math
from pathlib import Path
import statistics
import sys


def main():
    if len(sys.argv) != 2:
        raise SystemExit('Usage: summarize.py raw.csv')
    lines = Path(sys.argv[1]).read_text().splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith('variant,scope,')), None)
    if start is None:
        raise ValueError('No measurement header')
    groups = {}
    for row in csv.DictReader(line for line in lines[start:] if line and not line.startswith('#')):
        key = int(row['cin']), row['variant']
        if row['scope'] != 'microkernel':
            raise ValueError('Unexpected timing scope')
        if row['enabled_ns'] != row['running_ns']:
            raise ValueError('Multiplexed measurement')
        if key in groups and any(row[field] != groups[key][0][field]
                                 for field in ('cin', 'mr', 'nr', 'spatial_stride', 'useful_flops')):
            raise ValueError('Mixed shapes within group')
        for field in ('core_cycles_per_call', 'ns_per_call', 'flops_per_core_cycle'):
            if not math.isfinite(float(row[field])) or float(row[field]) <= 0:
                raise ValueError('Invalid measurement: ' + field)
        groups.setdefault(key, []).append(row)
    if not groups:
        raise ValueError('No rows')
    print('cin,variant,samples,median_core_cycles,median_ns,median_flops_per_core_cycle,percent_of_32')
    for (cin, variant), rows in sorted(groups.items()):
        cycles = statistics.median(float(r['core_cycles_per_call']) for r in rows)
        ns = statistics.median(float(r['ns_per_call']) for r in rows)
        flops = float(rows[0]['useful_flops'])
        print('{},{},{},{:.3f},{:.3f},{:.6f},{:.3f}'.format(
            cin, variant, len(rows), cycles, ns, flops/cycles, 100*flops/cycles/32))
    print('# Microkernel includes initialization, loads, broadcasts, FMA, stores and call/harness overhead; no Conv tails.')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, KeyError, OSError) as exc:
        raise SystemExit(str(exc))
