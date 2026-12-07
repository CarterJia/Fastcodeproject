"""Run on ECE006 with python3 -m benchmarks.opencv.benchmark --threads N."""

import argparse
import csv
import ctypes
import json
import os
import socket
import statistics
import subprocess
from pathlib import Path


def main():
    host = socket.gethostname().split(".")[0].lower()
    if host != "ece006":
        raise RuntimeError("The 32-FLOP per-core peak in this benchmark is for ECE006")
    cores = {}
    for cpu in sorted(os.sched_getaffinity(0)):
        topology = Path(f"/sys/devices/system/cpu/cpu{cpu}/topology")
        key = tuple(int((topology / field).read_text()) for field in ("physical_package_id", "core_id"))
        cores.setdefault(key, cpu)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--threads", type=int, default=len(cores),
                        help="physical cores to use (default: all available, filling one socket first)")
    threads = parser.parse_args().threads
    if not 1 <= threads <= len(cores):
        parser.error(f"--threads must be between 1 and {len(cores)}")
    cpus = [cores[key] for key in sorted(cores)[:threads]]
    os.sched_setaffinity(0, cpus)
    root = Path(__file__).resolve().parents[2]
    output = root / "artifacts/opencv-seeded" / f"{threads}-threads"
    output.mkdir(parents=True, exist_ok=True)

    lib = output / "cycles.so"
    subprocess.run(["cc", "-O2", "-shared", "-fPIC", "-I",
                    str(root / "csrc/tests/conv1x1_packed"),
                    str(Path(__file__).with_name("cycles.c")), "-o", str(lib)], check=True)
    counter = ctypes.CDLL(str(lib))
    counter.open_counter.restype = ctypes.c_int
    counter.start_counter.argtypes = [ctypes.c_int]
    counter.start_counter.restype = None
    counter.stop_counter.argtypes = [ctypes.c_int]
    counter.stop_counter.restype = ctypes.c_uint64
    counter.read_ticks.restype = ctypes.c_uint64
    samples = []
    fd = counter.open_counter()
    try:
        import cv2
        from .network import prepare_network

        cv2.setNumThreads(threads)
        cv2.ocl.setUseOpenCL(False)
        net, blob, details = prepare_network(root, output, seed=645)
        for _ in range(20):
            net.setInput(blob)
            net.forward()
        flops = details["useful_flops_per_forward"]
        for trial in range(1, 101):
            net.setInput(blob)
            counter.start_counter(fd)
            start = counter.read_ticks()
            prediction = net.forward()
            ticks = counter.read_ticks() - start
            cycles = counter.stop_counter(fd)
            samples.append(dict(trial=trial, user_core_cycles=cycles, reference_ticks=ticks,
                                useful_flops_per_reference_tick=flops/ticks,
                                useful_flops_per_cycle=flops/cycles,
                                peak_percent=100*flops/(32*cycles)))
            del prediction
    finally:
        os.close(fd)

    with (output / "samples.csv").open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=samples[0].keys())
        writer.writeheader()
        writer.writerows(samples)
    metrics = {key: statistics.median(row[key] for row in samples) for key in samples[0]
               if key != "trial"}
    details.update(host=host, cpus=cpus, opencv=cv2.__version__, threads=cv2.getNumThreads(),
                   backend="OpenCV DNN, CPU FP32", warmups=20, trials=len(samples),
                   peak_fp32_flops_per_core_cycle=32, median=metrics,
                   user_core_cycles="Sum over the calling thread and its workers",
                   reference_ticks="Elapsed invariant TSC ticks for the forward pass",
                   measured="OpenCV Net.forward including box decoding and returned output",
                   counted="Learned convolution FLOPs only, two per multiply-accumulate")
    summary = json.dumps(details, indent=2)
    (output / "summary.json").write_text(summary + "\n")
    print(summary)


if __name__ == "__main__":
    main()
