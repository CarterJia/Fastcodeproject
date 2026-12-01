"""Pack a pretrained YOLOv8n checkpoint for the standalone C executable."""

import argparse
import csv
from pathlib import Path
from tempfile import NamedTemporaryFile

import torch
from ultralytics import YOLO


def export_weights(checkpoint, destination):
    if not checkpoint.is_file():
        raise FileNotFoundError(checkpoint)
    if checkpoint.resolve() == destination.resolve():
        raise ValueError("Choose a destination different from the input checkpoint")
    model = YOLO(str(checkpoint)).model.cpu().float().eval()
    model.fuse(verbose=False)
    table = Path(__file__).resolve().parents[1] / "computation reference/YOLOv8n-CONV-WORKLOADS.csv"
    with table.open(newline="") as source:
        layers = list(csv.DictReader(source))
    if len(layers) != 63:
        raise ValueError("Expected the 63 learned YOLOv8n convolutions")

    output = NamedTemporaryFile(dir=destination.parent, delete=False)
    temporary = Path(output.name)
    try:
        with output as out:
            for row in layers:
                module = model.model[int(row["top_module"])].get_submodule(row["operation"])
                conv = module if isinstance(module, torch.nn.Conv2d) else module.conv
                shape = tuple(int(row[key]) for key in
                              ("output_channels", "input_channels", "kernel_height", "kernel_width"))
                if tuple(conv.weight.shape) != shape or conv.bias is None:
                    raise ValueError(f"Incompatible convolution at {row['top_module']}.{row['operation']}")
                for tensor in (conv.weight, conv.bias):
                    tensor.detach().contiguous().numpy().astype("<f4", copy=False).tofile(out)
        temporary.replace(destination)
    finally:
        temporary.unlink(missing_ok=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkpoint", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    export_weights(args.checkpoint, args.destination)
