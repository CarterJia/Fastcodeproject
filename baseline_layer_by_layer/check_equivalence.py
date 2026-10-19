"""Diagnose block-level agreement against the checkpoint model."""
import benchmark
import torch
from ultralytics import YOLO
from model import LayerByLayerYOLOv8n

torch.set_num_threads(1)
ref = YOLO(str(benchmark.ROOT / "yolov8n.pt")).model.float().eval()
new = LayerByLayerYOLOv8n().eval()
new.load_state_dict(ref.state_dict())
for name, module in ref.named_modules():
    if isinstance(module, torch.nn.BatchNorm2d):
        print("Reference BN", name, module.eps, module.momentum)
        break
captured = {}
handles = [m.register_forward_hook(lambda m, i, o, idx=idx: captured.__setitem__(idx, o)) for idx, m in enumerate(ref.model)]
with torch.inference_mode():
    x = torch.rand(1, 3, 640, 640)
    ref(x)
    def compare(idx, layer, source, output):
        if isinstance(output, torch.Tensor):
            print(idx, (output - captured[idx]).abs().max().item())
    new(x, observer=compare)
for handle in handles:
    handle.remove()
