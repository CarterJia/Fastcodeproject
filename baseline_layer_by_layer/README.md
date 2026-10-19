# Explicit layer-by-layer YOLOv8n

`model.py` constructs all 23 YOLOv8n architecture blocks individually and
executes their skip/concatenation connections in `forward`. Edit a block in
the ModuleList to replace it with your own implementation. C2f, Conv, SPPF,
Concat and Detect still use the installed Ultralytics implementations; this
is not a reimplementation of their internal operations or a training pipeline.

The benchmark loads the existing pretrained `yolov8n.pt` with strict state-dict
matching, fuses convolution/batch normalization, and validates raw predictions
against the original fused model on the selected image before timing.
It uses the repository's existing virtual environment and pinned packages.

From the repository root:

```bash
OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 .venv/bin/python layer_by_layer/benchmark.py
```

Defaults match baseline: CPU FP32, one thread, pre-resized 640x640 RGB input,
20 warmups and 100 iterations. Timing covers the complete forward pass and
detection decoding, excluding validation, preprocessing, NMS, and file writes.
This version retains each block output during forward for straightforward
inspection; its memory use and timing may differ from the original dispatcher.

Outputs go to `layer_by_layer/artifacts/real_image/`: `input.npy`, `output.npy`,
`benchmark.json`, `layers.json`, `detections.json`, and `prediction.jpg`.
The visualization and NMS use the new model's own predictions.
`layers.json` records block types, connections, shapes and fused parameter counts.
No existing baseline files or outputs are changed.

```bash
.venv/bin/python layer_by_layer/benchmark.py --image test_data/2.jpg --output-dir layer_by_layer/artifacts/image2 --save-intermediates
```

`--save-intermediates` saves each block output under `layers/` outside the timer;
for Detect it saves the decoded prediction tensor. `--warmup` and `--iterations`
can be reduced for quick checks. The architecture is specifically YOLOv8n with
80 classes; other model sizes require changing channels and repeat counts.
