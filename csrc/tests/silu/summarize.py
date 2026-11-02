#!/usr/bin/env python3
"""Summarize raw SiLU benchmark CSV using per-mode batch medians."""
import csv
import math
import statistics
import sys
from collections import defaultdict


def summarize(path):
    groups = defaultdict(dict)
    cpus = set()
    with open(path, newline="") as source:
        for row in csv.DictReader(source):
            n, mode, trial = int(row["count"]), row["mode"], int(row["trial"])
            if mode not in ("scalar", "vector8", "vector40"):
                raise ValueError("unknown mode: " + mode)
            key = (n, mode)
            if trial in groups[key]:
                raise ValueError("duplicate trial for " + str(key))
            for field in ("ns", "core_cycles", "elements_per_core_cycle"):
                value = float(row[field])
                if not math.isfinite(value) or value <= 0:
                    raise ValueError("invalid " + field)
            if int(row["repetitions"]) < 1:
                raise ValueError("invalid repetition count")
            groups[key][trial] = row
            cpus.add(int(row["cpu"]))
    if not groups or len(cpus) != 1:
        raise ValueError("expected nonempty results from one pinned CPU")
    print("| Elements | Scalar ns | Vec8 ns | Vec40 ns | Vec40 speedup / scalar | Vec40 speedup / Vec8 | Vec40 elements/cycle | Vec40 equivalent FLOPs/cycle (min-max) | % division bound |")
    print("|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    for n in sorted(set(key[0] for key in groups)):
        batches = [groups[n, mode] for mode in ("scalar", "vector8", "vector40")]
        if not batches[0] or any(set(b) != set(batches[0]) for b in batches):
            raise ValueError("missing or mismatched trials for count " + str(n))
        times = [statistics.median(float(row["ns"]) for row in b.values()) for b in batches]
        epc = [float(row["elements_per_core_cycle"]) for row in batches[2].values()]
        flops = [18.0 * value for value in epc]
        med = statistics.median(flops)
        print("| {} | {:.2f} | {:.2f} | {:.2f} | {:.2f}x | {:.2f}x | {:.4f} | {:.3f} ({:.3f}-{:.3f}) | {:.1f}% |".format(
            n, *times, times[0]/times[2], times[1]/times[2], statistics.median(epc),
            med, min(flops), max(flops), 100.0*med/14.4))
    print("\nPinned logical CPU: {}. Speedups use median wall times; ranges are batch min-max.".format(next(iter(cpus))))
    print("Equivalent FLOPs use the common 18-FLOP/element vector-algorithm count, not retired-operation measurements. Scalar expf and scalar tails execute a different instruction mix.")
    print("14.4 FLOPs/core-cycle is the Agner Fog Broadwell division-throughput bound, not a measured target-machine ceiling. Allocation and correctness checks are excluded; calls, range checks, input reloads, output stores, and tails are included.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: summarize.py RESULTS.csv")
    try:
        summarize(sys.argv[1])
    except (ValueError, KeyError, OSError) as error:
        sys.exit("Invalid benchmark results: " + str(error))
