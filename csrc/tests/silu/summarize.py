#!/usr/bin/env python3
"""Summarize raw SiLU benchmark CSV using per-mode batch medians."""
import csv
import math
import json
import statistics
import sys
from collections import defaultdict


def summarize(path, manifest=None):
    groups = defaultdict(dict)
    cpus = set()
    with open(path, newline="") as source:
        for row in csv.DictReader(source):
            n, mode, trial = int(row["count"]), row["mode"], int(row["trial"])
            if mode not in ("scalar", "vector8", "staged40", "vector40"):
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
    # Accept the previous three-mode CSV as well as the new four-mode run.
    has_staged = any(key[1] == "staged40" for key in groups)
    modes = ("scalar", "vector8", "staged40", "vector40") if has_staged else ("scalar", "vector8", "vector40")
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
    columns = ["Elements", "Scalar ns", "Vec8 ns"]
    if weights is not None:
        columns.insert(1, "SiLU calls")
    if has_staged:
        columns.append("Staged40 ns")
    columns += ["Vec40 ns", "Vec40 speedup / scalar", "Vec40 speedup / Vec8"]
    if has_staged:
        columns.append("Vec40 speedup / staged40")
    columns += ["Vec40 elements/cycle", "Vec40 equivalent FLOPs/cycle (min-max)", "% division bound"]
    print("| " + " | ".join(columns) + " |")
    print("|" + "---:|" * len(columns))
    for n in sorted(set(key[0] for key in groups)):
        batches = [groups[n, mode] for mode in modes]
        if not batches[0] or any(set(b) != set(batches[0]) for b in batches):
            raise ValueError("missing or mismatched trials for count " + str(n))
        times = [statistics.median(float(row["ns"]) for row in b.values()) for b in batches]
        epc = [float(row["elements_per_core_cycle"]) for row in batches[-1].values()]
        flops = [18.0 * value for value in epc]
        med = statistics.median(flops)
        for mode, time in zip(modes, times):
            weighted_ns[mode] += (weights[n] if weights else 1) * time
        cells = [str(n)]
        if weights is not None:
            cells.append(str(weights[n]))
        cells += ["{:.2f}".format(t) for t in times]
        cells += ["{:.2f}x".format(times[0]/times[-1]), "{:.2f}x".format(times[1]/times[-1])]
        if has_staged:
            cells.append("{:.2f}x".format(times[2]/times[-1]))
        cells += ["{:.4f}".format(statistics.median(epc)),
                  "{:.3f} ({:.3f}-{:.3f})".format(med, min(flops), max(flops)),
                  "{:.1f}%".format(100.0*med/14.4)]
        print("| " + " | ".join(cells) + " |")
    if weights is not None:
        print("\nSum of isolated per-size median times, weighted by {} SiLU calls:".format(sum(weights.values())))
        print("\n| Mode | Weighted time (ms) | Speedup / scalar |")
        print("|---|---:|---:|")
        for mode in modes:
            print("| {} | {:.4f} | {:.2f}x |".format(
                mode, weighted_ns[mode]/1e6, weighted_ns["scalar"]/weighted_ns[mode]))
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
