# YOLOv8 Computation References for HPC Kernel Design

This folder collects the official computation definitions used by the **standard `yolov8.yaml` detection model**, plus a workload inventory for designing and benchmarking high-performance kernels. The accompanying [architecture and kernel-design document](YOLOv8-Architecture-and-Computation.md) explains the formulas, every top-level module, composite-block dependencies, and proposed optimization boundaries.

All 15 source/configuration files are unmodified copies from Ultralytics commit [`ce1399439b93c490b648b55dedd0a6334f0199da`](https://github.com/ultralytics/ultralytics/tree/ce1399439b93c490b648b55dedd0a6334f0199da). Each copy was checked byte-for-byte against that commit's raw upstream file. [SOURCE-MANIFEST.json](SOURCE-MANIFEST.json) records paths, upstream URLs, byte sizes, and SHA-256 hashes; [SOURCE-COMMIT.txt](SOURCE-COMMIT.txt) records the commit. The upstream [LICENSE](LICENSE) is included with the source snapshot, and original source headers remain intact.

## Standard-v8 usage audit

[YOLOv8-USAGE-AUDIT.md](YOLOv8-USAGE-AUDIT.md) traces the actual standard-v8 call paths and distinguishes per-image network computation, construction/fusion, external inference processing, and training-only computations. Every collected official file has an identified standard-v8 use. **Not every function in these full shared files is executed by YOLOv8.** The audit specifies the selected functions and excludes unrelated branches.

## Start with the kernel workloads

For the class project, start with **dense Conv and C2f**, then consider Detect branch kernels, SPPF, or DFL as extensions. This reading order connects the primitives to the larger blocks:

1. [conv.py](ultralytics/nn/modules/conv.py): `Conv`, `autopad`, and `Concat`. Identify Conv2d, BatchNorm, SiLU, padding, and the fused inference path.
2. [block.py](ultralytics/nn/modules/block.py): `Bottleneck`, `C2f`, `SPPF`, and `DFL`. Trace sequential dependencies, channel segments, retained intermediates, pooling, and softmax reductions.
3. [head.py](ultralytics/nn/modules/head.py): only `Detect`, with the **legacy classification path**. Trace box/class branches and decoded output layouts.
4. [yolov8.yaml](ultralytics/cfg/models/v8/yolov8.yaml) and [tasks.py](ultralytics/nn/tasks.py): establish the actual scaled shapes, repetitions, and saved graph features.
5. [tal.py](ultralytics/utils/tal.py): `make_anchors` and `dist2bbox` for the coordinate-decoding kernel.
6. Study postprocessing or training files below only when those kernels are part of the selected project scope.

## Source files and computation boundaries

| File | Relevant classes/functions | Computational role | Project scope |
|---|---|---|---|
| [nn/modules/conv.py](ultralytics/nn/modules/conv.py) | `autopad`; `Conv.__init__`, `forward`, `forward_fuse`; `Concat.forward` | Dense Conv, BN, SiLU, concatenation | Core primitive kernels |
| [nn/modules/block.py](ultralytics/nn/modules/block.py) | `Bottleneck.__init__/forward`; `C2f.__init__/forward`; `SPPF.__init__/forward`; `DFL.__init__/forward` | Residual Conv sequences, CSP branch/concat/projection, sequential pooling, distribution expectation | Core composite kernels |
| [nn/modules/head.py](ultralytics/nn/modules/head.py) | `Detect.__init__`, `forward_head`, `forward`, `_inference`, `_get_decode_boxes`, `decode_bboxes`, `bias_init` | Three scales, box/class branches, logits flattening, sigmoid, decode | Core head kernels |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `parse_model`; `DetectionModel.__init__`; `BaseModel._predict_once`, `fuse` | Depth/channel scaling, graph scheduling, feature retention, legacy compatibility and BN fusion | Workload definition/scheduling |
| [cfg/models/v8/yolov8.yaml](ultralytics/cfg/models/v8/yolov8.yaml) | `scales`, `backbone`, `head` | Exact 23-module topology and model scales | Workload definition |
| [utils/torch_utils.py](ultralytics/utils/torch_utils.py) | `fuse_conv_and_bn`, `initialize_weights` | Inference weight/bias transformation and BN epsilon | Setup/correctness reference |
| [utils/tal.py](ultralytics/utils/tal.py) | `make_anchors`, `dist2bbox`; training: `bbox2dist`, `TaskAlignedAssigner` | Grid coordinates, distance-to-box decoding, target assignment | Decode; optional training |
| [engine/predictor.py](ultralytics/engine/predictor.py) | `BasePredictor.preprocess`, `pre_transform`, `inference` | Input layout, dtype conversion, normalization, inference dispatch | Optional pipeline kernels |
| [data/augment.py](ultralytics/data/augment.py) | `LetterBox.__call__`, `get_params`, `apply_image` | Linear image resize and centered padding | Optional preprocessing kernels |
| [models/yolo/detect/predict.py](ultralytics/models/yolo/detect/predict.py) | `DetectionPredictor.postprocess`, `construct_result` | Calls NMS and restores original coordinates | Postprocessing orchestration |
| [utils/nms.py](ultralytics/utils/nms.py) | `non_max_suppression`, `TorchNMS.nms` | Score filtering, class selection, sorting, IoU suppression | Optional irregular kernels |
| [utils/ops.py](ultralytics/utils/ops.py) | `xywh2xyxy`, `scale_boxes`, `clip_boxes`, `make_divisible` | Coordinate transformations, clipping, channel rounding | Postprocessing/shape reference |
| [utils/loss.py](ultralytics/utils/loss.py) | `v8DetectionLoss`; `BboxLoss.forward`; `DFLoss.__call__` | BCE, CIoU loss, distribution loss, training decode | Training supplement |
| [utils/metrics.py](ultralytics/utils/metrics.py) | `bbox_iou` | CIoU for standard detection assignment/loss | Training/IoU arithmetic reference |
| [cfg/default.yaml](ultralytics/cfg/default.yaml) | `conf`, `iou`, `max_det`, `box`, `cls`, `dfl` | Thresholds and loss weighting | Configuration reference |

[SYMBOL-INDEX.md](SYMBOL-INDEX.md) gives exact line ranges for the selected classes and functions in this snapshot. Files retain the upstream package directory structure so relative imports and the relationship to upstream paths remain readable.

## Convolution benchmark inventory

[YOLOv8n-CONV-WORKLOADS.csv](YOLOv8n-CONV-WORKLOADS.csv) contains one row for every **learned convolution**, including nested C2f/Bottleneck layers and all 18 Detect convolutions. It describes **YOLOv8n, nc=80, batch 1, input 640×640, inference**. The fixed DFL projection is a reduction workload, not one of these 63 learned Conv rows.

| Column(s) | Meaning |
|---|---|
| `top_module`, `operation` | Architecture index and relative operation name. For example `4 / m.0.cv2` identifies the second Conv of module 4's first Bottleneck; `22 / cv3.0.0` identifies the first P3 class-branch Conv. |
| `batch`, `input_channels`, `output_channels` | Actual scaled dimensions, not base YAML widths. |
| `input_height`, `input_width`, `output_height`, `output_width` | Actual spatial shapes for the worked inference input. |
| `kernel_height`, `kernel_width`, `stride`, `padding`, `groups`, `dilation` | Conv2d parameters. All learned convolutions in this standard graph are dense, groups=1. |
| `epilogue` | The equivalent evaluation-time computation after BN folding: fused bias + SiLU, optionally followed by residual addition, or linear bias for final predictions. This describes a possible kernel boundary, not an automatic guarantee of upstream operator fusion. |
| `MACs`, `FLOPs_2_per_MAC` | Exact scalar convolution counts; bias, activation, and other elementwise work excluded. |
| `minimum_FP32_bytes_fused` | Ideal payload `4*(input_elements + output_elements + weight_elements + bias_elements)`, assuming one read of input/weights/bias and one output write. |
| `ideal_FP32_FLOPs_per_byte` | `FLOPs_2_per_MAC/minimum_FP32_bytes_fused`. Analytical intensity for the above ideal boundary, not measured device traffic. |

Residual-input reads, repeated halo/cache loads, packing, separate intermediate buffers, and workspace traffic are **not** included in the ideal byte estimate. Add them when modeling the corresponding implementation. Dtypes other than FP32 require updating the byte model, and accumulation precision must be recorded separately. The CSV's epilogue labels preserve addition after SiLU for residual Bottlenecks.

The inventory totals **4,371,456,000 learned-convolution MACs**. Shape-derived parameters, including the fixed 16 DFL weights, total **3,157,200**, matching the YAML summary. These arithmetic checks do not establish kernel performance or trained-model accuracy.

## Scope and implementation boundary

These full files contain shared code for other Ultralytics models. Follow only the standard-v8 symbols above. In particular:

- `parse_model` keeps `legacy=True` for standard v8, selecting dense class-branch convolutions in `Detect`.
- The legacy SPPF YAML compatibility rule restores SiLU on SPPF's first Conv even though the shared constructor initially sets `act=False`.
- Standard v8 does not construct a one-to-one head and does not use the end-to-end top-k postprocess path.
- Grid anchor points are reference coordinates; there are no predefined width/height anchor boxes.
- Training assignment/loss computations are separate from inference filtering/NMS.

This is a **reference snapshot**, not the complete Ultralytics dependency tree or an independently runnable Python package. The low-level implementations of `torch.nn.Conv2d`, BatchNorm, SiLU, max pooling, and `torch.nn.Upsample` live in PyTorch and its selected device libraries. The collected Python source supplies the operation semantics, parameters, layouts, and composition needed to write and compare your own kernels.

No custom kernel or runtime benchmark is included. Runtime validation should use a complete checkout/environment at the recorded commit. The architecture document's HPC sections specify an experimental protocol for correctness, timing, arithmetic intensity, block latency, and end-to-end speedup.
