"""Export full SPPF inputs, intermediate stages, weights and outputs on ECE006."""
import ctypes as ct
import hashlib
import json
from pathlib import Path
import socket
import sys

if socket.gethostname().split(".")[0] != "ece006":
    raise RuntimeError("Run this project script on ECE006")
import cv2
import numpy as np
import torch
from ultralytics import YOLO

root, destination, library = map(Path, sys.argv[1:4])
torch.set_num_threads(1)
torch.set_num_interop_threads(1)
model = YOLO(str(root / "yolov8n.pt")).model.cpu().float().eval()
model.fuse()
block = model.model[9]
assert isinstance(block.cv1.act, torch.nn.SiLU)
assert isinstance(block.cv2.act, torch.nn.SiLU)
assert not getattr(block, "add", False)
weights = [block.cv1.conv.weight, block.cv1.conv.bias,
           block.cv2.conv.weight, block.cv2.conv.bias]
weights = [p.detach().contiguous().numpy().astype("<f4") for p in weights]
images = sorted(p for p in (root / "test_data").iterdir()
                if p.suffix.lower() in {".jpg", ".jpeg", ".png"})[:8]
assert len(images) == 8
captured = []
hook = block.register_forward_hook(lambda module, args, result:
    captured.append((args[0].detach().clone(), result.detach().clone())))
records = []
with torch.inference_mode():
    for path in images:
        image = cv2.imread(str(path))
        assert image is not None and image.shape[:2] == (640, 640)
        x = torch.from_numpy(np.ascontiguousarray(image[:, :, ::-1].transpose(2,0,1))).unsqueeze(0).float() / 255
        captured.clear()
        model(x)
        assert len(captured) == 1
        x, y = captured[0]
        assert tuple(x.shape) == tuple(y.shape) == (1,256,20,20)
        a = block.cv1(x)
        stages = [a]
        for _ in range(3):
            stages.append(torch.nn.functional.max_pool2d(stages[-1],5,1,2))
        torch.testing.assert_close(block.cv2(torch.cat(stages,1)), y)
        records.append(np.concatenate([v.numpy().ravel() for v in [x,*stages,y]]).astype("<f4"))
hook.remove()
destination.parent.mkdir(parents=True, exist_ok=True)
with destination.open("wb") as file:
    for value in [*weights, *records]:
        assert np.isfinite(value).all()
        value.tofile(file)
fp = ct.POINTER(ct.c_float)
class Config(ct.Structure):
    _fields_ = [("cin",ct.c_int),("cout",ct.c_int)]
class Weights(ct.Structure):
    _fields_ = [(name,fp) for name in ("w1","b1","w2","b2")]
lib = ct.CDLL(str(library.resolve()))
lib.sppf_workspace_floats.argtypes = [ct.POINTER(Config),ct.c_int,ct.c_int]
lib.sppf_workspace_floats.restype = ct.c_size_t
lib.sppf_forward_f32.argtypes = [fp,fp,ct.c_int,ct.c_int,ct.c_int,ct.POINTER(Config),
                                ct.POINTER(Weights),fp,ct.c_size_t]
ptr = lambda a: a.ctypes.data_as(fp)
cfg = Config(256,256)
params = Weights(*[ptr(v) for v in weights])
scratch = np.empty(lib.sppf_workspace_floats(ct.byref(cfg),20,20),np.float32)
output = np.empty(102400,np.float32)
errors = []
for record in records:
    assert lib.sppf_forward_f32(ptr(record),ptr(output),1,20,20,ct.byref(cfg),
                                ct.byref(params),ptr(scratch),scratch.size) == 0
    expected = record[-102400:]
    np.testing.assert_allclose(output,expected,atol=2e-4,rtol=2e-4)
    np.testing.assert_allclose(scratch[:204800],record[102400:307200],atol=2e-4,rtol=2e-4)
    errors.append(float(np.max(np.abs(output-expected))))
metadata = {"images":[p.name for p in images],"input_shape":[1,256,20,20],
    "output_shape":[1,256,20,20],"hidden":128,"max_abs_errors":errors,
    "layout":"weights cv1_w,cv1_b,cv2_w,cv2_b; 8 records of x,A,B,C,D,y; little-endian FP32",
    "torch":torch.__version__,"checkpoint_sha256":hashlib.sha256((root/"yolov8n.pt").read_bytes()).hexdigest(),
    "data_sha256":hashlib.sha256(destination.read_bytes()).hexdigest()}
destination.with_suffix(".json").write_text(json.dumps(metadata,indent=2))
print("PASS 8 full real-image SPPF outputs and 32 intermediate tensors",json.dumps(metadata))
