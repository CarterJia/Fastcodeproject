# Selected Computation Symbols

Line numbers refer to the unmodified files in this folder at commit `ce1399439b93c490b648b55dedd0a6334f0199da`. They were extracted from Python syntax trees, not inferred from a newer checkout. Read the [README](README.md) and [usage audit](YOLOv8-USAGE-AUDIT.md) for scope and workload selection. Class-level ranges include constructor code and conditional methods; only the paths explicitly selected in the audit belong to the standard-v8 workload.

| Source file | Symbol | Lines (inclusive) |
|---|---|---|
| [nn/modules/conv.py](ultralytics/nn/modules/conv.py) | `autopad` | 30–45 |
| [nn/modules/conv.py](ultralytics/nn/modules/conv.py) | `Conv` | 48–98 |
| [nn/modules/conv.py](ultralytics/nn/modules/conv.py) | `Concat` | 625–650 |
| [nn/modules/block.py](ultralytics/nn/modules/block.py) | `DFL` | 60–81 |
| [nn/modules/block.py](ultralytics/nn/modules/block.py) | `SPPF` | 211–240 |
| [nn/modules/block.py](ultralytics/nn/modules/block.py) | `C2f` | 291–322 |
| [nn/modules/block.py](ultralytics/nn/modules/block.py) | `Bottleneck` | 460–482 |
| [nn/modules/head.py](ultralytics/nn/modules/head.py) | `Detect` | 38–295 |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `BaseModel._predict_once` | 181–207 |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `BaseModel.fuse` | 243–280 |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `DetectionModel.__init__` | 490–528 |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `parse_model` | 2030–2243 |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `yaml_model_load` | 2246–2266 |
| [nn/tasks.py](ultralytics/nn/tasks.py) | `guess_model_scale` | 2269–2281 |
| [utils/tal.py](ultralytics/utils/tal.py) | `make_anchors` | 428–454 |
| [utils/tal.py](ultralytics/utils/tal.py) | `dist2bbox` | 457–476 |
| [utils/tal.py](ultralytics/utils/tal.py) | `bbox2dist` | 479–494 |
| [utils/tal.py](ultralytics/utils/tal.py) | `TaskAlignedAssigner` | 14–382 |
| [utils/torch_utils.py](ultralytics/utils/torch_utils.py) | `fuse_conv_and_bn` | 383–404 |
| [utils/torch_utils.py](ultralytics/utils/torch_utils.py) | `initialize_weights` | 674–682 |
| [engine/predictor.py](ultralytics/engine/predictor.py) | `BasePredictor.preprocess` | 180–204 |
| [engine/predictor.py](ultralytics/engine/predictor.py) | `BasePredictor.pre_transform` | 222–239 |
| [engine/predictor.py](ultralytics/engine/predictor.py) | `BasePredictor.inference` | 206–220 |
| [data/augment.py](ultralytics/data/augment.py) | `LetterBox` | 1675–1933 |
| [models/yolo/detect/predict.py](ultralytics/models/yolo/detect/predict.py) | `DetectionPredictor.postprocess` | 33–81 |
| [models/yolo/detect/predict.py](ultralytics/models/yolo/detect/predict.py) | `DetectionPredictor.construct_result` | 119–132 |
| [utils/nms.py](ultralytics/utils/nms.py) | `non_max_suppression` | 13–169 |
| [utils/nms.py](ultralytics/utils/nms.py) | `TorchNMS.nms` | 244–301 |
| [utils/ops.py](ultralytics/utils/ops.py) | `xywh2xyxy` | 264–284 |
| [utils/ops.py](ultralytics/utils/ops.py) | `scale_boxes` | 126–170 |
| [utils/ops.py](ultralytics/utils/ops.py) | `clip_boxes` | 188–213 |
| [utils/ops.py](ultralytics/utils/ops.py) | `make_divisible` | 173–185 |
| [utils/loss.py](ultralytics/utils/loss.py) | `v8DetectionLoss` | 347–498 |
| [utils/loss.py](ultralytics/utils/loss.py) | `BboxLoss` | 111–156 |
| [utils/loss.py](ultralytics/utils/loss.py) | `DFLoss` | 89–108 |
| [utils/metrics.py](ultralytics/utils/metrics.py) | `bbox_iou` | 108–174 |
