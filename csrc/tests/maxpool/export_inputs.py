"""Export actual SPPF pooling inputs and PyTorch outputs from eight images."""
import hashlib
import json
import os
from pathlib import Path
import sys

os.environ.setdefault("YOLO_CONFIG_DIR", str(Path.cwd() / "yolo-config"))
import cv2
import numpy as np
import torch
from ultralytics import YOLO

root, output = map(Path, sys.argv[1:3])
if not (root / "yolov8n.pt").is_file() or not (root / "test_data").is_dir():
    raise FileNotFoundError("Provide the repository checkpoint and test_data; do not download replacements")
torch.set_num_threads(1)
model = YOLO(str(root / "yolov8n.pt")).model.cpu().float().eval()
model.fuse()
images = sorted(p for p in (root / "test_data").iterdir()
                if p.suffix.lower() in {".jpg", ".png", ".jpeg"})[:8]
if len(images) != 8:
    raise RuntimeError("Eight real images required")
captured = []
handle = model.model[9].cv1.register_forward_hook(
    lambda module, inputs, result: captured.append(result.detach().clone()))
records = []
with torch.inference_mode():
    for path in images:
        image = cv2.imread(str(path))
        if image is None or image.shape[:2] != (640, 640):
            raise ValueError(f"Expected existing 640x640 image: {path}")
        tensor = torch.from_numpy(np.ascontiguousarray(
            image[:, :, ::-1].transpose(2, 0, 1))).unsqueeze(0).float() / 255
        captured.clear()
        model(tensor)
        if len(captured) != 1 or tuple(captured[0].shape) != (1,128,20,20):
            raise ValueError("Unexpected SPPF activation shape")
        stages = [captured[0]]
        for _ in range(3):
            stages.append(torch.nn.functional.max_pool2d(stages[-1],5,1,2))
        records.append(torch.stack(stages).numpy())
handle.remove()
array = np.asarray(records, dtype="<f4")
if not np.isfinite(array).all():
    raise ValueError("Non-finite activation")
array.tofile(output)
metadata = {"images": [str(p) for p in images], "shape": list(array.shape),
            "checkpoint_sha256": hashlib.sha256((root/"yolov8n.pt").read_bytes()).hexdigest(),
            "data_sha256": hashlib.sha256(output.read_bytes()).hexdigest(),
            "layout": "image, stage (X0,X1,X2,X3), N,C,H,W; little-endian FP32"}
output.with_suffix(".json").write_text(json.dumps(metadata,indent=2))
print(json.dumps(metadata))
