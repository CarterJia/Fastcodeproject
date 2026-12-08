# Fast YOLOv8n on CPU

This CMU 18-645 project implements the full YOLOv8n forward pass in C11, from the first convolution through detection decoding. The final implementation uses FP32 NHWC activations, AVX2/FMA kernels and OpenMP.

## Run the final model

On x86-64 Linux with AVX2, FMA and GCC with OpenMP support, run these commands from the repository root. The sample input and folded weights are included.

```sh
cd code_submission
make -j4
./yolo_native data/weights.f32 data/sample_nhwc.f32 predictions.f32 7 4
```

The last two arguments select timed iterations and threads. Use `7 1` for serial timing. The executable writes 8,400 candidates with four box coordinates and 80 class scores per candidate. The [submission guide](code_submission/README.md) documents the binary format, optional image interface and timing methodology.

## Inside the C forward pass

| Stage | Implementation |
| --- | --- |
| Convolutions and activation | [1×1 projections](code_submission/src/kernels/conv1x1_nhwc.c) and [3×3 spatial convolutions](code_submission/src/kernels/conv3x3_nhwc.c) use packed weights. [SiLU](code_submission/src/kernels/silu.c) supplies the nonlinear activation. |
| Backbone and neck | The [NHWC model](code_submission/src/model_native_nhwc.c) assembles C2f blocks, runs repeated [5×5 max pooling](code_submission/src/kernels/maxpool_nhwc.c) in SPPF, and combines features at different resolutions through upsampling and concatenation. |
| Detection head | [Distribution Focal Loss decoding](code_submission/src/kernels/dfl.c) converts box logits into distances. The [box decoder](code_submission/src/kernels/decode.c) turns those distances into coordinates. The head returns coordinates and 80 class probabilities for each candidate. |
| Optional image interface | The [Python launcher](code_submission/run.py) handles image preparation and postprocessing, including non-maximum suppression and rendering. |

## Development code and benchmarks

The commands below run from the repository root and target the development implementation under `csrc/`. Use them to reproduce individual kernel experiments. The final packaged implementation lives under `code_submission/src/`.

### Build and check

Run these from the repository root.

```sh
make                    # build/yolov8n
make test               # full-model and NHWC Conv1x1 checks
make test-conv1x1        # production NHWC Conv1x1, tails, bias, and optional SiLU
make test-silu           # standalone AVX2 SiLU against a double-precision reference
```

### Standalone benchmarks for Conv1x1 and SiLU

| Kernel | Production implementation | Run its benchmark |
| --- | --- | --- |
| Conv1x1 | [NHWC 6×16](csrc/kernels/conv1x1_nhwc.c) uses OpenMP over contiguous pixel tiles and shares prepacked weights. The 18 activated projections apply SiLU in the same worker. The six Detect projections are linear. | `make bench-conv1x1` prints median layer latency in CSV |
| SiLU | [Five-vector AVX2 SiLU](csrc/kernels/silu.c) processes 40 values per block and supports in-place activation. It also has a scalar reference. | `make bench-silu SILU_CPU=2` compares scalar and AVX2 throughput using hardware core cycles |

To compare Conv1x1 thread counts on ECE006:

```sh
OMP_NUM_THREADS=1 taskset -c 2 make -s bench-conv1x1
OMP_NUM_THREADS=2 OMP_PLACES=cores OMP_PROC_BIND=close taskset -c 2,4 make -s bench-conv1x1
OMP_NUM_THREADS=4 OMP_PLACES=cores OMP_PROC_BIND=close taskset -c 2,4,6,8 make -s bench-conv1x1
```

Conv1x1 uses deterministic synthetic FP32 data on three YOLOv8n shapes.
Timing includes bias, tails, OpenMP overhead, and SiLU where enabled.
Fixed weights are packed before timing. The SiLU runner needs
Python 3 and Linux perf access. It uses lengths from YOLOv8n and writes
`raw.csv` and `summary.md` under `artifacts/silu-yolo/`.

### Run or time the development model

With exported BN-folded weights and a preprocessed RGB input file:

```sh
OMP_NUM_THREADS=4 ./build/yolov8n --forward-native-nhwc-io \
  build/weights.f32 build/input-nhwc.f32 build/predictions.f32
```

This mode reads little-endian FP32 `[1,640,640,3]` (RGB values in `[0,1]`)
and writes `[8400,84]` before NMS. With an NCHW input file, use
`--forward-native-nhwc`. Its prediction file uses `[84,8400]`.

`make benchmarks` builds the Conv1x1 and full-model benchmark executables.
For the native NHWC graph with an NCHW input file:

```sh
make benchmarks
mkdir -p build/model-timing
OMP_NUM_THREADS=4 OMP_PLACES=cores OMP_PROC_BIND=close taskset -c 2,4,6,8 \
  ./build/benchmarks/bench_model build/weights.f32 build/input.f32 \
  build/model-timing 11 --native-nhwc
```

The benchmark prints one forward latency in milliseconds per trial and writes
predictions and intermediate features to the output directory. See the
[native C guide](csrc/README.md#build) for weight export, image preparation,
and the available forward modes.

## Reference and further reading

- [PyTorch baseline](baseline/benchmark.py) and [pinned dependencies](requirements.txt)
- [YOLOv8 architecture and layer shapes](computation%20reference/README.md)
- [SiLU test and assembly guide](csrc/tests/silu/README.md)
- [Earlier Conv1x1 tile experiments](csrc/tests/conv1x1_avx2/README.md)

To run the PyTorch baseline from a fresh checkout:

```sh
python3.11 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt --extra-index-url https://download.pytorch.org/whl/cpu
OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 python baseline/benchmark.py
```
