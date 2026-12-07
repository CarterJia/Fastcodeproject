# Native C implementation

The C11 executable runs the complete YOLOv8n forward pass, including its
three-scale detection head. Python supplies the optional checkpoint converter
and reference implementation.

## Build

From the repository root on ECE006, this example uses the supplied checkpoint
and 640×640 image. Export the weights once. The two Python commands prepare
the input files using the project's Python environment.

```sh
make
python3 tools/export_weights.py yolov8n.pt weights.f32
python3 - <<'PY'
import cv2
image = cv2.imread("test_data/1.jpg")
rgb = cv2.dnn.blobFromImage(image, 1.0 / 255, swapRB=True)
rgb.astype("<f4", copy=False).tofile("input.f32")
PY
OMP_NUM_THREADS=4 ./build/yolov8n --forward weights.f32 input.f32 predictions.f32
```

`make` needs only the root Makefile and production sources and headers in
`csrc/`. The output is headerless FP32 in contiguous `[84,8400]` order.
Rows 0–3 contain center x, center y, width, and height in input pixels. Rows
4–83 contain class probabilities. Columns cover the 80×80, 40×40, and 20×20
grids in that order, row-major within each grid. Thresholding and nonmaximum
suppression are downstream operations. Use `--setup weights.f32 input.f32`
to check loading separately.

Both input files contain headerless little-endian FP32 values. Supply RGB input
in contiguous `[1,3,640,640]` order, normalized to [0,1]. For each row in the
project's convolution workload table, store its OIHW weights followed by its
output-channel biases. The file contains 3,151,888 floats.

Native callers use `yolo_model_create()` and fill `model->parameters` once.
For each image, fill `model->input.data`, call `yolo_model_forward(model)`,
and consume `model->predictions.data` before the next call. Release the buffers
with `yolo_model_destroy()`.

Use `--forward-nhwc` for the NHWC 6×16 kernel at all 24 Conv1×1 sites.
Native callers enable the same mode with `yolo_model_prepare_nhwc(model)`
after loading or updating parameters. C2f and SPPF convert layout around
their projections. Detect keeps NHWC between its second Conv3×3 and final
linear projection. The 18 activated Conv1×1 sites reuse the AVX2 SiLU
kernel. The CLI modes share the same input and prediction layout.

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
Conv correctness and performance tests have separate, unchanged Makefiles in
[`tests/conv/`](tests/conv/README.md) and
[`tests/conv_microkernel/`](tests/conv_microkernel/README.md).
The portable C2f reference has its own PyTorch comparison tests, including on
ARM Macs: `make -C csrc/tests/c2f test-yolo` from the repository root. See
[`tests/c2f/`](tests/c2f/README.md) for dependencies and the standalone API.
Compiler flags can be overridden, for example `make CC=gcc CFLAGS="-O0 -g -std=c11 -Wall -Wextra -Wpedantic"`.
Use a fresh build directory when changing flags, e.g. `make BUILD=build/debug`.

## Validate and time the native forward pass

With the reference Python dependencies installed, run on ECE006 from the
repository root:

```sh
make build/benchmarks/bench_model
python3 tools/validate_native.py build/benchmarks/bench_model build/native-validation \
  test_data/1.jpg test_data/10.jpg test_data/100.jpg
```

The verifier exports BN-folded checkpoint weights, reads RGB NCHW input, and
compares the 22 feature outputs and the decoded predictions with PyTorch. It
reports native forward latency at 1, 2 and 4 threads on cores 2, 4, 6 and 8.
Timing includes runtime packing and excludes loading, preprocessing and
writing outputs. The runner writes a per-layer comparison CSV and raw timings.

## Responsibilities and layout

| Owner | Layer types | Implementation locations |
| --- | --- | --- |
| Chris | Conv | `kernels/conv.c` register tiles and `layers/conv_block.c` full-map convolution |
| Carter | C2f, Upsample | `layers/c2f.c` including residual addition, and `layers/upsample.c` |
| Ray | SPPF, Concat | `layers/sppf.c`, `layers/concat.c`; `kernels/maxpool.c` supports SPPF |
| TBD | Detect | `layers/detect.c`; `kernels/dfl.c`, `sigmoid.c`, and `decode.c` |

`layers/` contains one implementation per layer type, reused throughout the
model. `kernels/` contains reusable primitive computations. Each layer has a
matching header in `include/`; `conv_block.h` is distinct from Chris's existing
`conv.h`. Max pooling is exposed separately in
`include/maxpool.h`: `maxpool5x5_workspace_floats` and `maxpool5x5_f32` accept
caller-owned buffers, preserve NCHW dimensions, and require an AVX2 CPU.
`layers/maxpool.c` owns workspace sizing and argument validation;
`kernels/maxpool.c` only pads scratch and computes pooling maxima.
Upsample and Concat moved from `kernels/` to `layers/`; do not duplicate them.

C2f includes its Bottleneck composition. Its current scalar reference contains
its own convolution/SiLU/add loops and places branches in concatenation order.
The native graph uses the same C2f branch and residual ordering with AVX2/FMA
convolutions. Activated Conv1×1 calls use the shared vector SiLU in each
worker's output channels. SPPF packs each 1×1 input once into workspace shared by
the output workers and reuses the same packing buffer for both convolutions.
C2f additionally packs the three 384-to-256 projections at 20×20. The packed
panels fit in the model's existing maximum scratch allocation. Other C2f shapes
and the Detect projections read NCHW directly. The 3×3 Conv block packs
zero-padded input tiles for `conv2d_f32`, adds the folded bias and applies SiLU.
Keep Chris's Conv implementation, ABI, and both standalone test directories
unchanged when developing other layers. `tests/c2f/` provides runnable scalar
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

Use FP32 and contiguous NCHW activations. Callers own buffers; kernel inputs
and outputs do not overlap. Keep allocation and file I/O outside timed regions.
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
