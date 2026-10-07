from pathlib import Path
import argparse
import cv2
import hashlib
import json
import platform
import time

import numpy as np
import torch

import os
from pathlib import Path

config_dir = Path(__file__).resolve().parent / ".config"
config_dir.mkdir(parents=True, exist_ok=True)
os.environ["YOLO_CONFIG_DIR"] = str(config_dir)

import ultralytics
from ultralytics import YOLO

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "baseline" / "artifacts" / "real_image"
OUT.mkdir(parents=True, exist_ok=True)

torch.set_num_threads(1)
torch.set_num_interop_threads(1)
torch.manual_seed(0)

weights = ROOT / "yolov8n.pt"
yolo = YOLO(str(weights))
model = yolo.model.cpu().float().eval()

# Fold batch normalization into convolution for inference.
model.fuse()

# Decode and preprocess once, outside the timed forward pass.
parser = argparse.ArgumentParser()
parser.add_argument("--image", type=Path, help="Image path; defaults to first test_data image")
args = parser.parse_args()
candidates = sorted(p for p in (ROOT / "test_data").iterdir()
                    if p.suffix.lower() in {".jpg", ".jpeg", ".png"})
image_path = args.image.resolve() if args.image else ((ROOT / "test_data" / "1.jpg") if (ROOT / "test_data" / "1.jpg").exists() else (candidates[0] if candidates else None))
if image_path is None:
    raise FileNotFoundError("No test images found in test_data")
image = cv2.imread(str(image_path))
if image is None:
    raise ValueError(f"Cannot decode image: {image_path}")
if image.shape[:2] != (640, 640):
    raise ValueError("Expected a pre-resized 640x640 image; resize it directly without padding.")
rgb_chw = np.ascontiguousarray(image[:, :, ::-1].transpose(2, 0, 1))
x = torch.from_numpy(rgb_chw).unsqueeze(0).float() / 255.0
print(f"Image: {image_path}")

warmup = 20
iterations = 100
times_ms = []

with torch.inference_mode():
    for _ in range(warmup):
        model(x)

    for _ in range(iterations):
        start = time.perf_counter_ns()
        output = model(x)
        times_ms.append((time.perf_counter_ns() - start) / 1e6)

# YOLOv8's normal eval forward returns predictions plus auxiliary outputs.
predictions = output[0] if isinstance(output, tuple) else output

np.save(OUT / "input.npy", x.numpy())
np.save(OUT / "output.npy", predictions.numpy())

metadata = {
    "image": str(image_path),
    "image_sha256": hashlib.sha256(image_path.read_bytes()).hexdigest(),
    "original_image_shape": list(image.shape),
    "preprocessing": "Pre-resized directly to 640x640 with Pillow bilinear; no padding; BGR to RGB; NCHW; float32 / 255",
    "python": platform.python_version(),
    "torch": torch.__version__,
    "ultralytics": ultralytics.__version__,
    "platform": platform.platform(),
    "weights_sha256": hashlib.sha256(weights.read_bytes()).hexdigest(),
    "input_shape": list(x.shape),
    "output_shape": list(predictions.shape),
    "dtype": "float32",
    "threads": torch.get_num_threads(),
    "conv_bn_fused": True,
    "warmup": warmup,
    "iterations": iterations,
    "median_ms": float(np.median(times_ms)),
    "p90_ms": float(np.percentile(times_ms, 90)),
    "times_ms": times_ms,
}

(OUT / "benchmark.json").write_text(json.dumps(metadata, indent=2))
print(f"Output shape: {tuple(predictions.shape)}")
print(f"Median: {metadata['median_ms']:.3f} ms")
print(f"P90:    {metadata['p90_ms']:.3f} ms")
print(f"Artifacts: {OUT}")

# Full prediction for visual inspection, outside the benchmark timer.
result = yolo.predict(source=image, device="cpu", imgsz=640, rect=False,
                      half=False, conf=0.25, iou=0.7, verbose=False, save=False)[0]
result.save(filename=str(OUT / "prediction.jpg"))
detections = [
    {"class_id": int(box.cls.item()), "class_name": result.names[int(box.cls.item())],
     "confidence": float(box.conf.item()), "xyxy": box.xyxy[0].tolist()}
    for box in result.boxes
]
(OUT / "detections.json").write_text(json.dumps(detections, indent=2))
print("Detections:", detections)
