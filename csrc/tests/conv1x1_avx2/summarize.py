"""Compare original versus prepacked microkernels; packing excluded (Python 3.6+)."""
import csv
import math
from pathlib import Path
import statistics
import sys


def main():
    if len(sys.argv) != 2:
        raise SystemExit('Usage: summarize.py raw.csv')
    lines = Path(sys.argv[1]).read_text().splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith('variant,method,scope,')), None)
    if start is None:
        raise ValueError('No packing comparison header')
    groups = {}
    scopes = {'baseline': 'microkernel_packing_excluded', 'prepacked': 'microkernel_packing_excluded'}
    for row in csv.DictReader(line for line in lines[start:] if line and not line.startswith('#')):
        method = row['method']
        key = int(row['cin']), row['variant'], method
        if method not in scopes or row['scope'] != scopes[method]:
            raise ValueError('Unexpected timing scope/method')
        mr, nr, cin = int(row['mr']), int(row['nr']), int(row['cin'])
        if mr not in (5, 6) or nr != 16 or cin <= 0 or row['variant'] != '{}x16'.format(mr):
            raise ValueError('Unexpected tile shape')
        if int(row['spatial_stride']) != 16 or float(row['useful_flops']) != 2*mr*nr*cin:
            raise ValueError('Unexpected stride or useful FLOPs')
        if int(row['enabled_ns']) != int(row['running_ns']) or int(row['running_ns']) <= 0:
            raise ValueError('Unavailable/multiplexed measurement')
        for field in ('core_cycles_per_call', 'ns_per_call', 'flops_per_core_cycle'):
            if not math.isfinite(float(row[field])) or float(row[field]) <= 0:
                raise ValueError('Invalid measurement: ' + field)
        if key in groups and any(row[field] != groups[key][0][field]
                                 for field in ('mr', 'nr', 'spatial_stride', 'useful_flops', 'repetitions')):
            raise ValueError('Mixed configurations within group')
        if any(r['trial'] == row['trial'] for r in groups.get(key, [])):
            raise ValueError('Duplicate trial')
        groups.setdefault(key, []).append(row)
    if not groups:
        raise ValueError('No rows')
    medians = {key: statistics.median(float(r['core_cycles_per_call']) for r in rows)
               for key, rows in groups.items()}
    for (cin, variant, method), rows in groups.items():
        other = (cin, variant, 'prepacked' if method == 'baseline' else 'baseline')
        if other not in groups:
            raise ValueError('Missing comparison case')
        if {r['trial'] for r in rows} != {r['trial'] for r in groups[other]}:
            raise ValueError('Unpaired trials')
        for field in ('repetitions', 'useful_flops'):
            if rows[0][field] != groups[other][0][field]:
                raise ValueError('Unmatched baseline/packed configuration')
    print('cin,variant,method,scope,samples,median_core_cycles,median_ns,median_flops_per_core_cycle,percent_of_32,speedup_vs_baseline')
    for (cin, variant, method), rows in sorted(groups.items()):
        cycles = medians[(cin, variant, method)]
        ns = statistics.median(float(r['ns_per_call']) for r in rows)
        flops = float(rows[0]['useful_flops'])
        speedup = medians[(cin, variant, 'baseline')]/cycles
        print('{},{},{},{},{},{:.3f},{:.3f},{:.6f},{:.3f},{:.4f}'.format(
            cin, variant, method, scopes[method], len(rows), cycles, ns,
            flops/cycles, 100*flops/cycles/32, speedup))
    print('# Packing EXCLUDED: weights packed once before timing; speedup=median baseline cycles / median kernel cycles (>1 is faster).')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, KeyError, OSError) as exc:
        raise SystemExit(str(exc))
