#!/usr/bin/env python3
"""Run the layer-by-layer PyTorch network on the bundled prepared input."""
import argparse
import csv
from pathlib import Path

import numpy as np
import torch

from model import LayerByLayerYOLOv8n


def load_weights(model, path):
    # File order: OIHW weights, then biases, for each convolution in the CSV.
    weights = np.fromfile(path, dtype='<f4')
    offset = 0
    with Path(__file__).with_name('conv_workloads.csv').open() as file:
        layers = list(csv.DictReader(file))

    with torch.no_grad():
        for layer in layers:
            block = model.model[int(layer['top_module'])]
            module = block.get_submodule(layer['operation'])
            conv = module if isinstance(module, torch.nn.Conv2d) else module.conv
            shape = tuple(int(layer[key]) for key in (
                'output_channels', 'input_channels', 'kernel_height', 'kernel_width'))
            if tuple(conv.weight.shape) != shape or conv.bias is None:
                raise ValueError('Convolution shape does not match the weight file')
            for parameter in (conv.weight, conv.bias):
                count = parameter.numel()
                values = weights[offset:offset + count].copy()
                parameter.copy_(torch.from_numpy(values).reshape(parameter.shape))
                offset += count
    if offset != weights.size:
        raise ValueError('Unexpected weight file length')


def main():
    root = Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--weights', type=Path, default=root / 'data/weights.f32')
    parser.add_argument('--input', type=Path, default=root / 'data/sample_nhwc.f32')
    parser.add_argument('--output', type=Path, default=Path('pytorch_predictions.f32'))
    parser.add_argument('--threads', type=int, default=4)
    args = parser.parse_args()
    if args.threads < 1:
        parser.error('--threads must be positive')
    torch.set_num_threads(args.threads)

    # BN is already folded into the bundled convolution weights and biases.
    model = LayerByLayerYOLOv8n().eval().fuse()
    load_weights(model, args.weights)
    model.to(memory_format=torch.channels_last)

    image = np.fromfile(args.input, dtype='<f4').reshape(1, 640, 640, 3)
    image = torch.from_numpy(image.transpose(0, 3, 1, 2).copy())
    image = image.contiguous(memory_format=torch.channels_last)
    with torch.inference_mode():
        predictions = model(image)[0]

    # C writes one candidate per row: xywh followed by 80 class probabilities.
    predictions[0].T.contiguous().numpy().astype('<f4').tofile(args.output)
    print('Wrote [8400,84] FP32 predictions to', args.output)


if __name__ == '__main__':
    main()
