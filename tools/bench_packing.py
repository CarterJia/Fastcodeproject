"""Time both native Conv1x1 paths on real checkpoint activations."""

import argparse
import csv
import ctypes as ct
from functools import partial
import os
from pathlib import Path
from statistics import median
from time import perf_counter_ns

import torch
from ultralytics import YOLO

from validate_native import load_input


PTR = ct.POINTER(ct.c_float)
SIZE = ct.c_size_t


def pointer(tensor):
    return ct.cast(tensor.data_ptr(), PTR)


def elapsed(function, calls):
    start = perf_counter_ns()
    for _ in range(calls):
        function()
    return (perf_counter_ns() - start) / calls


def measure(function):
    function()
    calls = max(3, min(100000, int(20_000_000 / elapsed(function, 3))))
    return elapsed(function, calls) / 1e6


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("library", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("image", type=Path)
    parser.add_argument("--threads", type=int, choices=(1, 2, 4), required=True)
    args = parser.parse_args()
    if os.environ.get("OMP_NUM_THREADS") != str(args.threads):
        parser.error("Set OMP_NUM_THREADS to match --threads and pin the process with taskset")
    torch.set_num_threads(args.threads)
    torch.set_num_interop_threads(1)
    lib = ct.CDLL(str(args.library.resolve()))
    common = [PTR, PTR, PTR, PTR, ct.c_int, ct.c_int, SIZE]
    lib.conv1x1_kernel_f32.argtypes = common + [ct.c_bool]
    lib.conv1x1_packed_kernel_f32.argtypes = common + [PTR, ct.c_bool]
    lib.conv1x1_pack_floats.argtypes = [ct.c_int, SIZE]
    lib.conv1x1_pack_floats.restype = SIZE
    lib.conv1x1_kernel_f32.restype = lib.conv1x1_packed_kernel_f32.restype = None
    model = YOLO("yolov8n.pt").model.cpu().float().eval()
    model.fuse(verbose=False)
    observed = {}
    table = Path("computation reference/YOLOv8n-CONV-WORKLOADS.csv")
    with table.open(newline="") as file:
        workloads = [row for row in csv.DictReader(file) if row["kernel_height"] == "1"]
    for row in workloads:
        key = row["top_module"], row["operation"]
        module = model.model[int(key[0])].get_submodule(key[1])
        module.register_forward_hook(lambda mod, inputs, output, k=key:
                                     observed.__setitem__(k, (inputs[0], output)))
    with torch.inference_mode(), args.output.open("w", newline="") as file:
        model(load_input(args.image))
        if len(observed) != 24:
            raise RuntimeError(f"Expected 24 Conv1x1 sites; got {len(observed)}")
        writer = csv.writer(file)
        writer.writerow(("module", "operation", "cin", "cout", "h", "w", "activation",
                         "threads", "direct_ms", "packed_ms", "speedup"))
        for row in workloads:
            key = row["top_module"], row["operation"]
            x, reference = (a.contiguous() for a in observed[key])
            _, ci, h, w = x.shape
            co = reference.shape[1]
            module = model.model[int(key[0])].get_submodule(key[1])
            conv = module if isinstance(module, torch.nn.Conv2d) else module.conv
            enabled = "SiLU" in row["epilogue"]
            y = torch.empty_like(reference)
            packed = torch.empty(lib.conv1x1_pack_floats(ci, h*w))
            args_c = pointer(x), pointer(y), pointer(conv.weight), pointer(conv.bias), ci, co, h*w
            direct = partial(lib.conv1x1_kernel_f32, *args_c, enabled)
            online = partial(lib.conv1x1_packed_kernel_f32, *args_c, pointer(packed), enabled)
            for function in (direct, online):
                function()
                torch.testing.assert_close(y, reference, atol=5e-4, rtol=5e-4)
            a, b = [], []
            for sample in range(5):
                if sample % 2:
                    b.append(measure(online))
                    a.append(measure(direct))
                else:
                    a.append(measure(direct))
                    b.append(measure(online))
            ma, mb = median(a), median(b)
            writer.writerow((*key, ci, co, h, w, enabled, args.threads, ma, mb, ma/mb))
            print(".".join(key), args.threads, round(ma/mb, 3), flush=True)


if __name__ == "__main__":
    main()
