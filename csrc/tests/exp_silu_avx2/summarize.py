#!/usr/bin/env python3
"""Summarize measured wall/core counters; never infer cycles from a clock rate."""
import csv
import math
import statistics
import sys
from collections import defaultdict

FIELDS = ['function', 'variant', 'count', 'trial', 'repetitions', 'wall_ns',
          'core_cycles', 'enabled_ns', 'running_ns', 'checksum']


def positive_float(value):
    number = float(value)
    if not math.isfinite(number) or number <= 0:
        raise ValueError('expected positive finite measurement')
    return number


def summarize(source, destination):
    reader = csv.DictReader(source)
    if reader.fieldnames != FIELDS:
        raise ValueError('unexpected CSV schema')
    groups = defaultdict(list)
    seen = set()
    for r in reader:
        if None in r or any(value is None for value in r.values()):
            raise ValueError('malformed CSV row')
        n, reps, trial = int(r['count']), int(r['repetitions']), int(r['trial'])
        if n <= 0 or reps <= 0 or trial < 0:
            raise ValueError('invalid count/repetitions/trial')
        if r['function'] not in ('exp', 'silu') or not r['variant']:
            raise ValueError('invalid kernel identity')
        key = r['function'], r['variant'], n
        if (key, trial) in seen:
            raise ValueError('duplicate trial')
        seen.add((key, trial))
        wall = positive_float(r['wall_ns']) / (n * reps)
        if not math.isfinite(float(r['checksum'])):
            raise ValueError('nonfinite checksum')
        counters = r['core_cycles'], r['enabled_ns'], r['running_ns']
        if all(value == '' for value in counters):
            cycles = None
        elif any(value == '' for value in counters):
            raise ValueError('partial counter record')
        else:
            c, enabled, running = (int(value) for value in counters)
            if min(c, enabled, running) <= 0 or running != enabled:
                raise ValueError('unscheduled or multiplexed core-cycle sample')
            cycles = c / (n * reps)
        groups[key].append((wall, cycles))
    if not groups:
        raise ValueError('no measurement rows')
    writer = csv.writer(destination)
    writer.writerow(['function', 'variant', 'count', 'trials', 'ns_per_element',
                     'cycles_per_element', 'outputs_per_cycle'])
    for (function, variant, n), values in sorted(groups.items()):
        have = [cycles is not None for _, cycles in values]
        if any(have) and not all(have):
            raise ValueError('mixed counter availability in one measurement group')
        wall = statistics.median(value[0] for value in values)
        cycles = statistics.median(value[1] for value in values) if all(have) else None
        writer.writerow([function, variant, n, len(values), format(wall, '.9g'),
                         format(cycles, '.9g') if cycles is not None else '',
                         format(1 / cycles, '.9g') if cycles is not None else ''])


if __name__ == '__main__':
    try:
        if len(sys.argv) > 2:
            raise ValueError('usage: summarize.py [raw.csv]')
        if len(sys.argv) == 2:
            with open(sys.argv[1], newline='') as source:
                summarize(source, sys.stdout)
        else:
            summarize(sys.stdin, sys.stdout)
    except (ValueError, OSError, csv.Error) as error:
        print('summary failed: {}'.format(error), file=sys.stderr)
        sys.exit(1)
