# Standard YOLOv8 Computation Usage Audit

This audit follows the standard `cfg/models/v8/yolov8.yaml` detection graph at commit `ce1399439b93c490b648b55dedd0a6334f0199da`, including its normal image prediction pipeline and the requested training supplement. It does not equate a Python import with execution of a computation. The conclusion is based on source inspection and scalar graph/workload checks, not a runtime execution trace.

**Result:** all 15 collected official source/configuration files have a specific standard-v8 use. Full upstream files contain additional models and alternate paths; only the functions and branches identified below define this project's standard-v8 computations. Metadata, this audit, the workload CSV, and the license are reference artifacts rather than network computations.

## Network construction and per-image computation

The YAML contains only `Conv`, `C2f`, `SPPF`, `nn.Upsample`, `Concat`, and `Detect`. `parse_model()` builds those modules, and `BaseModel._predict_once()` executes them according to their `from` fields.

| Collected file | Actual use/caller in standard v8 | Execution scope |
|---|---|---|
| [cfg/models/v8/yolov8.yaml](ultralytics/cfg/models/v8/yolov8.yaml) | Loaded for the chosen v8 model; defines its 23 rows, class count, and n/s/m/l/x scaling constants | Model configuration, not a numerical kernel |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `DetectionModel.__init__()` calls `_initialize_yolo_model()`, which loads YAML and calls `parse_model()`. `_predict_once()` runs the selected graph. `DetectionModel` infers strides and initializes head biases. | Construction; forward scheduling; optional fusion; training criterion selection |
| [nn/modules/conv.py](ultralytics/nn/modules/conv.py) | YAML `Conv` rows and Conv instances inside C2f/SPPF/Detect use `Conv.__init__()/forward()`; `autopad()` sets padding. Four YAML `Concat` rows call `Concat.forward()`. Fused models use `Conv.forward_fuse()`. | Core per-image kernels; constructor padding setup |
| [nn/modules/block.py](ultralytics/nn/modules/block.py) | YAML instantiates `C2f` and `SPPF`; `C2f.__init__()` creates its internal `Bottleneck` modules. `Detect.__init__()` creates `DFL(16)`, which decoding executes. | Core composite blocks; DFL during inference and equivalent expectation in the training criterion |
| [nn/modules/head.py](ultralytics/nn/modules/head.py) | Module 22 is `Detect`; `forward()` invokes `forward_head()` with `one2many`. Evaluation invokes `_inference()` → `_get_decode_boxes()` → `DFL` and `decode_bboxes()`. | Core box/class branches; evaluation decode and sigmoid |
| [utils/torch_utils.py](ultralytics/utils/torch_utils.py) | `DetectionModel.__init__()` calls `initialize_weights()` to set BN epsilon/momentum. `BaseModel.fuse()` calls `fuse_conv_and_bn()` for standard Conv instances. | Construction and optional evaluation preparation; not an extra BN-folding kernel per image |
| [utils/tal.py](ultralytics/utils/tal.py) | `Detect._get_decode_boxes()` calls `make_anchors()` and `Detect.decode_bboxes()` calls `dist2bbox()`. Training also uses the functions listed below. | Grid setup/cache; per-image decode; training |

The per-image core computation set is dense Conv2d, evaluation BN or its folded equivalent, SiLU, backbone residual addition, channel splitting/views, channel concatenation, sequential max pooling, nearest upsampling, logits flattening/concatenation, four-way 16-bin softmax/expectation, grid-distance coordinate decode, stride multiplication, and independent class sigmoid. Grid generation is cached, not necessarily performed on every image.

`nn.Upsample` is a PyTorch class referenced directly by the YAML and parser. Its low-level implementation is not defined in an Ultralytics source file in this snapshot. The same implementation boundary applies to Conv2d, BatchNorm, SiLU, pooling, and torch tensor primitives.

## External inference preprocessing and postprocessing

These files really are used by the ordinary **image-input prediction pipeline**, although they are outside the model's 23-module forward graph. Supplying an already normalized torch input bypasses the ordinary NumPy-image conversion/letterbox branch. Optional paths are distinguished from the default workload.

| Collected file | Actual use/caller | Execution scope |
|---|---|---|
| [engine/predictor.py](ultralytics/engine/predictor.py) | `BasePredictor.preprocess()` calls `pre_transform()` for NumPy image input, then performs layout/channel conversion, cast, and normalization; `inference()` dispatches the network | External input processing and dispatch |
| [data/augment.py](ultralytics/data/augment.py) | `BasePredictor.pre_transform()` constructs `LetterBox` and calls it for each image; `LetterBox.__call__()` uses `get_params()` and `apply_image()` | External image resize/padding |
| [models/yolo/detect/predict.py](ultralytics/models/yolo/detect/predict.py) | `DetectionPredictor.postprocess()` calls `nms.non_max_suppression()`; result construction calls `construct_result()` → `ops.scale_boxes()` | External detection filtering and result construction |
| [utils/nms.py](ultralytics/utils/nms.py) | The predictor calls `non_max_suppression()` with `rotated=False`, `end2end=False`; standard suppression uses `torchvision.ops.nms` when available under the source's dispatch conditions, otherwise `TorchNMS.nms()` | Confidence filtering, best-class selection, ordinary axis-aligned NMS |
| [utils/ops.py](ultralytics/utils/ops.py) | NMS calls `xywh2xyxy()`; `construct_result()` calls `scale_boxes()`, which calls `clip_boxes()` for corner boxes. `parse_model()` calls `make_divisible()` for width scaling. | Coordinate transformations/clipping; construction-time channel rounding |
| [cfg/default.yaml](ultralytics/cfg/default.yaml) | Predictor arguments supply confidence/IoU/output-cap configuration; training arguments supply loss gains. Overrides can replace these values. | Configuration, not arithmetic |

`TorchNMS.nms()` computes its intersection/union directly. **`utils.metrics.box_iou()` is not called by this ordinary NMS path.** It appears as the default IoU callback of `TorchNMS.fast_nms()`, which is not the standard-v8 predictor's selected path. Its earlier listing has therefore been removed from the selected computation index.

## Standard detection training supplement

| Collected file | Actual use/caller | Execution scope |
|---|---|---|
| [utils/loss.py](ultralytics/utils/loss.py) | `DetectionModel.init_criterion()` selects `v8DetectionLoss` because standard v8 has no one-to-one head. It constructs `TaskAlignedAssigner`, BCE, and `BboxLoss`; `BboxLoss` constructs `DFLoss` for reg_max=16. | Training-only assignment/loss computations; not ordinary inference |
| [utils/tal.py](ultralytics/utils/tal.py) | The criterion calls `make_anchors()`, `dist2bbox()`, and `TaskAlignedAssigner`; `BboxLoss.forward()` calls `bbox2dist()` | Training anchor setup, detached assignment, grid-distance targets |
| [utils/metrics.py](ultralytics/utils/metrics.py) | `TaskAlignedAssigner.iou_calculation()` calls `bbox_iou(...,CIoU=True)`; `BboxLoss.forward()` also calls `bbox_iou(...,CIoU=True)` | Training CIoU arithmetic; this file's inclusion is justified by training, not default NMS |
| [cfg/default.yaml](ultralytics/cfg/default.yaml) | Criterion reads `hyp.box`, `hyp.cls`, and `hyp.dfl` from model training arguments | Training loss weights |

A forward-inference-only kernel project does not need to implement assignment, BCE, CIoU loss, DFLoss, or backward kernels. They remain because the requested document includes a training supplement and they are actual standard-v8 training computations.

## Shared-file branches excluded from this workload

| Shared code/alternative | Why it is not selected |
|---|---|
| `DWConv` classification sequence in `Detect.__init__()` | The v8 parser keeps `legacy=True`, selecting two dense 3×3 class convolutions instead. |
| One-to-one heads, end-to-end `Detect.postprocess()`, grouped top-k | Standard YAML does not request an end-to-end head; predictions go to ordinary external NMS. |
| `C2f.forward_split()` | Equivalent alternate method; standard construction invokes `C2f.forward()` and its `chunk()` path. |
| SPPF first-Conv `act=False` default | `parse_model()` restores SiLU for the legacy v8 SPPF YAML row. |
| Optional SPPF shortcut/custom pool count | Standard row uses default three pools and no shortcut. |
| `TorchNMS.fast_nms()` / `metrics.box_iou()` callback | Standard predictor uses ordinary NMS; fast-NMS/rotated paths are not selected. |
| `dist2rbox`, `rbox2dist`, `probiou`, `batch_probiou` | Rotated-box computations; standard boxes are axis-aligned. |
| Segment/Pose/OBB/Ghost/World/YOLOE/RT-DETR and newer block/head classes | None occurs in the standard `yolov8.yaml` graph. Imports or nearby class definitions do not make them v8 workloads. |
| Other losses and metrics in the complete shared files | Only standard detection's `v8DetectionLoss`, `BboxLoss`, `DFLoss`, and CIoU helper are selected here. |

## Audit evidence and limitations

The audit checks YAML node types, actual constructors, branch conditions, callers, and returned tensor layouts. The convolution CSV contains only the 63 learned convolutions instantiated by standard YOLOv8n, including its 18 legacy head convolutions; it contains no depthwise/rotated/segmentation/pose operations. Source hashes remain unchanged after the index corrections.

The conclusion is **file relevance plus a selected standard-v8 execution path**, not a claim that every line of a full source file runs in v8. These unmodified upstream copies preserve provenance; the README, symbol index, and this audit provide the restricted reading scope. Runtime call tracing and kernel measurements still require a complete runnable environment.
