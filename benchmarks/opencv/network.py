"""Export the project's seeded YOLOv8n and verify the OpenCV DNN output."""

import csv
import hashlib

import cv2
import numpy as np
import torch
from torch import nn

from baseline_layer_by_layer.model import LayerByLayerYOLOv8n


def prepare_network(root, output, seed):
    torch.set_num_threads(1)
    torch.manual_seed(seed)
    model = LayerByLayerYOLOv8n().eval()
    head = model.model[-1]
    # The DFL projection is a fixed bin index, independent of the seed.
    for layer in model.modules():
        if isinstance(layer, nn.Conv2d) and layer.weight.requires_grad:
            nn.init.kaiming_normal_(layer.weight, mode="fan_in", nonlinearity="relu")
            if layer.bias is not None:
                nn.init.zeros_(layer.bias)
    model.fuse()
    head.export = True
    head.format = "onnx"

    image_path = root / "test_data/1.jpg"
    image = cv2.imread(str(image_path))
    if image is None or image.shape != (640, 640, 3):
        raise ValueError(f"Expected a 640x640 BGR image at {image_path}")
    blob = cv2.dnn.blobFromImage(image, 1.0 / 255, swapRB=True)
    x = torch.from_numpy(blob)
    operations = []

    def count_convolution(layer, inputs, result):
        operations.append(2 * result.numel() * layer.weight[0].numel())

    hooks = [layer.register_forward_hook(count_convolution) for layer in model.modules()
             if isinstance(layer, nn.Conv2d) and layer is not head.dfl.conv]
    with torch.no_grad():
        reference = model(x).numpy()
    for hook in hooks:
        hook.remove()
    with (root / "computation reference/YOLOv8n-CONV-WORKLOADS.csv").open() as f:
        expected = [int(row["FLOPs_2_per_MAC"]) for row in csv.DictReader(f)]
    if sorted(operations) != sorted(expected):
        raise ValueError("Executed convolution shapes disagree with the workload table")

    onnx_path = output / "seeded-yolov8n.onnx"
    torch.onnx.export(model, (x,), str(onnx_path), opset_version=13, dynamo=False,
                      input_names=["images"], output_names=["predictions"])
    net = cv2.dnn.readNetFromONNX(str(onnx_path))
    net.setPreferableBackend(cv2.dnn.DNN_BACKEND_OPENCV)
    net.setPreferableTarget(cv2.dnn.DNN_TARGET_CPU)
    net.setInput(blob)
    prediction = net.forward()
    if prediction.shape != (1, 84, 8400) or not np.isfinite(prediction).all():
        raise ValueError("OpenCV produced an invalid prediction")
    np.testing.assert_allclose(prediction, reference, rtol=1e-4, atol=1e-4)
    errors = np.abs(prediction - reference)
    details = dict(seed=seed, learned_convolutions=len(operations),
                   useful_flops_per_forward=sum(operations),
                   max_abs_box_error_px=float(errors[:, :4].max()),
                   max_abs_score_error=float(errors[:, 4:].max()),
                   output_shape=list(prediction.shape),
                   image_sha256=hashlib.sha256(image_path.read_bytes()).hexdigest(),
                   onnx_sha256=hashlib.sha256(onnx_path.read_bytes()).hexdigest())
    return net, blob, details
