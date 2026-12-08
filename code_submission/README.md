# YOLOv8n CPU code submission

The **complete neural-network forward pipeline is implemented in C**: Conv, C2f, SPPF, upsampling, concatenation, and Detect (including DFL, box decoding, and all 80 class probabilities). It uses FP32, batch 1, 640 x 640 input,
NHWC activations, packed weights, AVX2/FMA and OpenMP. The full pipeline in the yolov8 diagram from class is implemented in C

An optional Python interface is also provided, which handles image preprocessing and resizing, class selection (from the pipeline's outputted class probabilities), NMS, and drawing bounding boxes.

Tested on ece006.ece.local.cmu.edu, Intel Xeon E5-2640 v4 (Broadwell).

## C-only build and run (no python required)

```sh
make -j4
./yolo_native data/weights.f32 data/sample_nhwc.f32 predictions.f32 7 4
```

Arguments: `WEIGHTS INPUT_NHWC OUTPUT ITERATIONS THREADS`. Use 1 thread for serial. Output must differ from both input files. Make compiles C
and copies the optional Python launcher

Included inputs:

- `data/sample_nhwc.f32`: sample photo already decoded to RGB, divided by 255, stored as little-endian FP32 **[1,640,640,3] NHWC** (4,915,200 bytes).
- `data/weights.f32`: 63 convolutions, each with OIHW weights followed by its output-channel biases. Batch normalization is folded into weights/biases. The C executable packs weights once before timing.

C writes raw little-endian FP32 **[8400,84] candidate-major** predictions (2,822,400 bytes). Offset `p*84+c` is candidate p, channel c. Channels 0..3 are center-x, center-y, width, height in the 640 x 640 model image; channels
4..83 are the 80 class probabilities. There is no extra objectness channel. This contains the raw PyTorch model result, transposed from [1,84,8400].

This mode does not decode JPEG/PNG, choose final classes, filter candidates, perform NMS, or draw boxes. It preserves all candidate boxes and scores.
Convolution zero padding is part of the C implementation and is included in timing.

## Optional Python image interface

Requires Python 3.9+, NumPy >= 1.21 and Pillow >= 9.1. Tested versions: NumPy 2.4.6 and Pillow 12.3.0.

```sh
python3.11 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
make -j4
./yolov8 data/sample.jpg --output output --threads 4 --iterations 7
```


| Step | Implementation |
|---|---|
| Decode JPEG/PNG, EXIF orientation, optional resize and gray letterbox | Pillow |
| RGB bytes to normalized FP32/NHWC, prediction array I/O | NumPy |
| All network layers, convolution zero padding, residuals, activation, DFL, box decoding and class probabilities | C |
| Highest-scoring class per candidate, confidence filtering, NMS | NumPy |
| Draw labels and boxes, save annotated image | Pillow |

NMS (non-maximum suppression) removes strongly overlapping lower-scoring boxes of the same class. Defaults: confidence >= 0.25, IoU threshold 0.7, max 300
results. This is separate from the Detect network's forward computation.

The supplied 640 x 640 photo doesn't need resizing, but other sizes are resized with Pillow bilinear interpolation and centered on RGB (114,114,114) before
normalization.

Outputs of optional python interface:

- `predictions.npy` and `predictions.f32`: pre-NMS **[1,84,8400] channel-major** output. Same values as C only, but different storage order.
- `boxes.json`: selected classes/confidences and post-NMS xyxy boxes in original image coordinates.
- `boxes.png`: annotated image
- `preprocessing.json`: resize/padding metadata.

## Layer-by-layer PyTorch reference

`reference/model.py` implements YOLOv8n explicitly layer by layer. It is the PyTorch counterpart to the C implementation.
`reference/run.py` optionally runs it on the same bundled weights and prepared input.
See `reference/README.md` for dependencies and usage. Neither the C executable nor the image interface runs this reference or performs a comparison automatically.

Measured forward passes do not include class selection, NMS, drawing, or image I/O.
The full neural-network pipeline is C, and the optional application wrapper is Python.

## Timing and validation

We used 3 warmups. Each trial and best/minimum print milliseconds, raw RDTSC ticks and `cycles = ticks * 3.4 / 2.4`, using ece006's max/base clock scaling from class.

The timed region includes the entire network forward pass, including convolution zero padding and detection decoding. However, it excludes allocation, weight packing, image preparation, output I/O, selection, NMS and drawing.

All sample prediction values passed numerical validation against PyTorch: boxes atol=0.002 / rtol=1e-5; scores atol=0.0002 / rtol=0.0002. Results are equal within FP32 tolerances.

## Source structure

`src/main.c` loads prepared data, times forwards and writes predictions.
`model_layout.c` defines the graph
`model.c` does allocations
`model_native_nhwc.c` orders stages and parallelizes independent work
`src/kernels/` contains compute kernels
`workspace.c` contains allocation size helpers
`run.py` and `render_predictions.py` implement the optional image interface
`reference/` contains the optional layer-by-layer PyTorch reference

`make clean` removes build artifacts
