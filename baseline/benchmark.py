from pathlib import Path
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
OUT = ROOT / "baseline" / "artifacts"
OUT.mkdir(parents=True, exist_ok=True)

torch.set_num_threads(1)
torch.set_num_interop_threads(1)
torch.manual_seed(0)

weights = ROOT / "yolov8n.pt"
yolo = YOLO(str(weights))
model = yolo.model.cpu().float().eval()

# Fold batch normalization into convolution for inference.
model.fuse()

# Fixed synthetic input: NCHW, float32, values in [0, 1).
# Useful for initial timing and C/Python numerical comparisons.
x = torch.rand(1, 3, 640, 640)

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
