#!/usr/bin/env python3
"""Build/validate/measure on ece006. Allocation and packing are never timed."""
import argparse
import csv
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import platform
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
WORKLOADS = ROOT / "computation reference/YOLOv8n-CONV-WORKLOADS.csv"


def cases_for(suite):
    if suite == "reduction":
        return [dict(case=f"k{ci}", n=1, ci=ci, co=4, h=1, w=24,
                     layers=["synthetic full-tile reduction sweep"])
                for ci in range(32, 513, 32)]
    cases = {}
    with WORKLOADS.open() as f:
        for row in csv.DictReader(f):
            if (row["kernel_height"], row["kernel_width"]) != ("1", "1"):
                continue
            assert tuple(row[k] for k in ("stride", "padding", "groups", "dilation")) == ("1", "0", "1", "1")
            key = tuple(int(row[k]) for k in ("batch", "input_channels", "output_channels", "input_height", "input_width"))
            if key not in cases:
                cases[key] = dict(case=f"yolo{len(cases):02d}", **dict(zip(("n", "ci", "co", "h", "w"), key)), layers=[])
            cases[key]["layers"].append(f"{row['top_module']}.{row['operation']}")
    return list(cases.values())


def capture(command):
    try:
        return subprocess.run(command, universal_newlines=True, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, timeout=15).stdout.strip()
    except (OSError, subprocess.TimeoutExpired) as exc:
        return str(exc)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--suite", choices=("yolo", "reduction"), default="yolo")
    p.add_argument("--cpu", type=int, default=-1, help="logical CPU to pin; default first allowed")
    p.add_argument("--trials", type=int, default=7)
    p.add_argument("--min-ms", type=int, default=30, help="calibrated duration per sample")
    p.add_argument("--cc", default="gcc")
    p.add_argument("--output", type=Path)
    p.add_argument("--prepare-only", action="store_true", help="only generate manifests/metadata")
    p.add_argument("--no-plot", action="store_true")
    args = p.parse_args()
    if not 1 <= args.trials <= 100 or not 1 <= args.min_ms <= 10000:
        p.error("trials must be 1..100 and min-ms 1..10000")
    if not args.prepare_only and (sys.platform != "linux" or platform.machine() not in ("x86_64", "amd64")):
        p.error("benchmark must run on Linux x86-64 (ece006); --prepare-only works elsewhere")
    stamp = dt.datetime.now(dt.timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
    out = (args.output or ROOT / "artifacts/conv1x1-performance" / f"{stamp}-{args.suite}").resolve()
    out.mkdir(parents=True, exist_ok=True)
    if (out / "raw.csv").exists():
        p.error("output already contains raw.csv; choose a new output directory")
    cases = cases_for(args.suite)
    (out / "cases.json").write_text(json.dumps(cases, indent=2) + "\n")
    (out / "cases.txt").write_text("".join(
        "{case} {n} {ci} {co} {h} {w}\n".format(**c) for c in cases))
    flags = "-O3 -std=c11 -Wall -Wextra -Wpedantic"
    arch = "-march=broadwell -mtune=broadwell"
    meta = dict(timestamp_utc=stamp, suite=args.suite, seed=645,
                data="deterministic synthetic FP32; shared input/weights for both modes",
                semantics="dense 1x1 stride=1 pad=0; no bias/BN/SiLU/residual",
                packing="whole input once, outside warmup/calibration/timed batches",
                timed="full-map compute including initialization, tails, stores, loop/call overhead",
                counter="per-thread PERF_COUNT_HW_CPU_CYCLES, user only; reject multiplexing",
                timestamps="LFENCE/RDTSCP/LFENCE intrinsics; TSC ticks separately recorded",
                baseline="scalar C NCHW, vectorization and FP contraction disabled; not PyTorch",
                peak_flops_per_core_cycle=32, cache="warm reused buffers; no cache flush",
                trials=args.trials, target_sample_ms=args.min_ms, requested_cpu=args.cpu,
                platform=platform.platform(), hostname=platform.node(), machine=platform.machine(),
                compiler=capture([args.cc, "--version"]), cflags=flags, arch_flags=arch,
                git_commit=capture(["git", "-C", str(ROOT), "rev-parse", "HEAD"]),
                git_status=capture(["git", "-C", str(ROOT), "status", "--short"]),
                sources={f.name: hashlib.sha256(f.read_bytes()).hexdigest()
                         for f in HERE.iterdir() if f.suffix in (".c", ".h", ".py") or f.name == "Makefile"},
                workloads_sha256=hashlib.sha256(WORKLOADS.read_bytes()).hexdigest(),
                prepared_only=args.prepare_only)
    if sys.platform == "linux":
        meta["lscpu"] = capture(["lscpu"])
        meta["topology"] = capture(["lscpu", "-e=CPU,NODE,SOCKET,CORE,ONLINE"])
        for name, path in [("perf_event_paranoid", "/proc/sys/kernel/perf_event_paranoid"),
                           ("cpuinfo", "/proc/cpuinfo")]:
            try:
                meta[name] = Path(path).read_text()
            except OSError as exc:
                meta[name] = str(exc)
        meta["allowed_cpus"] = sorted(os.sched_getaffinity(0))
    (out / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(f"{len(cases)} shapes; output: {out}", flush=True)
    if args.prepare_only:
        return
    build = ROOT / "build/conv1x1-packed"
    command = ["make", "-B", "all", "asm", f"CC={args.cc}", f"CFLAGS={flags}",
               f"ARCH={arch}", f"BUILD={os.path.relpath(build, HERE)}"]
    with (out / "build.log").open("w") as log:
        subprocess.run(command, cwd=HERE, stdout=log, stderr=subprocess.STDOUT, check=True)
        subprocess.run([str(build / "test")], stdout=log, stderr=subprocess.STDOUT, check=True)
    (out / "conv1x1.s").write_bytes((build / "conv1x1.s").read_bytes())
    command = [str(build / "bench"), str(out / "cases.txt"), str(args.trials),
               str(args.min_ms), str(args.cpu)]
    meta["benchmark_command"] = command
    with (out / "raw.csv").open("w") as raw, (out / "benchmark.log").open("w") as log:
        result = subprocess.run(command, stdout=raw, stderr=log)
    meta["benchmark_exit_code"] = result.returncode
    (out / "metadata.json").write_text(json.dumps(meta, indent=2) + "\n")
    if result.returncode:
        print((out / "benchmark.log").read_text(), file=sys.stderr)
        raise SystemExit(result.returncode)
    print(f"Measured results saved: {out / 'raw.csv'}", flush=True)
    if not args.no_plot:
        subprocess.run([sys.executable, str(HERE / "plot.py"), str(out)], check=True)


if __name__ == "__main__":
    main()
