# C implementation skeleton

All kernels are written in C (C11). Python remains the reference and export
layer. The C implementation includes convolution, SiLU, a scalar C2f
reference, AVX2 max pooling, and AVX2/FMA SPPF. Full-model inference
and the detection head are still pending.

## Build

Run from the repository root on ECE006 (`ece006.ece.local.cmu.edu`), the Linux AVX2 project machine. The existing
Conv implementation uses x86 intrinsics and does not build natively on ARM Macs:

```sh
make
./build/yolov8n --help
make test
make benchmarks
```

`make test` currently reports five skipped suites, not numerical correctness.
The inference executable without `--help` and both benchmark placeholders exit
with an error until implemented. The residual, sigmoid, and box decoding
declarations still lack standalone implementations.
The root Makefile discovers sources in `layers/` as well as `kernels/`.
SiLU now has a scalar baseline and AVX2/FMA implementation using polynomial
exponential approximation and vector division. Standalone validation commands
and numerical limits are documented in [`tests/silu/`](tests/silu/README.md).
Conv correctness and performance tests have separate, unchanged Makefiles in
[`tests/conv/`](tests/conv/README.md) and
[`tests/conv_microkernel/`](tests/conv_microkernel/README.md).
The portable C2f reference has its own PyTorch comparison tests, including on
ARM Macs: `make -C csrc/tests/c2f test-yolo` from the repository root. See
[`tests/c2f/`](tests/c2f/README.md) for dependencies and the standalone API.
Compiler flags can be overridden, for example `make CC=gcc CFLAGS="-O0 -g -std=c11 -Wall -Wextra -Wpedantic"`.
Use a fresh build directory when changing flags, e.g. `make BUILD=build/debug`.

## Responsibilities and layout

| Owner | Layer types | Implementation locations |
| --- | --- | --- |
| Chris | Conv | Existing `kernels/conv.c` and `include/conv.h`; new `layers/conv_block.c` composition placeholder |
| Carter | C2f, Upsample | `layers/c2f.c`, `layers/upsample.c`; `kernels/residual.c` supports C2f |
| Ray | SPPF, Concat | `layers/sppf.c`, `layers/concat.c`; `kernels/maxpool.c` supports SPPF |
| TBD | Detect | `layers/detect.c`; `kernels/dfl.c`, `sigmoid.c`, and `decode.c` |

`layers/` contains one implementation per layer type, reused throughout the
model. `kernels/` contains reusable primitive computations. Each layer has a
matching header in `include/`; `conv_block.h` is distinct from Chris's existing
`conv.h`. Apart from C2f, max pooling, and SPPF, new layer headers and C files
are placeholders, not implemented APIs. Max pooling is exposed separately in
`include/maxpool.h`: `maxpool5x5_workspace_floats` and `maxpool5x5_f32` accept
caller-owned buffers, preserve NCHW dimensions, and require an AVX2 CPU.
`layers/maxpool.c` owns workspace sizing and argument validation;
`kernels/maxpool.c` only pads scratch and computes pooling maxima.
Upsample and Concat moved from `kernels/` to `layers/`; do not duplicate them.

C2f includes its Bottleneck composition. Its current scalar reference contains
its own convolution/SiLU/add loops and places branches in concatenation order.
The planned shared implementation can reuse Conv blocks and Ray's Concat layer;
SPPF currently uses the AVX2/FMA conv1x1 kernel with fused SiLU.
The planned Conv blocks call `conv2d_f32` and
apply SiLU separately. The Conv kernel has no activation or runtime batch normalization;
use BN-folded weights. `kernels/silu.c` implements the shared activation.
Keep Chris's Conv implementation, ABI, and both standalone test directories
unchanged when developing other layers. `tests/c2f/` provides runnable scalar
reference comparisons; [`tests/sppf/`](tests/sppf/README.md) covers the SPPF layer.

Shared integration work includes model scheduling, memory management,
export/load format, end-to-end correctness tests, and benchmarks. Assign
owners before integration. The root `tests/test_person*.c` files are legacy
skipped placeholders; their numbers no longer describe the team split.

`main.c` will load data and invoke `model.c`, which calls layers and primitive
kernels. `include/blocks.h` collects the individual layer headers; `blocks.c`
is a compatibility placeholder, not a shared implementation file for all
layers. Mirror the graph in `../baseline_layer_by_layer/model.py`, including
retained skip connections. Do not include implementation `.c` files in
production code; include headers and link compiled objects.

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
