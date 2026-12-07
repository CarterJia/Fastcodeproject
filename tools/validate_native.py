"""Check and time a native YOLOv8n forward pass on checkpoint-backed images."""

import argparse
import csv
import os
from pathlib import Path
from statistics import median
import subprocess

import numpy as np
from PIL import Image
import torch
from ultralytics import YOLO

from export_weights import export_weights


def load_input(path):
    with Image.open(path) as image:
        if image.size != (640, 640):
            raise ValueError(f"Expected a pre-resized 640x640 image: {path}")
        rgb = np.asarray(image.convert("RGB"))
    return torch.from_numpy(np.ascontiguousarray(rgb.transpose(2, 0, 1))).unsqueeze(0).float() / 255


def compare(directory, name, reference, atol, rtol):
    actual = np.fromfile(directory / f"{name}.f32", dtype="<f4").reshape(reference.shape)
    delta = np.abs(actual - reference)
    return {"layer": name, "max_abs": float(delta.max()),
            "out_of_tolerance": int(np.count_nonzero(~np.isclose(actual, reference, atol=atol, rtol=rtol)))}


def validate(executable, weights, image_dir, image, features, prediction, cpu_list, trials):
    all_checks = []
    for threads in (1, 2, 4):
        output = image_dir / f"t{threads}"
        output.mkdir(exist_ok=True)
        env = dict(os.environ, OMP_NUM_THREADS=str(threads), OMP_DYNAMIC="FALSE",
                   OMP_PLACES="cores", OMP_PROC_BIND="close", OMP_WAIT_POLICY="PASSIVE")
        command = ["taskset", "-c", ",".join(cpu_list[:threads]), str(executable),
                   str(weights), str(image_dir / "input.f32"), str(output), str(trials)]
        result = subprocess.run(command, check=True, capture_output=True, text=True, env=env)
        times = [float(line) for line in result.stdout.splitlines()]
        if len(times) != trials:
            raise RuntimeError(f"Expected {trials} timing samples, got {len(times)}")
        with (output / "timings.csv").open("w", newline="") as file:
            writer = csv.writer(file)
            writer.writerow(("trial", "ms"))
            writer.writerows(enumerate(times, start=1))
        checks = [compare(output, f"feature-{i:02d}", tensor, atol=5e-4, rtol=5e-4)
                  for i, tensor in enumerate(features)]
        actual = np.fromfile(output / "predictions.f32", dtype="<f4").reshape(1, 84, 8400)
        for name, region, atol, rtol in (("boxes", slice(0, 4), 2e-3, 1e-5),
                                        ("scores", slice(4, 84), 2e-4, 2e-4)):
            ref = prediction[:, region]
            got = actual[:, region]
            checks.append({"layer": name, "max_abs": float(np.max(np.abs(got - ref))),
                           "out_of_tolerance": int(np.count_nonzero(~np.isclose(got, ref, atol=atol, rtol=rtol)))})
        bad = [row for row in checks if row["out_of_tolerance"]]
        print(f"{image.name} {threads}T {median(times):.3f} ms "
              f"box max={checks[-2]['max_abs']:.5g} score max={checks[-1]['max_abs']:.5g} "
              f"{'FAIL first=' + bad[0]['layer'] if bad else 'PASS'}", flush=True)
        all_checks.extend(dict(image=image.name, threads=threads, median_ms=median(times), **row)
                          for row in checks)
    return all_checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("executable", type=Path)
    parser.add_argument("results", type=Path)
    parser.add_argument("images", type=Path, nargs="+")
    parser.add_argument("--checkpoint", type=Path, default=Path("yolov8n.pt"))
    parser.add_argument("--cpus", default="2,4,6,8")
    parser.add_argument("--trials", type=int, default=7)
    args = parser.parse_args()
    cpu_list = args.cpus.split(",")
    if len(cpu_list) != 4 or len(set(cpu_list)) != 4 or args.trials < 1:
        parser.error("Use four distinct CPU IDs and at least one trial")
    if len({image.stem for image in args.images}) != len(args.images):
        parser.error("Image basenames must be distinct for separate output directories")
    torch.set_num_threads(1)
    torch.set_num_interop_threads(1)
    args.results.mkdir(parents=True, exist_ok=True)
    weights = args.results / "weights.f32"
    export_weights(args.checkpoint, weights)
    model = YOLO(str(args.checkpoint)).model.cpu().float().eval()
    model.fuse(verbose=False)
    observed = {}
    for index, module in enumerate(model.model[:22]):
        module.register_forward_hook(lambda _, args, output, i=index:
                                     observed.__setitem__(i, output.detach().numpy()))
    all_checks = []
    with torch.inference_mode():
        for image in args.images:
            image_dir = args.results / image.stem
            image_dir.mkdir(exist_ok=True)
            data = load_input(image)
            data.numpy().astype("<f4", copy=False).tofile(image_dir / "input.f32")
            observed.clear()
            prediction = model(data)[0].numpy()
            if prediction.shape != (1, 84, 8400) or len(observed) != 22:
                raise RuntimeError("Expected fixed YOLOv8n features and predictions")
            all_checks.extend(validate(args.executable.resolve(), weights, image_dir, image,
                                       [observed[i] for i in range(22)], prediction,
                                       cpu_list, args.trials))
    with (args.results / "comparison.csv").open("w", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=list(all_checks[0]))
        writer.writeheader()
        writer.writerows(all_checks)
    return int(any(check["out_of_tolerance"] for check in all_checks))


if __name__ == "__main__":
    raise SystemExit(main())
