# Fastcodeproject
CMU 18-645 project: implementing and optimizing YOLOv8n inference kernels in C.

## Repository Structure

```text
Fastcodeproject/
├── baseline/                       # Original Python/Ultralytics baseline
├── baseline_layer_by_layer/         # Explicit 23-block Python reference model
├── computation reference/          # Architecture, formulas, source snapshot, workloads
├── csrc/                           # Team C11 implementation skeleton
│   ├── include/
│   │   ├── tensor.h                # Shared tensor type and layout contract
│   │   ├── kernels.h               # Kernel declarations and proposed contracts
│   │   ├── blocks.h                # Convenience include for layer headers
│   │   ├── conv.h                  # Chris: existing convolution ABI (unchanged)
│   │   ├── conv_block.h            # Conv block interface placeholder
│   │   ├── c2f.h, upsample.h       # Carter: layer interface placeholders
│   │   ├── maxpool.h               # Ray: checked max-pool API and workspace sizing
│   │   ├── sppf.h, concat.h        # Ray: SPPF API and Concat placeholder
│   │   ├── detect.h                # Detect interface placeholder; owner TBD
│   │   ├── model.h                 # Placeholder for full-model interfaces
│   │   └── io.h                    # Placeholder for data-loading interfaces
│   ├── main.c                      # Program entry point
│   ├── model.c                     # Planned layer scheduling and skip connections
│   ├── blocks.c                    # Compatibility placeholder; assembly is in layers/
│   ├── layers/                     # One implementation per layer type
│   │   ├── conv_block.c            # Chris: Conv composition; reuses kernels/conv.c
│   │   ├── c2f.c                   # Carter: C2f and internal Bottlenecks
│   │   ├── upsample.c              # Carter: nearest-neighbor upsampling
│   │   ├── maxpool.c               # Ray: max-pool validation and kernel dispatch
│   │   ├── sppf.c                  # Ray: SPPF composition
│   │   ├── concat.c                # Ray: channel concatenation
│   │   └── detect.c                # Detect composition; owner TBD
│   ├── tensor.c                    # Planned tensor allocation and release
│   ├── io.c                        # Planned weight and input loading
│   ├── kernels/
│   │   ├── conv.c                  # Chris: convolution plus bias
│   │   ├── maxpool.c               # Ray: AVX2 separable 5x5 max pooling
│   │   ├── dfl.c                   # Detect: softmax and weighted sum; owner TBD
│   │   ├── silu.c                  # Shared Conv-block activation
│   │   ├── sigmoid.c               # Detect: class sigmoid; owner TBD
│   │   ├── residual.c              # Carter: residual addition
│   │   └── decode.c                # Detect: box decoding; owner TBD
│   ├── tests/
│   │   ├── conv/                  # Existing standalone Conv tests; unchanged
│   │   ├── conv_microkernel/      # Existing AVX-512 microkernel tests; unchanged
│   │   ├── c2f/                   # Carter: reserved for layer tests
│   │   └── sppf/                  # Ray: reserved for layer tests
│   └── README.md                   # C development and integration guide
├── tests/                          # Correctness-test entry points (currently skipped)
├── benchmarks/                     # Kernel and full-model benchmark placeholders
├── tools/
│   ├── export_weights.py           # Placeholder for exporting BN-folded weights
│   └── export_test_vectors.py      # Placeholder for exporting inputs/reference outputs
├── test_data/                      # Input images for the Python baselines
├── yolov8n.pt                      # Pretrained checkpoint used by Python
├── requirements.txt                # Pinned Python dependencies
├── Makefile                        # Build C programs, tests, and benchmarks
├── artifacts/                      # Generated exports/results; ignored by Git
└── build/                          # Generated compilation outputs; ignored by Git
```

The planned C call hierarchy is `main.c → model.c → layers/*.c → kernels/*.c`.
Each layer type is reused at all matching positions in the model. The planned
shared implementation uses Conv blocks in C2f/SPPF and Ray's concat layer in
C2f; the current C2f scalar reference is independent of these shared kernels.
`blocks.h` collects the
layer headers, while `blocks.c` remains a compatibility placeholder. Headers declare
shared interfaces, while `.c` files implement them and are compiled and linked
by the Makefile. All kernels use C, and code comments use English.

The Python baselines provide reference behavior. The planned export tools will
produce weights and test vectors for the C implementation; C does not directly
load the `.pt` checkpoint. Model assembly, memory management, export/loading,
testing, and benchmarking are shared integration tasks that need assigned owners.

**Current status:** Chris's `kernels/conv.c` contains an AVX-512 convolution
implementation with its public ABI in `include/conv.h` and standalone tests in
`csrc/tests/conv/` and `csrc/tests/conv_microkernel/`. These paths and workflows
are preserved. `csrc/layers/c2f.c` now provides an independent scalar correctness
baseline, with a caller-owned-buffer API in `csrc/include/c2f.h` and PyTorch
comparison tests in [csrc/tests/c2f](csrc/tests/c2f/README.md). Ray's AVX2 separable
max-pool kernel and AVX2/FMA SPPF layer use caller-owned scratch. Other kernels and
layers, full-model inference, and export tools remain scaffolding. Shared
integration interfaces still need to be agreed; activations use FP32 NCHW.

On ECE006 (`ece006.ece.local.cmu.edu`), the Linux AVX2 project machine, from the repository root:

```bash
make                    # Build the C skeleton, including layers/
./build/yolov8n --help   # Display the skeleton status
make test               # Currently reports five skipped integration test suites
make benchmarks         # Build benchmark placeholders; no timing results yet
```

The existing Conv source uses x86 intrinsics and does not build natively on
ARM Macs. Its numerical tests are separate from the root `make test`; see
[csrc/tests/conv/README.md](csrc/tests/conv/README.md) and
[csrc/tests/conv_microkernel/README.md](csrc/tests/conv_microkernel/README.md).

See [csrc/README.md](csrc/README.md) for ownership, interface conventions, and
the development sequence. Generated `build/` and `artifacts/` directories are
not tracked and may be absent in a fresh clone.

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
OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 python baseline/benchmark.py
```

The benchmark uses YOLOv8n with FP32 inputs of shape `1 × 3 × 640 × 640`
and one CPU thread. It performs 20 warm-up iterations and 100 timed
iterations.

Generated files appear in `baseline/artifacts/`:

- `input.npy`: input tensor for numerical comparisons.
- `output.npy`: reference predictions before nonmaximum suppression.
- `benchmark.json`: timings, package versions, and checkpoint checksum.
- `real_image`: contains prediction.jpg with bounding boxes and classifications drawn.

Timing covers the model forward pass, including detection-head decoding.
It excludes image preprocessing, nonmaximum suppression, model loading,
and file writes. The synthetic input is for initial timing and numerical
checks, not detection-accuracy evaluation.

### Subsequent sessions

Activate the existing environment and run from the project root:

```bash
source .venv/bin/activate
OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 python baseline/benchmark.py
```

Use the committed requirements and checkpoint for comparisons. Record
the CPU model when reporting performance; timings from different machines
are not directly comparable.

## YOLOv8n: Layer Structure and Internal Computations

This reference describes the inference workload as **top-level layers → internal computations → reusable kernels**. Layer indices refer to modules 0–22 in the official YAML. They are not the number of expanded PyTorch submodules, and they do not imply one kernel per layer.

## 1. Scope and References

- Model: standard YOLOv8n detection, 80 classes, `reg_max=16`, ordinary one-to-many detection with the legacy Detect head.
- Input: `[1,3,640,640]`, NCHW, FP32; one CPU thread.
- Baseline execution: `eval()`, `model.fuse()`, and `model(x)` without gradients in [baseline/benchmark.py](baseline/benchmark.py).
- Output: `[1,84,8400]` before NMS. The first four channels contain `(cx,cy,w,h)` in model-input coordinates; the remaining 80 contain independent class probabilities. There is no additional objectness channel.
- Timing includes the model forward pass and decoding. It excludes image preprocessing, NMS, model loading, BN folding, and file writes. For the fixed input shape, the anchor grid is constructed and cached during warm-up.
- Source baseline: Ultralytics commit `ce1399439b93c490b648b55dedd0a6334f0199da`. This document follows the repository's pinned snapshot rather than tracking upstream main automatically.

References: [model YAML](computation%20reference/ultralytics/cfg/models/v8/yolov8.yaml), [model construction and scheduling](computation%20reference/ultralytics/nn/tasks.py), [convolution workload table](computation%20reference/YOLOv8n-CONV-WORKLOADS.csv), and [full computation reference](computation%20reference/YOLOv8-Architecture-and-Computation.md).

This specification is derived from source inspection and shape calculations. No layer-by-layer checkpoint execution was performed for this documentation work; runtime validation with the actual weights remains necessary.

### 1.1 Interpreting the Course Diagram

- The diagram's base channel counts 64/128/256/512/1024 become 16/32/64/128/256 after width scaling for the n model.
- C2f base repeat counts 3/6 become 1/2 after depth scaling. These count internal Bottlenecks, not repeated complete C2f modules.
- Backbone C2f layers 2, 4, 6, and 8 enable residual connections; Neck C2f layers 12, 15, 18, and 21 do not.
- This document calls layers 0–9 the Backbone, 10–21 the Neck, and 22 Detect. The official YAML groups layers 10–22 under `head`.

### 1.2 Computation Conventions

`ConvAct(Cin→Cout,k,s)` denotes `Conv2d + folded bias + SiLU`, where `SiLU(z)=z/(1+exp(-z))`. All learned convolutions are dense, with groups=1 and dilation=1. A 3×3 convolution uses zero padding=1; a 1×1 convolution uses padding=0.

BN is folded before inference: `a=gamma/sqrt(running_var+eps)`, `W'=a*W`, and `b'=beta+a*(b-running_mean)`, with b=0 if the original convolution has no bias. BN is no longer evaluated separately for each image.

`LinearConv` denotes a final prediction convolution with bias and no BN or SiLU. Residual addition must follow the activation: `x + SiLU(Conv(...)+bias)`, not addition inside SiLU.

## 2. Top-Level Layer Overview

All shapes include the batch dimension. Multiple inputs are concatenated in the listed order; `Input` denotes the original model input tensor.

| Layer | Region | Module | Input sources | Output shape | Internal Bottlenecks / residual |
|---:|---|---|---|---|---|
| 0 | Backbone | Conv | Input | `[1,16,320,320]` | — |
| 1 | Backbone | Conv | 0 | `[1,32,160,160]` | — |
| 2 | Backbone | C2f | 1 | `[1,32,160,160]` | 1 / Yes |
| 3 | Backbone | Conv | 2 | `[1,64,80,80]` | — |
| 4 | Backbone | C2f | 3 | `[1,64,80,80]` | 2 / Yes |
| 5 | Backbone | Conv | 4 | `[1,128,40,40]` | — |
| 6 | Backbone | C2f | 5 | `[1,128,40,40]` | 2 / Yes |
| 7 | Backbone | Conv | 6 | `[1,256,20,20]` | — |
| 8 | Backbone | C2f | 7 | `[1,256,20,20]` | 1 / Yes |
| 9 | Backbone | SPPF | 8 | `[1,256,20,20]` | — |
| 10 | Neck | Upsample | 9 | `[1,256,40,40]` | — |
| 11 | Neck | Concat | 10, 6 | `[1,384,40,40]` | — |
| 12 | Neck | C2f | 11 | `[1,128,40,40]` | 1 / No |
| 13 | Neck | Upsample | 12 | `[1,128,80,80]` | — |
| 14 | Neck | Concat | 13, 4 | `[1,192,80,80]` | — |
| 15 | Neck | C2f | 14 | `[1,64,80,80]` | 1 / No |
| 16 | Neck | Conv | 15 | `[1,64,40,40]` | — |
| 17 | Neck | Concat | 16, 12 | `[1,192,40,40]` | — |
| 18 | Neck | C2f | 17 | `[1,128,40,40]` | 1 / No |
| 19 | Neck | Conv | 18 | `[1,128,20,20]` | — |
| 20 | Neck | Concat | 19, 9 | `[1,384,20,20]` | — |
| 21 | Neck | C2f | 20 | `[1,256,20,20]` | 1 / No |
| 22 | Detect | Detect | 15, 18, 21 | `[1,84,8400]` | — |

## 3. Internal Computations by Layer Type

This section covers all six top-level module types in the YAML: **Conv, C2f, SPPF, Upsample, Concat, and Detect**. Bottleneck is expanded within C2f, and DFL within Detect. Code blocks contain key source excerpts. The accompanying formulas describe the current YOLOv8n configuration; they do not imply that upstream code already fuses these operations into one kernel.

The goal is to identify computations for our own implementation. Python call counts do not determine the required number of kernels, and optimizing a composite module is different from optimizing a single primitive.

### 3.1 Conv: Convolution, Bias, and SiLU

**Used in:** top-level layers 0, 1, 3, 5, 7, 16, and 19; also inside C2f, SPPF, and Detect.

**Source inspected:** `Conv.__init__`, `forward`, and `forward_fuse` in [conv.py](computation%20reference/ultralytics/nn/modules/conv.py), lines 48–98; `BaseModel.fuse` in [tasks.py](computation%20reference/ultralytics/nn/tasks.py), lines 243–280.

```python
self.conv = nn.Conv2d(c1, c2, k, s, autopad(k, p, d), groups=g, dilation=d, bias=False)
self.bn = nn.BatchNorm2d(c2)
self.act = self.default_act if act is True else act if isinstance(act, nn.Module) else nn.Identity()

# Ordinary forward
return self.act(self.bn(self.conv(x)))

# forward_fuse: BN has been folded into the convolution parameters
return self.act(self.conv(x))
```

The default activation is `nn.SiLU()`. Since the baseline calls `model.fuse()`, the per-image computation is:

```text
X → Conv2d(W', bias') → SiLU → Y
```

For dense convolution with groups=1 and dilation=1, each output element is:

```text
Z[n,o,h,w] = bias[o]
            + Σc Σu Σv W[o,c,u,v] * X[n,c,h*s+u-p,w*s+v-p]
Y[n,o,h,w] = Z[n,o,h,w] / (1 + exp(-Z[n,o,h,w]))
```

Here c ranges over input channels, and u/v over the k×k kernel. Out-of-bounds input values are zero. PyTorch Conv2d uses the cross-correlation convention above, without spatially reversing the weights. The 1×1 and 3×3 cases are parameterizations of the same operation and can share an interface.

| Use in this model | k / stride / padding | Activation |
|---|---|---|
| Seven standalone Conv layers | 3 / 2 / 1 | SiLU |
| 1×1 Conv inside C2f and SPPF | 1 / 1 / 0 | SiLU |
| 3×3 Conv inside Bottleneck and Detect branches | 3 / 1 / 1 | SiLU |
| Final `nn.Conv2d` in Detect branches | 1 / 1 / 0 | None; bias only |

The last row uses `nn.Conv2d` directly rather than the `Conv` wrapper. The model has 63 learned convolutions: 57 with SiLU and six linear prediction convolutions. DFL's fixed projection is described in Section 3.6.

### 3.2 C2f: Branches, Sequential Bottlenecks, Concatenation, and Projection

**Used in:** layers 2, 4, 6, 8, 12, 15, 18, and 21.

**Source inspected:** `C2f` (lines 291–322) and `Bottleneck` (lines 460–482) in [block.py](computation%20reference/ultralytics/nn/modules/block.py).

```python
# C2f construction
self.c = int(c2 * e)
self.cv1 = Conv(c1, 2 * self.c, 1, 1)
self.cv2 = Conv((2 + n) * self.c, c2, 1)
self.m = nn.ModuleList(
    Bottleneck(self.c, self.c, shortcut, g, k=((3, 3), (3, 3)), e=1.0)
    for _ in range(n)
)

# C2f.forward
y = list(self.cv1(x).chunk(2, 1))
y.extend(m(y[-1]) for m in self.m)
return self.cv2(torch.cat(y, 1))
```

Here n is the number of internal Bottlenecks, and `self.c` is the hidden channel count. C2f uses the default `e=0.5` in this model:

1. `cv1`: 1×1 Conv + SiLU, converting Cin channels to 2c.
2. `chunk(2,1)`: split equally along channels into A and B0, each with c channels.
3. Compute `B1=M0(B0)`, `B2=M1(B1)`, and so on. As the list grows, `y[-1]` changes. The Bottlenecks are sequential; they do not all read B0.
4. Concatenate `[A,B0,B1,...,Bn]` along channels, producing `(2+n)c` channels.
5. `cv2`: 1×1 Conv + SiLU, projecting `(2+n)c` channels to Cout.

Bottleneck's forward expression is:

```python
return x + self.cv2(self.cv1(x)) if self.add else self.cv2(self.cv1(x))
```

Both convolutions in these Bottlenecks are **3×3, stride=1, padding=1, each followed by SiLU**:

```text
T = SiLU(Conv3x3(B))
U = SiLU(Conv3x3(T))
B_next = B + U       # shortcut=True and matching input/output channels
B_next = U           # no shortcut
```

The C2f parameters below preserve H and W:

| Layer | Cin→Cout | Hidden c | Bottlenecks n | Shortcut | Concat channels | Learned Conv count |
|---:|---|---:|---:|---|---:|---:|
| 2 | 32→32 | 16 | 1 | True | 48 | 4 |
| 4 | 64→64 | 32 | 2 | True | 128 | 6 |
| 6 | 128→128 | 64 | 2 | True | 256 | 6 |
| 8 | 256→256 | 128 | 1 | True | 384 | 4 |
| 12 | 384→128 | 64 | 1 | False | 192 | 4 |
| 15 | 192→64 | 32 | 1 | False | 96 | 4 |
| 18 | 192→128 | 64 | 1 | False | 192 | 4 |
| 21 | 384→256 | 128 | 1 | False | 384 | 4 |

**Dependencies:** splitting can be represented through views or indexing. Each Bi is needed for the final projection as well as the next Bottleneck. Residual addition follows the second SiLU. Nonlinearities between convolutions prevent collapsing their weights into a single convolution.

**Difference from a single Conv:** C2f can reuse Conv implementations, but module-level optimization also concerns data reuse across consecutive convolutions and the final projection of multiple branches. For example, partitioning the final weights by input channels allows `Z=WA*A+WB0*B0+...+WBn*Bn+bias`, followed by one SiLU, without materializing concat. Activating each partial contribution before summing changes the computation. This is an optimization opportunity, not an existing upstream fusion.

### 3.3 SPPF: Three Sequential Max Pools and Multi-Scale Concatenation

**Used in:** layer 9.

**Source inspected:** `SPPF` in [block.py](computation%20reference/ultralytics/nn/modules/block.py), lines 211–240, and the legacy SPPF activation restoration in [tasks.py](computation%20reference/ultralytics/nn/tasks.py), lines 2229–2231.

```python
# Key construction statements
c_ = c1 // 2
self.cv1 = Conv(c1, c_, 1, 1, act=False)
self.cv2 = Conv(c_ * (n + 1), c2, 1, 1)
self.m = nn.MaxPool2d(kernel_size=k, stride=1, padding=k // 2)

# SPPF.forward
y = [self.cv1(x)]
y.extend(self.m(y[-1]) for _ in range(getattr(self, "n", 3)))
y = self.cv2(torch.cat(y, 1))
return y + x if getattr(self, "add", False) else y
```

The shared constructor's `act=False` does not describe the final standard-v8 configuration. Its YAML arguments are `[1024,5]`; the compatibility branch runs `block.cv1.act = Conv.default_act`, restoring the first SiLU. This model uses n=3 and shortcut=False, so there is no final residual addition.

| Step | Computation | Output shape |
|---|---|---|
| Input X | From layer 8 | `[1,256,20,20]` |
| X0 | 1×1 Conv + SiLU, 256→128 | `[1,128,20,20]` |
| X1 | MaxPool5×5(X0) | `[1,128,20,20]` |
| X2 | MaxPool5×5(X1) | `[1,128,20,20]` |
| X3 | MaxPool5×5(X2) | `[1,128,20,20]` |
| Concatenate | Concat(X0,X1,X2,X3), dim=1 | `[1,512,20,20]` |
| Output | 1×1 Conv + SiLU, 512→256 | `[1,256,20,20]` |

Each pooling operation computes spatial maxima independently per channel:

```text
P(X)[n,c,h,w] = max X[n,c,h+dh,w+dw]
               dh,dw ∈ {-2,-1,0,1,2}
```

Stride is 1 and padding is 2. Out-of-bounds values are treated as negative infinity or excluded, not zero: inputs can be negative. The sequential pools cover effective 5×5, 9×9, and 13×13 neighborhoods of X0. They are not three identical pools applied directly to X0.

**Computations:** two 1×1 convolutions, two SiLU activations, three max pools, and one concat.

**Composite optimization opportunities:** reuse inputs across sliding windows, reuse intermediate results across pooling stages, and let the final projection read all four branches directly. Tiling across pooling stages must preserve required halo data; adjacent tiles are not independent. These are design opportunities whose benefits require measurement.

### 3.4 Upsample: Nearest-Neighbor Spatial Replication

**Used in:** layers 10 and 13.

**Source inspected:** both `nn.Upsample` entries in [yolov8.yaml](computation%20reference/ultralytics/cfg/models/v8/yolov8.yaml) and the `nn.*` resolution in `parse_model` in [tasks.py](computation%20reference/ultralytics/nn/tasks.py):

```yaml
- [-1, 1, nn.Upsample, [None, 2, "nearest"]]
```

This constructs `nn.Upsample(size=None, scale_factor=2, mode="nearest")`. It is not an Ultralytics-defined class; its low-level implementation is not included in this repository.

The matching PyTorch v2.14.1 sources were also inspected: [Upsample.forward](https://github.com/pytorch/pytorch/blob/v2.14.1/torch/nn/modules/upsampling.py) calls `F.interpolate`, while [nearest_idx in UpSample.h](https://github.com/pytorch/pytorch/blob/v2.14.1/aten/src/ATen/native/UpSample.h) shifts the output index right by one when the output size is twice the input size. The required computation is:

```text
Y[n,c,h,w] = X[n,c,h//2,w//2]
```

Each input element is replicated into a 2×2 output region. There are no weights, multiply-accumulates, BN, or activation.

| Layer | Input | Output |
|---:|---|---|
| 10 | `[1,256,20,20]` | `[1,256,40,40]` |
| 13 | `[1,128,40,40]` | `[1,128,80,80]` |

This layer primarily performs indexing and data movement. Nearest-neighbor ×2 must not be replaced by bilinear interpolation.

### 3.5 Concat: Concatenation Along a Specified Dimension

**Used in:** top-level layers 11, 14, 17, and 20. C2f, SPPF, and Detect also call `torch.cat` internally.

**Source inspected:** `Concat` in [conv.py](computation%20reference/ultralytics/nn/modules/conv.py), lines 625–650:

```python
self.d = dimension

# forward
return torch.cat(x, self.d)
```

All four top-level Concat entries have YAML arguments `[1]`: concatenation along the channel dimension of NCHW. Input order must be preserved.

| Layer | Input order | Channel calculation | H×W |
|---:|---|---|---|
| 11 | Layers 10, 6 | 256+128=384 | 40×40 |
| 14 | Layers 13, 4 | 128+64=192 | 80×80 |
| 17 | Layers 16, 12 | 64+128=192 | 40×40 |
| 20 | Layers 19, 9 | 128+256=384 | 20×20 |

For two inputs:

```text
Y[n,c,h,w] = A[n,c,h,w]             if c < CA
Y[n,c,h,w] = B[n,c-CA,h,w]          otherwise
```

This copies data; it is not addition and performs no multiply-accumulates. For batch=1 with contiguous NCHW inputs, top-level channel concat can copy whole input blocks consecutively.

Detect also concatenates `[1,C,N_i]` tensors along the final candidate dimension. P3/P4/P5 must be placed consecutively within each channel; simply appending the three complete tensors is incorrect. C2f and SPPF concatenation orders are defined in Sections 3.2 and 3.3.

### 3.6 Detect: Prediction Branches, DFL, Box Decoding, and Class Probabilities

**Used in:** layer 22, with inputs from layers 15, 18, and 21, corresponding to P3/P4/P5.

**Source inspected:** `Detect.__init__`, `forward_head`, `forward`, `_inference`, `_get_decode_boxes`, and `decode_bboxes` in [head.py](computation%20reference/ultralytics/nn/modules/head.py); `DFL` in [block.py](computation%20reference/ultralytics/nn/modules/block.py), lines 60–81; and `make_anchors`/`dist2bbox` in [tal.py](computation%20reference/ultralytics/utils/tal.py), lines 428–476. The legacy selection in `parse_model` was also checked: standard v8 retains legacy=True, uses dense class branches, and has no one-to-one head.

#### 3.6.1 Box and Class Convolution Branches at Three Scales

Both the box branch and the legacy class branch are constructed as `Conv → Conv → nn.Conv2d`. The first two convolutions use SiLU; the final 1×1 convolution has bias but no SiLU.

| Scale | Input shape | Box branch channels | Class branch channels |
|---|---|---|---|
| P3 | `[1,64,80,80]` | 64→64→64→64 | 64→80→80→80 |
| P4 | `[1,128,40,40]` | 128→64→64→64 | 128→80→80→80 |
| P5 | `[1,256,20,20]` | 256→64→64→64 | 256→80→80→80 |

The three arrows in each branch represent **3×3, 3×3, and 1×1** convolutions. All use stride=1; the 3×3 convolutions use padding=1. There are 18 learned convolutions across the three scales. Box and class branches at a given scale are independent, not sequential.

Key forward statements:

```python
boxes = torch.cat([box_head[i](x[i]).view(bs, 4 * self.reg_max, -1)
                   for i in range(self.nl)], dim=-1)
scores = torch.cat([cls_head[i](x[i]).view(bs, self.nc, -1)
                    for i in range(self.nl)], dim=-1)
```

After flattening spatial dimensions, each branch concatenates scales in P3/P4/P5 order: `80*80+40*40+20*20=8400`. This produces box logits `[1,64,8400]` and class logits `[1,80,8400]`.

#### 3.6.2 DFL: Softmax and Weighted Sum

DFL's convolution has fixed weights `[0,1,...,15]`, no training, and no bias. Its forward expression is:

```python
b, _, a = x.shape
return self.conv(x.view(b, 4, self.c1, a).transpose(2, 1).softmax(1)).view(b, 4, a)
```

The 64 box channels form four groups for left/top/right/bottom, each containing 16 bins. After transpose, the shape is `[1,16,4,8400]`; `softmax(1)` normalizes over the 16-bin axis. Each group computes:

```text
m = max(z[0..15])
p[i] = exp(z[i]-m) / Σj exp(z[j]-m)
d = Σi i*p[i],  i=0..15
```

There are `4*8400=33600` groups, producing distances `[1,4,8400]`. Subtracting the maximum expresses stable softmax; normalization must not run over the four directions or the 8400 candidates. The fixed convolution expresses an expectation reduction, not an additional learned convolution.

#### 3.6.3 Grid Generation and Box Decoding

Detect calls:

```python
dbox = self.decode_bboxes(self.dfl(x["boxes"]), self.anchors.unsqueeze(0), x.get("angle")) * self.strides
```

`make_anchors` generates grid points `(ax,ay)=(x+0.5,y+0.5)` for each scale, ordered by P3/P4/P5 and flattened spatial position. The respective strides are 8/16/32. The grid is rebuilt on the first pass, a shape change, or in dynamic mode; fixed-shape steady-state inference uses the cache.

For standard v8, `decode_bboxes` calls `dist2bbox(..., xywh=True)`. Given distances `(l,t,r,b)`:

```text
x1 = ax-l;  y1 = ay-t
x2 = ax+r;  y2 = ay+b
cx = (x1+x2)/2;  cy = (y1+y2)/2
w  = x2-x1;      h  = y2-y1
output_box = (cx,cy,w,h) * stride
```

The result is `[1,4,8400]` in model-input pixels, not original-image coordinates. This step performs no NMS, clipping, or restoration to the original image size.

#### 3.6.4 Class Sigmoid and Final Concatenation

The key return statement in `_inference` is:

```python
return torch.cat((dbox, x["scores"].sigmoid()), 1)
```

Apply `1/(1+exp(-z))` independently to all `80*8400` class logits, then concatenate boxes and scores along channels to obtain `[1,84,8400]`. There is no softmax across classes, maximum-class selection, threshold filtering, or NMS here.

**Computations:** 18 learned convolutions (12 with SiLU and six linear), views and cross-scale concatenation, 16-bin softmax and weighted reduction, box decoding and stride multiplication, class sigmoid, and output concatenation. Ordinary eval also returns auxiliary raw outputs; the baseline saves only the prediction tensor. Standard v8 does not use the shared Detect class's end-to-end top-k postprocessing branch.

## 4. Required Kernels: Source and Layer Mapping

The following list identifies computation functionality for our own HPC library. **Each kernel can be reused across multiple layers; it does not need to be reimplemented per layer.** The 1×1 and 3×3 convolutions share an interface. Fused operations may live in the same kernel, so a row does not necessarily correspond to a separate function.

Source locations identify computation definitions or call sites in this repository, not existing standalone C/C++ HPC kernels. Low-level implementations of `nn.Conv2d`, SiLU, MaxPool, Upsample, and `torch.cat` belong to PyTorch; our implementations follow the semantics documented here.

### 4.1 Basic Computation Kernels

| Required kernel / computation | Local source and symbols | Layers using it | Implementation scope and reuse |
|---|---|---|---|
| **Conv2d + bias** | [conv.py](computation%20reference/ultralytics/nn/modules/conv.py): `Conv.__init__`, `Conv.forward_fuse`; [head.py](computation%20reference/ultralytics/nn/modules/head.py): final `nn.Conv2d` in `Detect.__init__` | Standalone Conv: **0, 1, 3, 5, 7, 16, 19**; C2f: **2, 4, 6, 8, 12, 15, 18, 21**; SPPF: **9**; Detect: **22** | Support k=1/3, stride=1/2, padding=0/1, groups=1, dilation=1 through a common interface. There are 63 learned Conv calls; optionally fuse SiLU and residual addition |
| **SiLU** | [conv.py](computation%20reference/ultralytics/nn/modules/conv.py): `Conv.default_act`, `forward_fuse`; [tasks.py](computation%20reference/ultralytics/nn/tasks.py): SPPF activation restoration in `parse_model` | Same top-level layers as above; in **22, only the first two convolutions in each prediction branch** | 57 applications of `z*sigmoid(z)`. Implement separately or fuse into the Conv output stage; exclude the six final prediction convolutions |
| **Residual add** | [block.py](computation%20reference/ultralytics/nn/modules/block.py): `Bottleneck.forward` | Inside **2, 4, 6, 8**, respectively 1, 2, 2, 1 times | Six elementwise additions, after the second SiLU in each residual Bottleneck; can be fused into that convolution's output stage |
| **MaxPool 5×5** | [block.py](computation%20reference/ultralytics/nn/modules/block.py): `self.m` in `SPPF.__init__`, `SPPF.forward` | **9**, three sequential applications | Per-channel spatial maximum, stride=1, padding=2, negative infinity outside bounds. All three calls share one implementation |
| **Nearest upsample ×2** | [yolov8.yaml](computation%20reference/ultralytics/cfg/models/v8/yolov8.yaml): two `nn.Upsample` entries; [tasks.py](computation%20reference/ultralytics/nn/tasks.py): `parse_model` | **10, 13** | Implement `Y[n,c,h,w]=X[n,c,h//2,w//2]`; see Section 3.4 for the PyTorch source check |
| **Concat / copy** | [conv.py](computation%20reference/ultralytics/nn/modules/conv.py): `Concat.forward`; [block.py](computation%20reference/ultralytics/nn/modules/block.py): `C2f.forward`, `SPPF.forward`; [head.py](computation%20reference/ultralytics/nn/modules/head.py): `Detect.forward_head`, `_inference`; [tal.py](computation%20reference/ultralytics/utils/tal.py): `dist2bbox` | Top-level **11, 14, 17, 20**; internally in **2, 4, 6, 8, 9, 12, 15, 18, 21, 22** | Data-movement helper covering channel concat and Detect's candidate-dimension concat. Preserve input order; fusion can eliminate some explicit copies |
| **16-bin softmax + weighted sum (DFL)** | [block.py](computation%20reference/ultralytics/nn/modules/block.py): `DFL.__init__`, `DFL.forward`; caller in [head.py](computation%20reference/ultralytics/nn/modules/head.py): `Detect._get_decode_boxes` | **22** | Four 16-bin reductions per candidate, producing l/t/r/b, with fixed weights 0–15. Softmax and expectation can be fused; the fixed projection does not require a general learned-convolution implementation |
| **Box decode + stride scaling** | [tal.py](computation%20reference/ultralytics/utils/tal.py): `dist2bbox`; [head.py](computation%20reference/ultralytics/nn/modules/head.py): `Detect.decode_bboxes`, `_get_decode_boxes` | **22** | Add/subtract distances and grid coordinates, divide center sums by two, and multiply by stride. Can fuse with DFL; output uses xywh |
| **Class sigmoid** | [head.py](computation%20reference/ultralytics/nn/modules/head.py): `x["scores"].sigmoid()` in `Detect._inference` | **22** | Independent probabilities for 80×8400 logits. Can share exponential/vectorization primitives with SiLU, but does not multiply the result by the input |

These nine entries describe functionality, not nine mandatory separate kernels. Conv, SiLU, and residual addition can be fused; so can DFL and decoding. Concat and Upsample mainly move data and need not receive the same optimization priority as convolution.

## C implementation skeleton

The team C11 implementation lives in [`csrc/`](csrc/README.md). Run `make`
to build the skeleton, `make test` to run the test entry points, and
`make benchmarks` to build the benchmark entry points. Kernels, inference,
and numerical tests are not implemented yet; test placeholders report skips.
See the C README for ownership, proposed data contracts, and integration steps.
