#!/usr/bin/env python3
"""Summarize raw SiLU benchmark CSV using per-mode batch medians."""
import csv
import math
import json
import statistics
import sys
from collections import defaultdict

MODES = ("scalar", "vector8", "staged40", "vector40", "vector32c3", "vector24c6", "vector40_mask", "vector40_sched")


def summarize(path, manifest=None):
    groups = defaultdict(dict)
    cpus = set()
    with open(path, newline="") as source:
        for row in csv.DictReader(source):
            n, mode, trial = int(row["count"]), row["mode"], int(row["trial"])
            if mode not in MODES:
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
    # Accept legacy three/four-mode runs, but require both experimental
    # candidates when either is present so comparisons cannot silently omit one.
    present = {key[1] for key in groups}
    required = {"scalar", "vector8", "vector40"}
    if present & {"vector32c3", "vector24c6"}:
        required.update(MODES[:6])
    if present & {"vector40_mask", "vector40_sched"}:
        required.update(("vector40_mask", "vector40_sched"))
    if not required <= present:
        raise ValueError("missing implementation modes: " + str(sorted(required-present)))
    modes = tuple(mode for mode in MODES if mode in present)
    weights = None
    if manifest:
        with open(manifest) as source:
            cases = json.load(source)["cases"]
        weights = {}
        for case in cases:
            count, calls = int(case["count"]), int(case["calls"])
            if count <= 0 or calls <= 0 or count in weights:
                raise ValueError("invalid or duplicate weighted case")
            weights[count] = calls
        if set(weights) != set(key[0] for key in groups):
            raise ValueError("manifest element counts do not match measurements")
    weighted_ns = dict((mode, 0.0) for mode in modes)
    print("| Elements | Mode | Median ns | Speedup / scalar | Speedup / vector40 | Equivalent FLOPs/cycle (min-max) | % division bound |")
    print("|---:|---|---:|---:|---:|---:|---:|")
    for n in sorted(set(key[0] for key in groups)):
        batches = {mode: groups.get((n, mode), {}) for mode in modes}
        trials = set(batches["scalar"])
        if not trials or any(set(batch) != trials for batch in batches.values()):
            raise ValueError("missing or mismatched trials for count " + str(n))
        times = {mode: statistics.median(float(row["ns"]) for row in batch.values())
                 for mode, batch in batches.items()}
        for mode in modes:
            flops = [18.0 * float(row["elements_per_core_cycle"])
                     for row in batches[mode].values()]
            med = statistics.median(flops)
            weighted_ns[mode] += (weights[n] if weights else 1) * times[mode]
            print("| {} | {} | {:.2f} | {:.2f}x | {:.2f}x | {:.3f} ({:.3f}-{:.3f}) | {:.1f}% |".format(
                n, mode, times[mode], times["scalar"]/times[mode],
                times["vector40"]/times[mode], med, min(flops), max(flops), 100.0*med/14.4))
    if weights is not None:
        print("\nSum of isolated per-size median times, weighted by {} SiLU calls:".format(sum(weights.values())))
        print("\n| Mode | Weighted time (ms) | Speedup / scalar | Speedup / vector40 |")
        print("|---|---:|---:|---:|")
        for mode in modes:
            print("| {} | {:.4f} | {:.2f}x | {:.2f}x |".format(
                mode, weighted_ns[mode]/1e6, weighted_ns["scalar"]/weighted_ns[mode],
                weighted_ns["vector40"]/weighted_ns[mode]))
        print("\nThis estimates the sum of isolated warmed SiLU calls, not end-to-end model inference or an integrated network trace.")
    print("\nPinned logical CPU: {}. Speedups use median wall times; ranges are batch min-max.".format(next(iter(cpus))))
    print("Equivalent FLOPs use the common 18-FLOP/element vector-algorithm count, not retired-operation measurements. Scalar expf and scalar tails execute a different instruction mix.")
    print("14.4 FLOPs/core-cycle is the Agner Fog Broadwell division-throughput bound, not a measured target-machine ceiling. Allocation and correctness checks are excluded; calls, range checks, input reloads, output stores, and tails are included.")


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        sys.exit("usage: summarize.py RESULTS.csv [CASES.json]")
    try:
        summarize(sys.argv[1], sys.argv[2] if len(sys.argv) == 3 else None)
    except (ValueError, KeyError, OSError) as error:
        sys.exit("Invalid benchmark results: " + str(error))
