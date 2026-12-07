# Native C implementation

The C11 executable runs the complete YOLOv8n forward pass, including its
three-scale detection head. Python supplies the optional checkpoint converter
and reference implementation.

## Build

Build on ECE006. With the project's Python environment activated, export
the fused checkpoint and prepare an RGB input from the supplied 640×640 image.

```sh
make
python3 tools/export_weights.py yolov8n.pt build/weights.f32
python3 - <<'PYTHON'
from PIL import Image
import numpy as np

with Image.open("test_data/1.jpg") as image:
    assert image.size == (640, 640)
    rgb = np.asarray(image.convert("RGB"), dtype=np.float32) / 255.0
rgb.astype("<f4").tofile("build/input-nhwc.f32")
rgb.transpose(2, 0, 1).astype("<f4").tofile("build/input.f32")
PYTHON
OMP_NUM_THREADS=4 ./build/yolov8n --forward-native-nhwc-io \
  build/weights.f32 build/input-nhwc.f32 build/predictions.f32
```

Weights contain 3,151,888 little-endian FP32 values, with OIHW weights
followed by bias for each convolution. The prediction file is pre-NMS.
Each candidate contains center x, center y, width, height, and 80 class
probabilities. The three grids are ordered 80×80, 40×40, and 20×20.

Native callers use `yolo_model_create()` and fill `model->parameters` once.
For each image, fill `model->input.data`, call `yolo_model_forward(model)`,
and consume `model->predictions.data` before the next call. Release the buffers
with `yolo_model_destroy()`.

Use `--forward-nhwc` for the NHWC 6×16 kernel at all 24 Conv1×1 sites.
Native callers enable the same mode with `yolo_model_prepare_nhwc(model)`
after loading or updating parameters. C2f and SPPF convert layout around
their projections. Detect keeps NHWC between its second Conv3×3 and final
linear projection. The 18 activated Conv1×1 sites reuse the AVX2 SiLU
kernel. This mixed mode shares the baseline's NCHW input and channel-major predictions.

Use `--forward-native-nhwc` to keep all intermediate features in NHWC,
including C2f, SPPF, upsampling and the Detect branches. The original FP32
NCHW input is converted once on entry. Postprocessing writes the usual
`[84,8400]` predictions. Call `yolo_model_prepare_native_nhwc(model)` to
enable this mode through the C API. In this mode, `model->features[i].data`
uses NHWC. The benchmark's feature dumps are converted after timing so they
remain comparable to NCHW reference dumps.

Use `--forward-native-nhwc-io` or `yolo_model_prepare_native_nhwc_io(model)`
when the input file or buffer is already contiguous `[1,640,640,3]`.
Predictions are contiguous `[8400,84]`: each candidate stores four box
coordinates followed by 80 scores. This mode performs no NCHW↔NHWC
activation transpose.

The optional converter, tests and benchmarks are independent of this API.

`make test` checks decoded boxes and scores for all 8,400 candidates using
analytically known logits. Four legacy suites report skips.
The root Makefile discovers sources in `layers/` as well as `kernels/`.
SiLU now has a scalar baseline and AVX2/FMA implementation using polynomial
exponential approximation and vector division. Standalone validation commands
and numerical limits are documented in [`tests/silu/`](tests/silu/README.md).
Conv3×3 experiments and legacy tile tests have separate Makefiles in
[`tests/conv/`](tests/conv/README.md) and
[`tests/conv_microkernel/`](tests/conv_microkernel/README.md).
The portable C2f reference has its own PyTorch comparison tests, including on
ARM Macs: `make -C csrc/tests/c2f test-yolo` from the repository root. See
[`tests/c2f/`](tests/c2f/README.md) for dependencies and the standalone API.
Compiler flags can be overridden, for example `make CC=gcc CFLAGS="-O0 -g -std=c11 -Wall -Wextra -Wpedantic"`.
Use a fresh build directory when changing flags, e.g. `make BUILD=build/debug`.

## Conv1x1 and SiLU commands

From the repository root, `make test-conv1x1` exercises the deployed NHWC
6×16 kernel, including tails and optional SiLU. `make bench-conv1x1` times it
on three representative shapes. `make test-silu` checks the standalone
five-vector AVX2 kernel and `make bench-silu SILU_CPU=2` runs its cycle-based
benchmark. See the [root command list](../README.md#conv1x1-and-silu) for
thread affinity and timing scope.

## Validate and time the native forward pass

With the reference Python dependencies installed, run on ECE006 from the
repository root:

```sh
make build/benchmarks/bench_model
python3 tools/validate_native.py build/benchmarks/bench_model build/native-validation \
  test_data/1.jpg test_data/10.jpg test_data/100.jpg
```

The verifier runs the baseline NCHW mode, exports BN-folded checkpoint weights, and
compares the 22 feature outputs and the decoded predictions with PyTorch. It
reports native forward latency at 1, 2 and 4 threads on cores 2, 4, 6 and 8.
Timing includes runtime packing and excludes loading, preprocessing and
writing outputs. The runner writes a per-layer comparison CSV and raw timings.

## Responsibilities and layout

| Owner | Layer types | Implementation locations |
| --- | --- | --- |
| Chris | Conv | `kernels/conv.c` standalone NHWC kernels, `kernels/conv3x3_nhwc.c` native NHWC, and `kernels/conv_nchw.c` legacy tiles |
| Huanchen Jia | Conv1x1, SiLU | `kernels/conv1x1_nhwc.c`, `kernels/silu.c` |
| Carter | C2f, Upsample | `layers/c2f.c` including residual addition, and `layers/upsample.c` |
| Ray | SPPF, Concat | `layers/sppf.c`, `layers/concat.c`; `kernels/maxpool.c` supports SPPF |
| TBD | Detect | `layers/detect.c`; `kernels/dfl.c`, `sigmoid.c`, and `decode.c` |

`layers/` contains one implementation per layer type, reused throughout the
model. `kernels/` contains reusable primitive computations. Each layer has a
matching header in `include/`. `conv.h` exposes the standalone NHWC drivers,
and `conv_nchw.h` describes the NCHW tile contract. Max pooling is exposed separately in
`include/maxpool.h`: `maxpool5x5_workspace_floats` and `maxpool5x5_f32` accept
caller-owned buffers, preserve NCHW dimensions, and require an AVX2 CPU.
`layers/maxpool.c` owns workspace sizing and argument validation;
`kernels/maxpool.c` only pads scratch and computes pooling maxima.
Upsample and Concat moved from `kernels/` to `layers/`; do not duplicate them.

C2f includes its Bottleneck composition. Its current scalar reference contains
its own convolution/SiLU/add loops and places branches in concatenation order.
The native graph uses the same C2f branch and residual ordering with AVX2/FMA
convolutions. Activated Conv1×1 calls use the shared vector SiLU in each
worker's output range. In the original NCHW path, SPPF packs each 1×1 input once into workspace shared by
the output workers and reuses the same packing buffer for both convolutions.
C2f additionally packs the three 384-to-256 projections at 20×20. The packed
panels fit in the model's existing maximum scratch allocation. Other C2f shapes
and the Detect projections read NCHW directly. The 3×3 Conv block packs
zero-padded input tiles for `conv2d_f32`, adds the folded bias and applies SiLU.
The native NHWC path instead uses packed weights and keeps C2f and SPPF features
in NHWC across their convolutions and pooling steps.
The standalone NHWC and legacy NCHW tests use their respective kernel sources. `tests/c2f/` provides runnable scalar
reference comparisons; [`tests/sppf/`](tests/sppf/README.md) covers the SPPF layer.

The root `tests/test_person*.c` files are legacy
skipped placeholders; their numbers no longer describe the team split.

`main.c` loads the parameter and image buffers allocated by `model.c`.
`model_layout.c` defines the graph shared by setup and `model_forward.c`.
`include/blocks.h` collects the individual layer headers; `blocks.c`
is a compatibility placeholder, not a shared implementation file for all
layers. Mirror the graph in `../baseline_layer_by_layer/model.py`, including
retained skip connections. Do not include implementation `.c` files in
production code; include headers and link compiled objects.

## Data contracts

Use contiguous FP32 storage in the layout required by the selected mode.
The legacy model uses NCHW, and the native NHWC graph uses NHWC features.
Callers own buffers. SiLU supports exact in-place operation. Keep allocation and file I/O outside timed regions.
Start with single-thread scalar implementations and separate activation/add
passes, then optimize while preserving numerical checks. Convolution weights
use OIHW. Decode and DFL must agree on the layout documented in `include/kernels.h`.

The separate test-vector exporter in `../tools/` is a placeholder.
Existing top-level layer dumps alone do not expose all
SiLU, residual, sigmoid, and decode inputs.

## Development sequence

1. Agree on each interface and input/output ownership.
2. Generate independent reference cases, including real intermediate tensors.
3. Implement and test scalar C kernels.
4. Measure actual model shapes, then optimize and recheck numerical errors.
5. Integrate blocks and the full graph; compare end-to-end predictions.

Generated data belongs in `../artifacts/`; build products belong in `../build/`.
Neither directory is tracked. Keep code comments in English.
