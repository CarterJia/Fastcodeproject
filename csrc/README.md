# C implementation skeleton

All kernels are written in C (C11). Python remains the reference and export
layer. This directory currently provides structure and proposed contracts,
not working kernels or model inference.

## Build

Run from the repository root:

```sh
make
./build/yolov8n --help
make test
make benchmarks
```

`make test` currently reports five skipped suites, not numerical correctness.
The inference executable without `--help` and both benchmark placeholders exit
with an error until implemented. Kernel declarations have no implementations;
calling them will produce a link error until their owners implement them.
Compiler flags can be overridden, for example `make CC=gcc CFLAGS="-O0 -g -std=c11 -Wall -Wextra -Wpedantic"`.
Use a fresh build directory when changing flags, e.g. `make BUILD=build/debug`.

## Responsibilities

- Person 1: `kernels/conv.c`.
- Person 2: `kernels/maxpool.c`, `dfl.c`, `upsample.c`, and `concat.c`.
- Person 3: `kernels/silu.c`, `sigmoid.c`, `residual.c`, and `decode.c`.
- Shared work: model/block scheduling, memory management, export/load format,
  correctness tests, and benchmarks. Assign owners before integration.

`main.c` will load data and invoke `model.c`. The model will call `blocks.c`
and primitive kernels. Mirror the graph in
`../baseline_layer_by_layer/model.py`, including retained skip connections.
Do not include `.c` files; include headers and link compiled objects.

## Proposed data contracts

Use FP32 and contiguous NCHW activations. Callers own buffers; kernel inputs
and outputs do not overlap. Keep allocation and file I/O outside timed regions.
Start with single-thread scalar implementations and separate activation/add
passes, then optimize while preserving numerical checks. Convolution weights
use OIHW. Decode and DFL must agree on the layout documented in `include/kernels.h`.
Other shape-dependent interfaces remain TODO until the team agrees on them.

The Python exporters in `../tools/` are placeholders. Agree on a binary format
and manifest before implementing them; the C loader cannot directly read `.pt`
or assume `.npy` is headerless raw data. Export BN-folded weights and primitive
kernel inputs/outputs. Existing top-level layer dumps alone do not expose all
SiLU, residual, sigmoid, and decode inputs.

## Development sequence

1. Agree on each interface and input/output ownership.
2. Generate independent reference cases, including real intermediate tensors.
3. Implement and test scalar C kernels.
4. Measure actual model shapes, then optimize and recheck numerical errors.
5. Integrate blocks and the full graph; compare end-to-end predictions.

Generated data belongs in `../artifacts/`; build products belong in `../build/`.
Neither directory is tracked. Keep code comments in English.
