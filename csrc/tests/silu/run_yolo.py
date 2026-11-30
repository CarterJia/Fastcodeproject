#!/usr/bin/env python3
"""Measure SiLU on actual YOLOv8n activation sizes from the project workload."""
import argparse
import csv
import datetime
import hashlib
import json
import os
import platform
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
WORKLOADS = ROOT / "computation reference/YOLOv8n-CONV-WORKLOADS.csv"


def collect_cases(path):
    shapes = defaultdict(list)
    seen = set()
    with Path(path).open(newline="") as source:
        for row in csv.DictReader(source):
            if "SiLU" not in [part.strip() for part in row["epilogue"].split("+")]:
                continue
            shape = tuple(int(row[key]) for key in
                          ("batch", "output_channels", "output_height", "output_width"))
            if any(value <= 0 for value in shape):
                raise ValueError("non-positive SiLU shape")
            site = row["top_module"] + "." + row["operation"]
            if site in seen:
                raise ValueError("duplicate SiLU site: " + site)
            seen.add(site)
            shapes[shape].append(site)
    if not shapes:
        raise ValueError("workload contains no SiLU sites")
    shape_rows = []
    counts = defaultdict(list)
    for shape, sites in sorted(shapes.items()):
        n, c, h, w = shape
        row = dict(n=n, c=c, h=h, w=w, count=n*c*h*w,
                   calls=len(sites), sites=sites)
        shape_rows.append(row)
        counts[row["count"]].append(row)
    shape_rows.sort(key=lambda row: (row["count"], row["c"], row["h"], row["w"]))
    cases = [dict(count=count, calls=sum(row["calls"] for row in rows),
                  shapes=rows) for count, rows in sorted(counts.items())]
    return dict(total_calls=len(seen), shapes=shape_rows, cases=cases,
                source=str(path), source_sha256=hashlib.sha256(Path(path).read_bytes()).hexdigest())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cpu", type=int, default=2)
    parser.add_argument("--trials", type=int, default=7)
    parser.add_argument("--min-ms", type=int, default=30)
    parser.add_argument("--cc", default="gcc")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--prepare-only", action="store_true")
    args = parser.parse_args()
    if not 1 <= args.trials <= 100 or not 1 <= args.min_ms <= 10000:
        parser.error("trials must be 1..100 and min-ms 1..10000")
    if not args.prepare_only and (sys.platform != "linux" or platform.machine() not in ("x86_64", "amd64")):
        parser.error("timing requires Linux x86-64; --prepare-only works on any host")
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
    out = (args.output or ROOT / "artifacts/silu-yolo" / stamp).resolve()
    out.mkdir(parents=True, exist_ok=True)
    if (out / "raw.csv").exists():
        parser.error("output already contains raw.csv; choose a new directory")
    data = collect_cases(WORKLOADS)
    (out / "cases.json").write_text(json.dumps(data, indent=2) + "\n")
    (out / "counts.txt").write_text("".join(str(case["count"]) + "\n" for case in data["cases"]))
    with (out / "shapes.csv").open("w", newline="") as target:
        writer = csv.DictWriter(target, fieldnames=["n", "c", "h", "w", "count", "calls", "sites"])
        writer.writeheader()
        for row in data["shapes"]:
            row = dict(row)
            row["sites"] = ";".join(row["sites"])
            writer.writerow(row)
    meta = dict(suite="YOLOv8n SiLU sites from the project Conv workload",
                kernel_variant="five vectors, original interleaving, one sign-mask load per block",
                timestamp_utc=stamp, total_silu_calls=data["total_calls"],
                unique_shapes=len(data["shapes"]), unique_counts=len(data["cases"]),
                data="shared deterministic synthetic FP32 in [-10,10], not captured activations",
                timing="warm isolated calls; allocation and validation excluded; calls/reloads/stores included",
                core_cycles="Linux perf user-mode CPU_CYCLES; TSC ticks recorded separately",
                trials=args.trials, min_ms=args.min_ms, requested_cpu=args.cpu,
                workload_sha256=data["source_sha256"],
                prepared_only=args.prepare_only, hostname=platform.node(), platform=platform.platform(),
                git_commit=subprocess.check_output(["git", "-C", str(ROOT), "rev-parse", "HEAD"],
                                                   universal_newlines=True).strip())
    (out / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
    print("{} sites, {} shapes, {} element counts; output: {}".format(
        data["total_calls"], len(data["shapes"]), len(data["cases"]), out), flush=True)
    if args.prepare_only:
        return
    build = ROOT / "build/silu"
    command = ["make", "-B", "all", "check", "asm", "CC=" + args.cc,
               "BUILD=" + os.path.relpath(build, HERE),
               "CFLAGS=-O3 -std=c11 -Wall -Wextra -Wpedantic",
               "ARCH=-march=broadwell -mtune=broadwell",
               "SCALAR_FLAGS=-fno-tree-vectorize -ffp-contract=off"]
    with (out / "build.log").open("w") as log:
        result = subprocess.run(command, cwd=str(HERE), stdout=log, stderr=subprocess.STDOUT)
    if result.returncode:
        sys.exit("Build/correctness checks failed; see " + str(out / "build.log"))
    (out / "silu.s").write_bytes((build / "silu.s").read_bytes())
    meta["compiler"] = subprocess.check_output([args.cc, "--version"], universal_newlines=True)
    command = [str(build / "bench"), str(args.cpu), str(args.trials), str(args.min_ms),
               str(out / "counts.txt")]
    meta["benchmark_command"] = command
    with (out / "raw.csv").open("w") as raw, (out / "benchmark.log").open("w") as log:
        result = subprocess.run(command, stdout=raw, stderr=log)
    meta["benchmark_exit_code"] = result.returncode
    (out / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
    if result.returncode:
        sys.exit("Benchmark failed; see " + str(out / "benchmark.log"))
    summary = subprocess.check_output([sys.executable, str(HERE / "summarize.py"),
                                       str(out / "raw.csv"), str(out / "cases.json")],
                                      universal_newlines=True)
    (out / "summary.md").write_text(summary)
    print(summary)
    print("Results: " + str(out / "summary.md"))


if __name__ == "__main__":
    main()
