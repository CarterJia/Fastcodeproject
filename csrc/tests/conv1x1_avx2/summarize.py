"""Compare input/weight packing independently; all preparation excluded (Python 3.6+)."""
import csv
import math
from pathlib import Path
import statistics
import sys


def summarize_both(groups, medians):
    """One row per model shape, two tile columns; no absent-baseline speedup."""
    shapes = {}
    for key, rows in groups.items():
        if key[-1] != 'both_packed':
            raise ValueError('Both-only summary received another method')
        shapes.setdefault(key[:-2], {})[key[-2]] = rows
    print('layers,cin,model_cout,h,w,5x16_core_cycles,5x16_flops_per_cycle,5x16_percent32,6x16_core_cycles,6x16_flops_per_cycle,6x16_percent32')
    for context, tiles in sorted(shapes.items(), key=lambda item: (-item[0][2], -item[0][3], item[0][5], item[0][4])):
        if set(tiles) != {'5x16', '6x16'}:
            raise ValueError('Missing both-packed tile')
        if {r['trial'] for r in tiles['5x16']} != {r['trial'] for r in tiles['6x16']}:
            raise ValueError('Unpaired both-packed trials')
        if tiles['5x16'][0]['repetitions'] != tiles['6x16'][0]['repetitions']:
            raise ValueError('Unmatched both-packed repetitions')
        layer, layout, h, w, co, ci = context
        if layout != 'nchw':
            raise ValueError('Both-only shape suite requires real NCHW output stride')
        metrics = []
        for variant in ('5x16', '6x16'):
            cycles = medians[context+(variant, 'both_packed')]
            fpc = float(tiles[variant][0]['useful_flops'])/cycles
            metrics.extend((cycles, fpc, 100*fpc/32))
        print('{},{},{},{},{},{:.3f},{:.3f},{:.2f},{:.3f},{:.3f},{:.2f}'.format(
            layer, ci, co, h, w, *metrics))
    print('# Both input and weights prepacked; packing excluded; one warm 16-position microkernel tile/call, not full-layer throughput.')


def main():
    if len(sys.argv) not in (2, 3) or (len(sys.argv) == 3 and sys.argv[2] != 'both'):
        raise SystemExit('Usage: summarize.py raw.csv [both]')
    both_only = len(sys.argv) == 3
    lines = Path(sys.argv[1]).read_text().splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith('layer,layout,h,w,model_cout,variant,method,scope,')), None)
    if start is None:
        raise ValueError('No packing comparison header')
    groups = {}
    methods = ('baseline', 'prepacked', 'input_packed', 'both_packed')
    scopes = {m: 'microkernel_packing_excluded' for m in methods}
    for row in csv.DictReader(line for line in lines[start:] if line and not line.startswith('#')):
        method = row['method']
        h, w = int(row['h']), int(row['w'])
        layout = row['layout']
        key = (row['layer'], layout, h, w, int(row['model_cout']), int(row['cin']), row['variant'], method)
        if method not in scopes or row['scope'] != scopes[method]:
            raise ValueError('Unexpected timing scope/method')
        mr, nr, cin = int(row['mr']), int(row['nr']), int(row['cin'])
        if mr not in (5, 6) or nr != 16 or cin <= 0 or row['variant'] != '{}x16'.format(mr):
            raise ValueError('Unexpected tile shape')
        expected_stride = 16 if layout == 'compact' else h*w
        if layout not in ('compact', 'nchw') or h <= 0 or w <= 0 or expected_stride < 16:
            raise ValueError('Unexpected layout or H/W')
        input_stride = 16 if method in ('input_packed', 'both_packed') else expected_stride
        if (int(row['spatial_stride']) != expected_stride or
                int(row['output_stride']) != expected_stride or
                int(row['input_stride']) != input_stride or
                float(row['useful_flops']) != 2*mr*nr*cin):
            raise ValueError('Unexpected input/output stride or useful FLOPs')
        if int(row['enabled_ns']) != int(row['running_ns']) or int(row['running_ns']) <= 0:
            raise ValueError('Unavailable/multiplexed measurement')
        for field in ('core_cycles_per_call', 'ns_per_call', 'flops_per_core_cycle'):
            if not math.isfinite(float(row[field])) or float(row[field]) <= 0:
                raise ValueError('Invalid measurement: ' + field)
        if key in groups and any(row[field] != groups[key][0][field]
                                 for field in ('mr', 'nr', 'spatial_stride', 'input_stride', 'output_stride', 'useful_flops', 'repetitions')):
            raise ValueError('Mixed configurations within group')
        if any(r['trial'] == row['trial'] for r in groups.get(key, [])):
            raise ValueError('Duplicate trial')
        groups.setdefault(key, []).append(row)
    if not groups:
        raise ValueError('No rows')
    medians = {key: statistics.median(float(r['core_cycles_per_call']) for r in rows)
               for key, rows in groups.items()}
    if both_only:
        summarize_both(groups, medians)
        return
    for key, rows in groups.items():
        for method in methods:
            other = key[:-1] + (method,)
            if other not in groups:
                raise ValueError('Missing comparison case')
            if {r['trial'] for r in rows} != {r['trial'] for r in groups[other]}:
                raise ValueError('Unpaired trials')
            for field in ('repetitions', 'useful_flops', 'output_stride'):
                if rows[0][field] != groups[other][0][field]:
                    raise ValueError('Unmatched comparison configuration')
    print('layer,layout,h,w,model_cout,cin,variant,method,scope,input_stride,output_stride,samples,median_core_cycles,median_ns,median_flops_per_core_cycle,percent_of_32,speedup_vs_baseline,input_packing_speedup')
    for key, rows in sorted(groups.items()):
        layer, layout, h, w, model_cout, cin, variant, method = key
        cycles = medians[key]
        ns = statistics.median(float(r['ns_per_call']) for r in rows)
        flops = float(rows[0]['useful_flops'])
        speedup = medians[key[:-1]+('baseline',)]/cycles
        same_weights = 'prepacked' if method in ('prepacked', 'both_packed') else 'baseline'
        input_speedup = medians[key[:-1]+(same_weights,)]/cycles
        print('{},{},{},{},{},{},{},{},{},{},{},{},{:.3f},{:.3f},{:.6f},{:.3f},{:.4f},{:.4f}'.format(
            layer, layout, h, w, model_cout, cin, variant, method, scopes[method],
            rows[0]['input_stride'], rows[0]['output_stride'], len(rows), cycles, ns,
            flops/cycles, 100*flops/cycles/32, speedup, input_speedup))
    print('# One warm 16-position tile (p=0), not full-layer traversal. All packing EXCLUDED; output stride unchanged.')
    print('# input_packing_speedup: input_packed versus baseline; both_packed versus prepacked (same weights). >1 means faster; controls=1.')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, KeyError, OSError) as exc:
        raise SystemExit(str(exc))
