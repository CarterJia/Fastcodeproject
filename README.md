# Fastcodeproject
The repo is on CMU 18645 project

yolov8


## Python baseline setup

The baseline uses Python 3.11, CPU-only PyTorch, and the pretrained
`yolov8n.pt` checkpoint included in this repository.

### 1. Clone the repository

```bash
git clone https://github.com/CarterJia/Fastcodeproject.git
cd Fastcodeproject
```

### 2. Create a virtual environment

Confirm Python 3.11 is installed:

```bash
python3.11 --version
```

Create and activate an environment in the project root:

```bash
python3.11 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
```

### 3. Install dependencies

Install the pinned dependencies, allowing pip to find the CPU-only
PyTorch packages:

```bash
python -m pip install -r requirements.txt \
    --extra-index-url https://download.pytorch.org/whl/cpu

python -m pip check
```

Verify the PyTorch installation:

```bash
python -c 'import torch; print("PyTorch:", torch.__version__); print("CUDA:", torch.version.cuda)'
```

For CPU-only PyTorch, CUDA should print `None`.

### 4. Run the baseline

From the project root:

```bash
export YOLO_CONFIG_DIR="$PWD/baseline/.config"
mkdir -p "$YOLO_CONFIG_DIR"

OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 python baseline/benchmark.py
```

The configuration directory is kept inside the project to avoid writing
to the remote account's home-directory quota.

The benchmark uses YOLOv8n with FP32 inputs of shape `1 × 3 × 640 × 640`
and one CPU thread. It performs 20 warm-up iterations and 100 timed
iterations.

Generated files appear in `baseline/artifacts/`:

- `input.npy`: input tensor for numerical comparisons.
- `output.npy`: reference predictions before nonmaximum suppression.
- `benchmark.json`: timings, package versions, and checkpoint checksum.

Timing covers the model forward pass, including detection-head decoding.
It excludes image preprocessing, nonmaximum suppression, model loading,
and file writes. The synthetic input is for initial timing and numerical
checks, not detection-accuracy evaluation.

### Subsequent sessions

Activate the existing environment and run from the project root:

```bash
source .venv/bin/activate
export YOLO_CONFIG_DIR="$PWD/baseline/.config"
OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 python baseline/benchmark.py
```

Use the committed requirements and checkpoint for comparisons. Record
the CPU model when reporting performance; timings from different machines
are not directly comparable.
