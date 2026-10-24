"""Compare the standalone C baseline against the repository's Python C2f.

Only the relevant original class/function AST nodes are loaded, avoiding an
Ultralytics installation while executing its actual forward implementations.
"""
import argparse
import ast
import ctypes as ct
import os
from pathlib import Path
import shlex
import subprocess

import numpy as np
import torch
from torch import nn

ROOT = Path(__file__).resolve().parents[3]
FP = ct.POINTER(ct.c_float)


class Config(ct.Structure):
    _fields_ = [(name, ct.c_int) for name in
                ("cin", "cout", "hidden", "blocks", "shortcut")]


class ConvWeights(ct.Structure):
    _fields_ = [("weight", FP), ("bias", FP)]


class BottleneckWeights(ct.Structure):
    _fields_ = [("cv1", ConvWeights), ("cv2", ConvWeights)]


class Weights(ct.Structure):
    _fields_ = [("cv1", ConvWeights), ("cv2", ConvWeights),
                ("bottlenecks", ct.POINTER(BottleneckWeights))]


def python_classes():
    namespace = {"torch": torch, "nn": nn}
    folder = ROOT / "computation reference/ultralytics/nn/modules"
    for filename, names in [("conv.py", {"autopad", "Conv"}),
                            ("block.py", {"Bottleneck", "C2f"})]:
        source = ast.parse((folder / filename).read_text())
        nodes = [node for node in source.body
                 if isinstance(node, (ast.ClassDef, ast.FunctionDef))
                 and node.name in names]
        assert {node.name for node in nodes} == names
        exec(compile(ast.Module(body=nodes, type_ignores=[]),
                     str(folder / filename), "exec"), namespace)
    return namespace["Conv"], namespace["C2f"]


def pointer(array):
    return array.ctypes.data_as(FP)


def build_library():
    build = ROOT / "build/c2f"
    build.mkdir(parents=True, exist_ok=True)
    library = build / "libc2f.so"
    command = shlex.split(os.environ.get("CC", "cc"))
    command += shlex.split(os.environ.get(
        "CFLAGS", "-O2 -std=c11 -Wall -Wextra -Wpedantic"))
    command += ["-shared", "-fPIC", "-I" + str(ROOT / "csrc/include"),
                str(ROOT / "csrc/layers/c2f.c"), "-lm", "-o", str(library)]
    subprocess.run(command, check=True)
    lib = ct.CDLL(str(library))
    assert hasattr(lib, "c2f_forward_scalar"), "C2f scalar implementation is missing"
    lib.c2f_workspace_floats.argtypes = [ct.POINTER(Config), ct.c_int, ct.c_int]
    lib.c2f_workspace_floats.restype = ct.c_size_t
    lib.c2f_forward_scalar.argtypes = [FP, FP, ct.c_int, ct.c_int, ct.c_int,
                                      ct.POINTER(Config), ct.POINTER(Weights),
                                      FP, ct.c_size_t]
    lib.c2f_forward_scalar.restype = ct.c_int
    return lib


def check_case(lib, Conv, C2f, case, seed, zero_bias=False):
    batch, cin, cout, h, w, blocks, shortcut = case
    torch.manual_seed(seed)
    model = C2f(cin, cout, n=blocks, shortcut=shortcut).eval()
    # Nontrivial BN state catches missing/incorrect folding and bias handling.
    for module in model.modules():
        if isinstance(module, nn.BatchNorm2d):
            module.running_mean.copy_(torch.randn_like(module.running_mean) * .2)
            module.running_var.copy_(torch.rand_like(module.running_var) + .5)
            module.weight.data.uniform_(.7, 1.3)
            module.bias.data.uniform_(-.2, .2)
    x = torch.randn(batch, cin, h, w)
    with torch.inference_mode():
        unfused = model(x)
        for module in model.modules():
            if isinstance(module, Conv):
                module.conv = torch.nn.utils.fusion.fuse_conv_bn_eval(
                    module.conv, module.bn)
                module.forward = module.forward_fuse
        if zero_bias:
            for module in model.modules():
                if isinstance(module, Conv):
                    module.conv.bias.zero_()
        expected = model(x).numpy()
    if not zero_bias:
        np.testing.assert_allclose(expected, unfused.numpy(), atol=1e-4, rtol=1e-4)

    keepalive = []

    def export(module):
        weight = module.conv.weight.detach().numpy().copy()
        bias = module.conv.bias.detach().numpy().copy()
        keepalive.extend([weight, bias])
        return ConvWeights(pointer(weight), None if zero_bias else pointer(bias))

    inner = (BottleneckWeights * blocks)(
        *(BottleneckWeights(export(m.cv1), export(m.cv2)) for m in model.m))
    weights = Weights(export(model.cv1), export(model.cv2), inner)
    config = Config(cin, cout, model.c, blocks, shortcut)
    source = x.numpy().copy()
    source_before = source.copy()
    size = lib.c2f_workspace_floats(ct.byref(config), h, w)
    assert size > 0
    # Guards catch writes past caller-owned output/workspace buffers.
    scratch_storage = np.full(size + 2, 12345, dtype=np.float32)
    scratch = scratch_storage[1:-1]
    storage = np.full(expected.size + 2, 12345, dtype=np.float32)
    output = storage[1:-1].reshape(expected.shape)
    output.fill(np.nan)
    args = (pointer(source), pointer(output), batch, h, w,
            ct.byref(config), ct.byref(weights), pointer(scratch))
    assert lib.c2f_forward_scalar(*args, size - 1) != 0
    assert np.isnan(output).all(), "Invalid workspace must not write output"
    for field, bad in [("cin", 0), ("hidden", 0), ("blocks", -1), ("shortcut", 2)]:
        old = getattr(config, field)
        setattr(config, field, bad)
        assert lib.c2f_workspace_floats(ct.byref(config), h, w) == 0
        assert lib.c2f_forward_scalar(*args, size) != 0
        setattr(config, field, old)
    assert np.isnan(output).all()
    # A different second input and poisoned scratch/output expose stale data.
    max_error = 0.0
    for repeat in range(2):
        if repeat:
            source *= -.5
            source_before = source.copy()
            with torch.inference_mode():
                expected = model(torch.from_numpy(source)).numpy()
        scratch.fill(np.nan)
        output.fill(np.nan)
        assert lib.c2f_forward_scalar(*args, size) == 0
        assert np.isfinite(output).all()
        np.testing.assert_allclose(output, expected, atol=1e-4, rtol=1e-4)
        np.testing.assert_array_equal(source, source_before)
        assert (storage[[0, -1]] == 12345).all()
        assert (scratch_storage[[0, -1]] == 12345).all()
        max_error = max(max_error, float(np.max(np.abs(output - expected))))
    print(f"PASS {case}, null_bias={zero_bias}: "
          f"max_abs={max_error:.3g}", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--yolo", action="store_true", help="Also test all eight real C2f shapes")
    args = parser.parse_args()
    torch.set_num_threads(1)
    Conv, C2f = python_classes()
    lib = build_library()
    # Wrong concat order, parallel instead of sequential bottlenecks, missing
    # SiLU/residual, wrong padding and batch offsets all change these outputs.
    cases = [(1, 3, 6, 5, 7, 1, False), (2, 5, 8, 3, 5, 2, True),
             (2, 3, 7, 1, 1, 2, False), (1, 4, 4, 1, 7, 1, True),
             (1, 3, 6, 7, 1, 0, False), (2, 4, 8, 4, 3, 3, True)]
    if args.yolo:
        cases += [(1, 32, 32, 160, 160, 1, True),
                  (1, 64, 64, 80, 80, 2, True),
                  (1, 128, 128, 40, 40, 2, True),
                  (1, 256, 256, 20, 20, 1, True),
                  (1, 384, 128, 40, 40, 1, False),
                  (1, 192, 64, 80, 80, 1, False),
                  (1, 192, 128, 40, 40, 1, False),
                  (1, 384, 256, 20, 20, 1, False)]
    for index, case in enumerate(cases):
        check_case(lib, Conv, C2f, case, 645 + index)
    check_case(lib, Conv, C2f, cases[1], 900, zero_bias=True)
    print(f"{len(cases) + 1} cases passed; torch={torch.__version__}; synthetic inputs/weights")


if __name__ == "__main__":
    main()
