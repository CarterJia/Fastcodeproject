"""Aggregate full-Conv results; retain layer identities and tail costs."""
import csv
import math
from pathlib import Path
import statistics
import sys


def main():
    if len(sys.argv) != 2:
        raise SystemExit('Usage: summarize.py raw.csv')
    lines = Path(sys.argv[1]).read_text().splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith('layer,variant,')), None)
    if start is None:
        raise ValueError('No measurement header')
    groups = {}
    for row in csv.DictReader(lines[start:]):
        key = row['layer'], row['variant']
        if row['scope'] != 'full_conv':
            raise ValueError('Unexpected timing scope')
        if row['enabled_ns'] != row['running_ns']:
            raise ValueError('Multiplexed measurement')
        if key in groups and any(row[field] != groups[key][0][field]
                                 for field in ('batch', 'cin', 'cout', 'h', 'w', 'useful_flops')):
            raise ValueError('Mixed shapes within group')
        for field in ('core_cycles_per_call', 'ns_per_call', 'flops_per_core_cycle'):
            if not math.isfinite(float(row[field])) or float(row[field]) <= 0:
                raise ValueError('Invalid measurement: ' + field)
        groups.setdefault(key, []).append(row)
    if not groups:
        raise ValueError('No rows')
    print('layer,variant,samples,median_core_cycles,median_ns,median_flops_per_core_cycle,percent_of_32,scalar_output_fraction')
    for (layer, variant), rows in sorted(groups.items()):
        cycles = statistics.median(float(r['core_cycles_per_call']) for r in rows)
        ns = statistics.median(float(r['ns_per_call']) for r in rows)
        flops = float(rows[0]['useful_flops'])
        print('{},{},{},{:.3f},{:.3f},{:.6f},{:.3f},{}'.format(
            layer, variant, len(rows), cycles, ns, flops/cycles, 100*flops/cycles/32,
            rows[0]['scalar_output_fraction']))
    print('# Full Conv includes scalar tails, initialization and stores; not steady-state full-tile throughput.')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, KeyError, OSError) as exc:
        raise SystemExit(str(exc))
