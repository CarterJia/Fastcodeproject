"""Benchmark and validate an explicitly instantiated YOLOv8n on CPU."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
(HERE / ".config").mkdir(parents=True, exist_ok=True)
os.environ["YOLO_CONFIG_DIR"] = str(HERE / ".config")
import cv2
import numpy as np
import torch
import ultralytics
from ultralytics import YOLO
from ultralytics.engine.results import Results
from ultralytics.utils.nms import non_max_suppression
from model import LayerByLayerYOLOv8n


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--image", type=Path, default=ROOT / "test_data/1.jpg")
    parser.add_argument("--output-dir", type=Path, default=HERE / "artifacts/real_image")
    parser.add_argument("--warmup", type=int, default=20)
    parser.add_argument("--iterations", type=int, default=100)
    parser.add_argument("--save-intermediates", action="store_true")
    args = parser.parse_args()
    if args.warmup < 0 or args.iterations < 1:
        parser.error("warmup must be nonnegative and iterations must be positive")
    torch.set_num_threads(1)
    torch.set_num_interop_threads(1)
    torch.manual_seed(0)
    image_path = args.image.resolve()
    image = cv2.imread(str(image_path))
    if image is None or image.shape[:2] != (640, 640):
        raise ValueError("Input must be a readable, pre-resized 640x640 image")
    x = torch.from_numpy(np.ascontiguousarray(image[:, :, ::-1].transpose(2, 0, 1))).unsqueeze(0).float() / 255
    weights = ROOT / "yolov8n.pt"
    reference = YOLO(str(weights)).model.cpu().float().eval()
    model = LayerByLayerYOLOv8n().cpu().float().eval()
    model.load_state_dict(reference.state_dict(), strict=True)
    model.fuse()
    reference.fuse()
    out = args.output_dir.resolve()
    out.mkdir(parents=True, exist_ok=True)
    layers = []

    def observe(index, layer, source, value):
        tensor = value[0] if isinstance(value, tuple) else value
        layers.append({"index": index, "type": type(layer).__name__, "from": source,
                       "shape": list(tensor.shape),
                       "parameters": sum(p.numel() for p in layer.parameters())})
        if args.save_intermediates:
            (out / "layers").mkdir(exist_ok=True)
            np.save(out / "layers" / f"{index:02d}_{type(layer).__name__}.npy", tensor.numpy())

    with torch.inference_mode():
        expected = reference(x)[0]
        actual = model(x, observer=observe)[0]
        torch.testing.assert_close(actual, expected, rtol=1e-5, atol=1e-5)
        max_error = (actual - expected).abs().max().item()
        for _ in range(args.warmup):
            model(x)
        times = []
        for _ in range(args.iterations):
            start = time.perf_counter_ns()
            output = model(x)
            times.append((time.perf_counter_ns() - start) / 1e6)
        predictions = output[0]
        np.save(out / "input.npy", x.numpy())
        np.save(out / "output.npy", predictions.numpy())
        # Visualize this implementation's predictions, not a second YOLO inference.
        boxes = non_max_suppression(predictions.clone(), conf_thres=0.25, iou_thres=0.7)[0]
        boxes[:, :4].clamp_(0, 640)
        result = Results(image, path=str(image_path), names=reference.names, boxes=boxes)
        result.save(filename=str(out / "prediction.jpg"))
        detections = [{"class_id": int(b.cls.item()), "class_name": result.names[int(b.cls.item())],
                       "confidence": float(b.conf.item()), "xyxy": b.xyxy[0].tolist()} for b in result.boxes]
    metadata = {
        "image": str(image_path), "image_sha256": hashlib.sha256(image_path.read_bytes()).hexdigest(),
        "weights_sha256": hashlib.sha256(weights.read_bytes()).hexdigest(),
        "python": platform.python_version(), "torch": torch.__version__,
        "ultralytics": ultralytics.__version__, "platform": platform.platform(),
        "preprocessing": "Input already 640x640; no padding; BGR to RGB; NCHW; float32 / 255",
        "input_shape": list(x.shape), "output_shape": list(predictions.shape),
        "dtype": "float32", "threads": 1, "conv_bn_fused": True,
        "warmup": args.warmup, "iterations": args.iterations,
        "median_ms": float(np.median(times)), "p90_ms": float(np.percentile(times, 90)), "times_ms": times,
        "reference_validation": {"passed": True, "max_absolute_error": max_error, "rtol": 1e-5, "atol": 1e-5},
    }
    for name, data in [("benchmark", metadata), ("layers", layers), ("detections", detections)]:
        (out / f"{name}.json").write_text(json.dumps(data, indent=2) + "\n")
    print(f"Validation passed; maximum absolute error: {max_error}")
    print(f"Output: {tuple(predictions.shape)}; median: {metadata['median_ms']:.3f} ms")
    print(f"Artifacts: {out}")


if __name__ == "__main__":
    main()
