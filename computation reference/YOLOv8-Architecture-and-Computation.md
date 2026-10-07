# Standard YOLOv8 Detection: Architecture, Computation, and HPC Kernel Design

This document is a computation reference for an **HPC kernel-design project using standard YOLOv8 detection**. It identifies primitive and composite workloads to implement and optimize, then traces every architecture module to define their exact shapes, arithmetic, dependencies, and correctness requirements.

**Source baseline:** Ultralytics commit [`ce1399439b93c490b648b55dedd0a6334f0199da`](https://github.com/ultralytics/ultralytics/tree/ce1399439b93c490b648b55dedd0a6334f0199da). All source links below are pinned to this commit. The local reference tree is `/tmp/yolov8-documentation-source/`. This is a source-derived specification, not a report of a benchmark or a trained-weight inference run. No course slides were supplied; the formulas use conventional convolution, normalization, residual, pooling, and tensor-operation notation for comparison with lecture material.

**Scope:** only `cfg/models/v8/yolov8.yaml`, with `nc=80`, `reg_max=16`, ordinary one-to-many detection, and the standard legacy head. Segmentation, pose, OBB, Ghost, World, YOLOE, RT-DETR, and newer model heads are excluded. The worked example is YOLOv8n with a **fixed `[1,3,640,640]` input**. Unless stated otherwise, shapes are `[B,C,H,W]`, convolutions are dense (`groups=1`, dilation 1), and inference uses evaluation-mode BatchNorm. Changing the class count changes the classification head and output channel count.

## HPC project focus: choosing computational blocks for kernel work

The purpose of this project is to design and evaluate high-performance kernels for the computations inside standard YOLOv8. The architecture and end-to-end pipeline below define the **real workloads and correctness contracts** for that work. The main optimization units are dense convolutions and composite blocks such as C2f, Bottleneck, SPPF, and the Detect branches. A module in the architecture is not necessarily one kernel: C2f is a graph of convolutions, activations, residual operations, and concatenation, with several possible implementation boundaries.

Start with the computation catalog below, use Sections 3–6 for exact dimensions and equations, and use Section 9 for arithmetic and storage accounting. The checked-in [computation reference index](README.md) links directly to the relevant official classes/functions. The [convolution workload table](YOLOv8n-CONV-WORKLOADS.csv) enumerates all **63 learned Conv2d operations** in YOLOv8n at batch 1 and 640×640, including those inside C2f and Detect. It is a practical list of benchmark shapes, not only a list of architecture layers.

### H.1 Computation catalog and project priorities

Source correspondence: [Conv implementation](ultralytics/nn/modules/conv.py), [composite blocks](ultralytics/nn/modules/block.py), [Detect head](ultralytics/nn/modules/head.py), and [graph construction](ultralytics/nn/tasks.py). The following priorities are engineering recommendations based on the exact workload, not measured bottleneck rankings.

| Candidate block | Where it occurs | What a kernel implementation must compute | Why it is useful for an HPC project | Suggested priority |
|---|---|---|---|---|
| Dense 3×3 Conv + fused BN bias + SiLU | Downsampling modules, every Bottleneck, both Detect branches | Spatial/channel reduction with stride 1 or 2, then activation | Large repeated MAC workload; tiling, vectorization, reuse, and matrix multiplication mapping | Primary starting point |
| Dense 1×1 Conv + epilogue | C2f entry/exit, SPPF entry/exit, linear head outputs | Channel reduction at each spatial location; correct activation or linear bias | Matrix multiplication mapping; channel dimensions vary; good companion to 3×3 Conv | Primary starting point |
| C2f | Modules 2, 4, 6, 8, 12, 15, 18, 21 | Split, sequential Bottlenecks, optional residual adds, concat, projection | Multi-kernel scheduling and intermediate-buffer optimization; strong project scope beyond one primitive | Primary composite block |
| Bottleneck | 10 instances inside C2f | Two activated 3×3 Conv operations; six instances also add a residual | Explore fusion versus intermediate materialization and reuse | Focused composite subproblem |
| Detect box/class branches | Module 22 at P3/P4/P5 | Six Conv operations per scale, independent box/class outputs | Substantial arithmetic share, repeated structure, branch concurrency | Primary alternative/complement to C2f |
| SPPF | Module 9 | 1×1 Conv, three sequential max pools, concat, 1×1 Conv | Stencil/halo loading and memory reuse, with a compact real block | Secondary block |
| Upsample + concat + consuming Conv | Modules 10–12 and 13–15; concat+Conv also at 17–18 and 20–21 | Replication/address mapping, channel assembly, then reduction | Eliminate bandwidth-heavy temporary tensors; fewer MACs do not mean free execution | Secondary fusion target |
| DFL + distance decode | After head regression logits | Four 16-bin softmax reductions per location, expectations, coordinate arithmetic | Small reductions, stable exponentials, layout-aware fusion | Compact secondary target |
| Sigmoid + max-class filter | Head scores and external postprocessing | Sigmoid, class max/argmax, threshold test, compaction | Reduction and variable-length output workload | Optional pipeline extension |
| NMS | External detection postprocessing | Sort, IoU comparisons, iterative selection/suppression | Irregular parallelism and synchronization | Optional separate project component |
| Letterbox/input conversion | Before the network | Linear interpolation, padding, channel/layout conversion, cast/normalize | Image-processing and bandwidth optimization | Optional pipeline extension |
| Assignment and losses | Training only | Top-k assignment, CIoU, BCE, distribution loss | Training kernels and backward computations | Supplement unless training is in scope |

Recommended initial scope: **an optimized dense Conv path plus a C2f implementation built on it**, evaluated on multiple actual shapes. Detect is an equally relevant extension because it reuses the convolution kernels but exercises different channel widths and spatial scales. SPPF and DFL provide smaller, different computational patterns if the team wants a second family of kernels. No accelerator, language, or precision is assumed here: the same workload definitions apply to CPU SIMD/threaded code, CUDA, or another permitted programming system.

### H.2 Where the learned-convolution arithmetic is concentrated

For YOLOv8n, batch 1, fixed 640×640 input:

| Workload group | Learned Conv MACs (millions) | Share of all learned Conv MACs |
|---|---:|---:|
| Eight C2f modules, including their internal Bottlenecks | 1861.2224 | 42.58% |
| Detect: all three box and class branches | 1810.6368 | 41.42% |
| Seven standalone downsampling Conv modules | 634.0608 | 14.50% |
| Two SPPF convolutions | 65.5360 | 1.50% |
| **Total** | **4371.4560** | **100%** |

C2f and Detect together account for about **84% of learned-convolution MACs**, making them useful block-level targets. These categories partition learned convolutions; they do not include pooling, activation, copy, decoding, or NMS costs and do not partition measured execution time.

Detect's P3 branch pair alone uses **1202.5856 million MACs**, versus 433.3568 million at P4 and 174.6944 million at P5. In C2f, modules 4 and 6 each use 314.5728 million MACs but operate at different resolutions/channel counts. Equal MAC totals can have very different cache behavior, occupancy, and kernel-launch overhead.

### H.3 Dense convolution: reduction structure, layouts, and tiling

For an output tile, the computation reduces over input channels and kernel positions. An implicit matrix multiplication interpretation is:

```text
M = B * H_out * W_out       # output spatial/batch positions
N = C_out                  # output channels
K = C_in * k_h * k_w       # channel and spatial reduction
Y[M,N] = InputPatches[M,K] * Weights[K,N]
```

This is a mathematical mapping. Official tensors are BCHW and weights are `[C_out,C_in,k_h,k_w]`; the above matrices do not imply an existing contiguous row-major layout. A custom kernel must choose its packing/address mapping and include packing/layout-conversion costs in the relevant benchmark.

For 1×1 stride-1 Conv, K is just C_in and no spatial patch expansion is needed. For 3×3 Conv, materializing `im2col` creates a large patch buffer with repeated input values; implicit-GEMM or direct tiled convolution can form addresses during computation instead. Compare these alternatives on the actual workloads rather than choosing an algorithm from FLOPs alone.

For a stride-s output tile `T_h×T_w`, the input spatial footprint is approximately:

```text
input_tile_h = (T_h-1)*s + k_h
input_tile_w = (T_w-1)*s + k_w
```

A kernel can reuse this input footprint across output channels and reuse weights across output positions. Larger tiles increase reuse but also increase cache/register/shared-memory pressure. Border tiles must implement zero padding; module 0 also has only three input channels, while most other layers have aligned channel widths. Do not assume one tile configuration is best for both.

In evaluation, BN folding is a parameter transformation done before repeated inference. The kernel epilogue is fused bias plus SiLU, or just bias for the six final prediction convolutions. For Bottleneck second convolutions with a shortcut, residual addition happens **after SiLU**. A fused epilogue must compute `residual + SiLU(conv+bias)`, not `SiLU(residual+conv+bias)`.

### H.4 C2f as a block-level kernel project

C2f has useful data dependencies and memory traffic beyond the MAC count. Its exact channel configurations are in Section 5.2. Two representative benchmarks are:

| Block | Input → output | Internal structure | What it tests |
|---|---|---|---|
| Backbone module 4 | `[1,64,80,80]` → `[1,64,80,80]` | Hidden 32; two Bottlenecks with residuals; concat width 128 | Multiple sequential blocks, retained intermediates, residual correctness |
| Fusion module 15 | `[1,192,80,80]` → `[1,64,80,80]` | Hidden 32; one Bottleneck without residual; concat width 96 | Unequal input/output widths and bandwidth-heavy feature fusion |

A useful progression is:

1. **Reference sequence:** run entry Conv, split views, each two-Conv Bottleneck, concat, and exit Conv as separate operations. This defines the numerical contract.
2. **Optimize primitives:** use the optimized 3×3 and 1×1 Conv kernels and fuse bias/SiLU; fuse shortcut addition in the appropriate epilogue. Report improvements with the same block inputs and weights.
3. **Optimize concat/projection:** avoid materializing `[A,B0,...,Bn]` by having the final 1×1 projection read the separate segments with the correct weight-column ranges.
4. **Explore larger fusion only after measuring:** trade fewer launches/global writes against increased live storage, halo computations, and synchronization.

The concat-free final projection is mathematically:

```text
Y_pre = W_A * A + W_B0 * B0 + ... + W_Bn * Bn + fused_bias
Y = SiLU(Y_pre)
```

Each `W_segment` is the corresponding input-channel slice of the final Conv's weights. Sum **all** segment contributions before adding the one final bias and applying the one final activation. Applying activation to each partial sum changes the network. Separate partial matrix multiplications may introduce extra output writes; a segmented-input fused reduction can avoid those writes but has more complex addressing.

For module 4, the explicit concat is 819,200 elements, or 3.125 MiB FP32. Avoiding its read-plus-write can eliminate approximately **6.25 MiB** of concat traffic per block execution, excluding the final Conv's input reads. This is a traffic opportunity, not a guaranteed latency reduction.

A whole C2f block is not automatically suitable for one monolithic GPU kernel. The second 3×3 Conv depends on neighboring outputs of the first; successive Bottlenecks increase the dependency footprint. A fused tile needs halos or intermediate synchronization/recomputation. Keeping every intermediate in registers/shared memory can reduce occupancy or exceed capacity. On CPUs, cache-aware scheduling and vectorization may be more useful than trying to collapse the whole block into one function. Benchmark multiple fusion boundaries.

### H.5 Other composite computation projects

**Detect branches.** Use the table in Section 6.1 as six per-scale Conv benchmarks and a full branch-pair benchmark. Box and class branches are independent once the feature input is ready; scales are also independent before output concatenation. Parallel execution can improve overlap but can also contend for the same compute/memory resources. Compare sequential and concurrent schedules rather than assuming concurrency is faster. Flattening can be a view, but concatenating branch results across scales ordinarily copies data; kernels may write directly into their final candidate ranges if the output contract is preserved.

**SPPF.** Each pool is a channel-independent 5×5 max stencil at stride 1. Three sequential pools give growing halos and retain four feature tensors for the projection. Explore a max-pool stencil kernel, sequential-pool fusion, and concat-free projection. Preserve negative-infinity pool padding and both v8 Conv activations. Even if a 13×13 max region is mathematically equivalent to three 5×5 max stages for ordinary finite data, the projection also consumes the 5×5 and 9×9 intermediates; computing only the largest region is insufficient.

**Upsample/concat/Conv.** A consuming Conv can map its coarse-input channel segment with `floor(y/2),floor(x/2)` and its lateral-input segment directly. This avoids the explicit replicated and concatenated input tensors. Modules 12 and 15 begin with 1×1 Conv, so these particular fusion targets involve a channel reduction and address mapping at each output location, without a 3×3 input halo. Compare direct fused reading with an optimized materialized input; avoid changing the specified nearest-neighbor mapping.

**DFL/decode.** A compact kernel can process one candidate's four 16-value logits, use stable max-subtracted softmax, accumulate expected distances, and decode using the candidate's cached grid point/stride. There are `4*8400=33600` independent 16-bin distributions. In the official `[B,64,A]` raw layout, bins for one candidate are separated by stride A; adjacent candidates are contiguous within a channel. Select a mapping that balances coalesced/vectorized reads against reduction communication. Benchmark raw-layout access versus any explicitly included layout conversion.

### H.6 Performance model and experimental protocol

Use both arithmetic and memory metrics. For a fused inference Conv, an ideal compulsory-traffic estimate is:

```text
F = 2 * MACs
Q_min = element_bytes * (input_elements + output_elements + weight_elements + bias_elements)
ideal_arithmetic_intensity = F / Q_min       # FLOPs per byte
roofline_bound = min(peak_compute, sustained_bandwidth * arithmetic_intensity)
```

This ideal estimate assumes inputs/weights are read once and output is written once at the boundary being modeled. It excludes residual reads, separate activations, layout packing, halos/reloads, cache effects, and workspaces. Hardware-memory traffic can be larger, and a warm cache can reduce DRAM traffic. State whether bandwidth/intensity refers to DRAM, cache, or shared memory. The CSV records the ideal **FP32 fused Conv** estimate; rows with residual epilogues require adding residual-input bytes for a standalone residual fusion model. It is not a measured bandwidth figure or a prediction of the actual bottleneck.

For each chosen block, define input/output shapes, dtype, layout, weights, fusion boundary, accumulation precision, and whether preprocessing/packing is timed. Then:

1. Validate outputs against the pinned source on multiple inputs/weights before timing. Report maximum absolute error and an agreed relative-error criterion; use sensible handling for near-zero values.
2. Warm up, repeat measurements, and report median plus variability. GPU timing must wait for completed device work, using device events or proper synchronization rather than unsynchronized host launch time.
3. Separate one-time BN folding, weight packing, grid construction, and compilation from repeated steady-state execution; also report setup costs when evaluating single-image latency.
4. Report latency, speedup against a stated baseline, throughput such as `2*MACs/time`, temporary-buffer size, and estimated or measured memory traffic. Record hardware/software, threads/streams, precision, and batch size.
5. Compare standalone operator and block latency. Use the same inputs, weights, precision, and output requirements for both versions; full-system claims require an actual end-to-end measurement.

An unoptimized implementation can show algorithmic progress, while a framework/library baseline shows competitiveness. State which baseline is used; on GPUs, vendor convolution libraries are a useful additional comparison if available. B=1 matters for this project: large-batch throughput can hide overheads and does not establish single-image latency.

Use Amdahl's law when interpreting speedups. If a block accounts for measured runtime fraction f and its kernel is sped up by s, the ideal overall speedup is `1/((1-f)+f/s)`. **Use a measured runtime fraction, not the MAC fractions in H.2.** Report any costs moved into layout conversion, allocation, or neighboring operators instead of counting them as eliminated.

Training-kernel work requires forward and backward validation, gradients, and the unfused training BN computation. The inference BN-folding strategy described here cannot replace training-mode BN. The recommended initial workload is inference computation; assignment/loss descriptions remain available as a training extension.


## 1. Architecture and dataflow

Source: [`yolov8.yaml`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/cfg/models/v8/yolov8.yaml), and [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), `DetectionModel`, `BaseModel._predict_once()`.

The backbone, modules **0–9**, repeatedly downsamples the image and applies C2f blocks to extract features. Modules 4, 6, and 9 provide increasingly coarse features at strides 8, 16, and 32. SPPF at module 9 aggregates spatial context without changing resolution.

The feature-fusion network, modules **10–21**, has a top-down path that upsamples coarse features and concatenates backbone features, followed by a bottom-up path that downsamples and concatenates previously fused features. Its three outputs are modules 15, 18, and 21. This is commonly described as FPN/PAN-style fusion. Although the YAML places modules 10–22 under `head`, it is useful to distinguish feature fusion from the final prediction module.

The **Detect module 22** independently predicts four distance distributions and 80 class logits at each location of each of those three maps. In inference, distance distributions become boxes, logits become sigmoid scores, and external postprocessing filters and suppresses duplicate detections.

```mermaid
flowchart TD
    I[RGB input: 1 x 3 x 640 x 640] --> B[Backbone modules 0 to 9]
    B --> P3[4: 64 x 80 x 80]
    B --> P4[6: 128 x 40 x 40]
    B --> P5[9: 256 x 20 x 20]
    P5 --> U1[10: upsample]
    U1 --> C1[11: concatenate]
    P4 --> C1
    C1 --> F4[12: C2f]
    F4 --> U2[13: upsample]
    U2 --> C2[14: concatenate]
    P3 --> C2
    C2 --> D3[15: C2f / P3]
    D3 --> S1[16: stride-2 Conv]
    S1 --> C3[17: concatenate]
    F4 --> C3
    C3 --> D4[18: C2f / P4]
    D4 --> S2[19: stride-2 Conv]
    S2 --> C4[20: concatenate]
    P5 --> C4
    C4 --> D5[21: C2f / P5]
    D3 --> D[22: Detect]
    D4 --> D
    D5 --> D
    D --> O[DFL + box decoding + sigmoid]
    O --> N[Confidence filter + NMS + coordinate restoration]
```

The detection maps contain `80×80 + 40×40 + 20×20 = 8400` locations. Their scale names indicate resolution, not a rule restricting which object sizes can be predicted there.

## 2. Reading the YAML and constructing the graph

Source: [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), `yaml_model_load()`, `guess_model_scale()`, `parse_model()`, `BaseModel._predict_once()`; [`utils/ops.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/ops.py), `make_divisible()`.

Each row is `[from, repeats, module, args]`:

| Field | Meaning in the constructed model |
|---|---|
| `from` | Input source index or list of indices. `-1` is the current tensor from the preceding module; at module 0 it is the image. Nonnegative indices refer to numbered earlier module outputs. Other negative indices are relative references. |
| `repeats` | Base repetition count, then depth-scaled. For C2f this becomes the number of **internal Bottlenecks**, not multiple top-level C2f modules. |
| `module` | Class resolved by the parser, e.g. `Conv`, `C2f`, `Concat`, `Detect`, or `torch.nn.Upsample`. |
| `args` | YAML constructor arguments. The parser inserts inferred input channels, scales output channels, and injects internal repeats or head settings where required. |

For example, module 4's base row `[-1,6,C2f,[256,True]]` becomes `C2f(64,64,n=2,shortcut=True)` in YOLOv8n. Module 11's `from=[-1,6]` supplies module 10 followed by module 6, in that order, to channel concatenation. Module 22 receives `[15,18,21]`, in P3/P4/P5 order.

`_predict_once()` traverses modules in order. It replaces the current input with the selected earlier tensor or tensor list when needed, executes the module, and stores outputs used by later connections. For this graph the unique saved indices are **`[4,6,9,12,15,18,21]`**. The previous output is also held as the current tensor. This is a branched graph, so retaining only the most recent activation is insufficient.

The parser begins with `legacy=True`. None of the modules in standard `yolov8.yaml` switches it off, and the parser sets `Detect.legacy=True` before constructing Detect. Therefore this graph uses the **two dense 3×3 classification Conv blocks**, not the depthwise classification branch visible elsewhere in the shared source. The YAML does not request end-to-end detection, so no one-to-one head is constructed and ordinary NMS is required.

### 2.1 Depth and channel scaling

For a YAML repeat count `r`:

```text
r_actual = max(round(r * depth), 1) if r > 1 else r
```

For the output-channel argument `C_base` of standard Conv/C2f/SPPF rows:

```text
C_actual = make_divisible(min(C_base, max_channels) * width, 8)
make_divisible(z,8) = ceil(z/8) * 8
```

The cap applies **before** multiplying by width. Thus `max_channels` is not necessarily the final maximum channel count. Input RGB channels stay 3; concatenation sums its input channels; Detect fixes its prediction sizes from `nc` and `reg_max` rather than width-scaling 80 classes or 64 regression logits.

| Scale | Depth | Width | max_channels | Actual channels for base `[64,128,256,512,1024]` | Internal repeats for base `[3,6]` |
|---|---:|---:|---:|---|---|
| n | 0.33 | 0.25 | 1024 | `[16,32,64,128,256]` | `[1,2]` |
| s | 0.33 | 0.50 | 1024 | `[32,64,128,256,512]` | `[1,2]` |
| m | 0.67 | 0.75 | 768 | `[48,96,192,384,576]` | `[2,4]` |
| l | 1.00 | 1.00 | 512 | `[64,128,256,512,512]` | `[3,6]` |
| x | 1.00 | 1.25 | 512 | `[80,160,320,640,640]` | `[3,6]` |

All five scales preserve the same 23 top-level graph nodes, strides, fusion connections, and detection procedure. They change C2f depth and feature channels; Detect's hidden channels are then derived from its actual input channels.

## 3. All 23 top-level modules: YOLOv8n at 640×640

Source: [`yolov8.yaml`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/cfg/models/v8/yolov8.yaml), `parse_model()` in [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), and the module implementations expanded in Sections 4–6.

`Conv(a→b,k,s)` means Conv2d, BatchNorm, and SiLU. Padding is 1 for 3×3 and 0 for 1×1. C2f rows contain one top-level C2f with the listed internal count `n`. All convolutions inside C2f/SPPF have stride 1. Shapes include batch size.

| Index | YAML from → resolved sources | Input shape(s) | Actual operation | Output shape |
|---:|---|---|---|---|
| 0 | `-1` → image | `[1,3,640,640]` | Conv(3→16,3,2) | `[1,16,320,320]` |
| 1 | `-1` → 0 | `[1,16,320,320]` | Conv(16→32,3,2) | `[1,32,160,160]` |
| 2 | `-1` → 1 | `[1,32,160,160]` | C2f(32→32,n=1,shortcut=True) | `[1,32,160,160]` |
| 3 | `-1` → 2 | `[1,32,160,160]` | Conv(32→64,3,2) | `[1,64,80,80]` |
| 4 | `-1` → 3 | `[1,64,80,80]` | C2f(64→64,n=2,shortcut=True) | `[1,64,80,80]` |
| 5 | `-1` → 4 | `[1,64,80,80]` | Conv(64→128,3,2) | `[1,128,40,40]` |
| 6 | `-1` → 5 | `[1,128,40,40]` | C2f(128→128,n=2,shortcut=True) | `[1,128,40,40]` |
| 7 | `-1` → 6 | `[1,128,40,40]` | Conv(128→256,3,2) | `[1,256,20,20]` |
| 8 | `-1` → 7 | `[1,256,20,20]` | C2f(256→256,n=1,shortcut=True) | `[1,256,20,20]` |
| 9 | `-1` → 8 | `[1,256,20,20]` | SPPF(256→256,k=5) | `[1,256,20,20]` |
| 10 | `-1` → 9 | `[1,256,20,20]` | Nearest upsample ×2 | `[1,256,40,40]` |
| 11 | `[-1,6]` → [10,6] | `[1,256,40,40]`, `[1,128,40,40]` | Concat, channel axis 1 | `[1,384,40,40]` |
| 12 | `-1` → 11 | `[1,384,40,40]` | C2f(384→128,n=1,shortcut=False) | `[1,128,40,40]` |
| 13 | `-1` → 12 | `[1,128,40,40]` | Nearest upsample ×2 | `[1,128,80,80]` |
| 14 | `[-1,4]` → [13,4] | `[1,128,80,80]`, `[1,64,80,80]` | Concat, channel axis 1 | `[1,192,80,80]` |
| 15 | `-1` → 14 | `[1,192,80,80]` | C2f(192→64,n=1,shortcut=False) | `[1,64,80,80]` |
| 16 | `-1` → 15 | `[1,64,80,80]` | Conv(64→64,3,2) | `[1,64,40,40]` |
| 17 | `[-1,12]` → [16,12] | `[1,64,40,40]`, `[1,128,40,40]` | Concat, channel axis 1 | `[1,192,40,40]` |
| 18 | `-1` → 17 | `[1,192,40,40]` | C2f(192→128,n=1,shortcut=False) | `[1,128,40,40]` |
| 19 | `-1` → 18 | `[1,128,40,40]` | Conv(128→128,3,2) | `[1,128,20,20]` |
| 20 | `[-1,9]` → [19,9] | `[1,128,20,20]`, `[1,256,20,20]` | Concat, channel axis 1 | `[1,384,20,20]` |
| 21 | `-1` → 20 | `[1,384,20,20]` | C2f(384→256,n=1,shortcut=False) | `[1,256,20,20]` |
| 22 | `[15,18,21]` | `[1,64,80,80]`, `[1,128,40,40]`, `[1,256,20,20]` | Three box branches + three legacy class branches; inference DFL/decode/sigmoid | Raw: boxes `[1,64,8400]`, scores `[1,80,8400]`; decoded `[1,84,8400]` |

At this commit, training returns the raw **dictionary** `{"boxes": ..., "scores": ..., "feats": ...}`. Normal evaluation returns `(decoded_tensor, raw_dictionary)`; export mode returns the decoded tensor alone. A conceptual per-scale concatenation would have 144 channels (64+80), but this version's `forward_head()` separately concatenates flattened boxes and scores across scales. The 84 inference channels are four decoded box coordinates plus 80 probabilities, not 144 logits or post-NMS detections.

## 4. Primitive computations and inference fusion

Source: [`nn/modules/conv.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/conv.py), `autopad()`, `Conv.__init__()`, `Conv.forward()`, `Conv.forward_fuse()`, `Concat.forward()`; [`utils/torch_utils.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/torch_utils.py), `initialize_weights()`, `fuse_conv_and_bn()`; [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), `BaseModel.fuse()`.

### 4.1 Conv2d

PyTorch Conv2d computes cross-correlation: the stored kernel is not spatially flipped. For a dense convolution with zero-padded input `X`:

```text
Y[b,o,y,x] = bias[o] + Σ_i Σ_u Σ_v W[o,i,u,v]
                                      * X[b,i,y*s_h-p_h+u*d_h,x*s_w-p_w+v*d_w]
```

Out-of-range input coordinates contribute zero. For groups `g`, each output channel reduces over its own group's `C_in/g` channels. Standard v8 uses `g=1` for every learned convolution in this graph.

```text
H_out = floor((H_in + 2*p_h - d_h*(k_h-1) - 1)/s_h + 1)
W_out = floor((W_in + 2*p_w - d_w*(k_w-1) - 1)/s_w + 1)
```

`autopad()` chooses half the effective kernel size; here 3×3 uses padding 1. Thus 3×3 stride 2 halves the even spatial dimensions in the worked example. Standard `Conv` has no convolution bias before fusion because BatchNorm supplies a learned offset. The final box/class `nn.Conv2d` layers **do have biases**, and have no BatchNorm or activation.

### 4.2 BatchNorm and SiLU

In evaluation mode, for each channel:

```text
BN(z) = gamma * (z - running_mean)/sqrt(running_variance + eps) + beta
SiLU(z) = z * sigmoid(z) = z/(1 + exp(-z))
```

`DetectionModel` calls `initialize_weights()`, which sets BatchNorm `eps=1e-3` and `momentum=0.03`. Training normalizes using batch/spatial statistics and updates running statistics; inference uses stored statistics. An implementation must preserve the checkpoint's actual running statistics, gamma, beta, and epsilon.

`Conv.forward()` is `SiLU(BN(Conv2d(X)))`. Evaluation-time fusion folds BatchNorm into weights and a bias:

```text
a[o] = gamma[o]/sqrt(running_variance[o] + eps)
W_fused[o,...] = a[o] * W[o,...]
b_fused[o] = beta[o] + a[o] * (b_original[o] - running_mean[o])
```

For the original bias-free Conv, `b_original=0`. `forward_fuse()` then applies only the fused convolution followed by SiLU. This transformation removes a separate BN pass; it does not remove SiLU or change the graph's tensor sizes. Finite-precision results can differ slightly from unfused evaluation.

### 4.3 Upsample and concatenation

The YAML's `nn.Upsample(None,2,"nearest")` doubles both spatial dimensions:

```text
Y[b,c,y,x] = X[b,c,floor(y/2),floor(x/2)]
```

Each input value is replicated into a 2×2 output region. There is no interpolation-weight arithmetic or learned parameter.

`Concat.forward()` calls `torch.cat(inputs, dim=1)`. Batch and spatial dimensions must match; channels are appended in source-list order. Concatenation is **not addition**. For `[A,B]`, output channels `0:C_A` contain A and `C_A:C_A+C_B` contain B. The ordinary PyTorch operation materializes a new tensor and copies data.

## 5. Expanding Bottleneck, C2f, and SPPF

Source: [`nn/modules/block.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/block.py), `Bottleneck`, `C2f`, `C2f.forward()`, `SPPF`; [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), `parse_model()`.

### 5.1 Bottleneck inside C2f

Every C2f here constructs `Bottleneck(c,c,shortcut,g=1,k=((3,3),(3,3)),e=1.0)`. It therefore performs **two 3×3 Conv-BN-SiLU operations**, both `c→c`, at unchanged resolution:

```text
T = Conv3x3_BN_SiLU(X)
U = Conv3x3_BN_SiLU(T)
Y = X + U       if shortcut=True and input/output channels match
Y = U           otherwise
```

The addition is elementwise over `[B,c,H,W]`. There is no additional activation after the addition. Backbone C2f blocks enable this shortcut; fusion C2f blocks omit the YAML argument and use `shortcut=False`. A generic Bottleneck constructor's defaults are not sufficient to describe its configuration inside C2f.

### 5.2 C2f computation

For `C2f(C_in,C_out,n,shortcut,e=0.5)`, define `c=floor(C_out/2)`:

```text
Z = Conv1x1_BN_SiLU(X)                 # C_in → 2c
[A, B0] = chunk(Z, 2, channel_axis)     # each has c channels
B1 = Bottleneck_1(B0)
B2 = Bottleneck_2(B1)
...
Bn = Bottleneck_n(B(n-1))
T = cat([A,B0,B1,...,Bn], channel_axis) # (2+n)c channels
Y = Conv1x1_BN_SiLU(T)                 # (2+n)c → C_out
```

The Bottlenecks are sequential along the second branch; every intermediate output joins the final concatenation. They do not all independently consume B0. The default `forward()` uses `chunk()`, which generally creates views; the concatenation materializes data. `forward_split()` is an equivalent alternative present in the shared class, but is not called by the standard YAML forward path. Each Bottleneck has its own weights.

The following table, together with the primitive definition above, expands **every C2f** in the network. All shapes have the row's spatial size and batch 1.

| Module | H×W | First 1×1 Conv | Split widths | n | Each Bottleneck's two 3×3 Conv widths | Residual additions | Concat width → final 1×1 output |
|---:|---|---|---|---:|---|---:|---|
| 2 | 160×160 | 32→32 | 16 + 16 | 1 | 16→16→16 | 1 | 48→32 |
| 4 | 80×80 | 64→64 | 32 + 32 | 2 | 32→32→32 | 2 | 128→64 |
| 6 | 40×40 | 128→128 | 64 + 64 | 2 | 64→64→64 | 2 | 256→128 |
| 8 | 20×20 | 256→256 | 128 + 128 | 1 | 128→128→128 | 1 | 384→256 |
| 12 | 40×40 | 384→128 | 64 + 64 | 1 | 64→64→64 | 0 | 192→128 |
| 15 | 80×80 | 192→64 | 32 + 32 | 1 | 32→32→32 | 0 | 96→64 |
| 18 | 40×40 | 192→128 | 64 + 64 | 1 | 64→64→64 | 0 | 192→128 |
| 21 | 20×20 | 384→256 | 128 + 128 | 1 | 128→128→128 | 0 | 384→256 |

For example, module 4 creates `[1,64,80,80]`, splits into two `[1,32,80,80]` views, runs two sequential residual Bottlenecks, concatenates four 32-channel tensors into `[1,128,80,80]`, and projects to `[1,64,80,80]`.

### 5.3 SPPF computation, including the parser compatibility rule

Module 9 uses `C_in=C_out=256`, hidden width 128, `k=5`, three pooling iterations, and no residual addition:

```text
A = Conv1x1_BN_SiLU(X)     # [1,256,20,20] → [1,128,20,20]
B = MaxPool5x5(A)          # stride 1, padding 2
C = MaxPool5x5(B)
D = MaxPool5x5(C)
T = cat([A,B,C,D], dim=1)  # [1,512,20,20]
Y = Conv1x1_BN_SiLU(T)     # [1,256,20,20]
```

The shared SPPF constructor at this commit initially sets its first Conv to `act=False`. However, `parse_model()` detects the legacy SPPF YAML row (constructor arguments after channel insertion have length at most 3) and restores `block.cv1.act=Conv.default_act`. **Both SPPF convolutions in standard v8 therefore use SiLU.** Reading the constructor alone would give the wrong computation.

Each pool takes the maximum over a 5×5 neighborhood separately for each channel. PyTorch max-pool padding behaves as negative infinity, not convolution's zero padding. Successive pools have effective receptive fields 5×5, 9×9, and 13×13 relative to A, with no spatial downsampling. Pooling is a comparison/reduction operation, not a convolution MAC workload.

## 6. Detection head: logits to decoded boxes

Source: [`nn/modules/head.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/head.py), `Detect.__init__()`, `forward_head()`, `forward()`, `_inference()`, `_get_decode_boxes()`, `decode_bboxes()`, `bias_init()`; [`nn/modules/block.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/block.py), `DFL`; [`utils/tal.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/tal.py), `make_anchors()`, `dist2bbox()`; [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), `DetectionModel.__init__()`.

### 6.1 Every learned convolution in Detect

For `ch=[64,128,256]`, `nc=80`, `reg_max=16`:

```text
box_hidden = max(16, ch[0]//4, 4*reg_max) = 64
cls_hidden = max(ch[0], min(nc,100)) = 80
```

These widths are shared across scales, but weights are separate for each scale and branch. Each branch's first two layers are Conv-BN-SiLU; the final layer is a biased linear 1×1 Conv2d.

| Scale/input | Box branch `cv2[i]` | Class branch `cv3[i]`, legacy=True | Final raw shapes |
|---|---|---|---|
| P3: `[1,64,80,80]` | 3×3 64→64; 3×3 64→64; 1×1 64→64 | 3×3 64→80; 3×3 80→80; 1×1 80→80 | boxes `[1,64,80,80]`; logits `[1,80,80,80]` |
| P4: `[1,128,40,40]` | 3×3 128→64; 3×3 64→64; 1×1 64→64 | 3×3 128→80; 3×3 80→80; 1×1 80→80 | boxes `[1,64,40,40]`; logits `[1,80,40,40]` |
| P5: `[1,256,20,20]` | 3×3 256→64; 3×3 64→64; 1×1 64→64 | 3×3 256→80; 3×3 80→80; 1×1 80→80 | boxes `[1,64,20,20]`; logits `[1,80,20,20]` |

All 18 learned head convolutions have stride 1. The head contains no separate objectness prediction. Confidence is a class sigmoid score, with no objectness multiplication. Classes use independent sigmoid outputs, not a softmax over 80 classes.

During construction, `DetectionModel` performs a dummy forward to infer strides from feature sizes, obtaining `[8,16,32]`. `bias_init()` initializes the final box biases to 2 and final class biases to `log(5/nc/(640/stride[i])²)`; trained checkpoints subsequently supply learned values. These are parameter initialization operations, not extra per-image kernels.

### 6.2 Flattening and candidate order

Each per-scale branch output is viewed as `[B,channels,H*W]`. Spatial flattening is row-major, `a=y*W+x`. `forward_head()` concatenates scales along the last axis:

| Scale | Candidate range, zero-based inclusive | Count | Stride |
|---|---|---:|---:|
| P3 | 0–6399 | 6400 | 8 |
| P4 | 6400–7999 | 1600 | 16 |
| P5 | 8000–8399 | 400 | 32 |

The result is `boxes:[1,64,8400]` and `scores:[1,80,8400]`, where scores are still logits. Preserve channel and candidate order when porting the head; changing a transpose or bin layout can silently decode incorrect boxes.

### 6.3 DFL integral: four 16-bin distributions

For each candidate, the 64 box logits consist of **four consecutive groups of 16 bins**, ordered left, top, right, bottom. Bin indices are `0,1,...,15`, measured in feature-grid units. For side `q` and bin `k`:

```text
p[q,k] = exp(z[q,k] - max_j z[q,j]) / Σ_j exp(z[q,j] - max_j z[q,j])
d[q]   = Σ_(k=0..15) k * p[q,k]
```

The max subtraction is a numerically stable equivalent of softmax. Distances are continuous expectations in `[0,15]`, not an argmax bin index, and are not pixel distances until multiplied by stride.

`DFL.forward()` performs this layout transformation:

```text
[1,64,8400]
 → view [1,4,16,8400]
 → transpose [1,16,4,8400]
 → softmax over axis 1 (16 bins)
 → fixed 1×1 Conv2d with weights [0,1,...,15]
 → [1,4,8400]
```

The fixed projection contains 16 non-trainable weights. A custom kernel can implement the same reduction directly. This **DFL integral module** is used for decoding; the **DFLoss criterion** in Section 8 is a separate training computation.

### 6.4 Grid reference points and coordinate decoding

`make_anchors(feats,stride,0.5)` creates points `(x+0.5,y+0.5)` for each feature cell, using `meshgrid(indexing="ij")`, stacking `(sx,sy)` and flattening in the same order as the logits. Its initial outputs are `[8400,2]` points and `[8400,1]` strides. Detect transposes these into `[2,8400]` and `[1,8400]` and caches them until the tracked feature shape changes or dynamic rebuilding is requested.

These are **anchor points, not predefined anchor boxes**. There are no template widths/heights, anchor aspect-ratio sets, or box-width exponential transforms in this standard head.

For a grid point `(a_x,a_y)` and expected distances `(l,t,r,b)`:

```text
x1 = a_x - l            y1 = a_y - t
x2 = a_x + r            y2 = a_y + b
cx = (x1+x2)/2         cy = (y1+y2)/2
w  = x2-x1 = l+r       h  = y2-y1 = t+b
```

`dist2bbox()` implements subtraction, addition, and either corner or center-size concatenation. Standard Detect inference defaults to `xywh=True`, so it emits `(cx,cy,w,h)` and multiplies all four values by that candidate's stride to obtain coordinates in the **letterboxed input image**.

For example, P3 cell `(x=10,y=20)` has point `(10.5,20.5)`. Distances `(2,3,4,5)` decode to grid corners `(8.5,17.5,14.5,25.5)`, input-pixel corners `(68,140,116,204)`, and input-pixel center-size `(92,172,48,64)` at stride 8. The predicted center can differ from the grid point because left/right and top/bottom distances need not match.

Finally `_inference()` concatenates decoded boxes `[1,4,8400]` and sigmoid class scores `[1,80,8400]` into `[1,84,8400]`. Boxes are not clipped here; clipping occurs when coordinates are restored after NMS. Standard v8 does not invoke Detect's end-to-end top-k `postprocess()` method.

## 7. Complete image-to-results inference pipeline

Source: [`engine/predictor.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/engine/predictor.py), `BasePredictor.pre_transform()`, `preprocess()`, `inference()`; [`data/augment.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/data/augment.py), `LetterBox.__call__()`, `get_params()`, `apply_image()`; [`models/yolo/detect/predict.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/models/yolo/detect/predict.py), `DetectionPredictor.postprocess()`, `construct_result()`; [`utils/nms.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/nms.py), `non_max_suppression()`, `TorchNMS.nms()`; [`utils/ops.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/ops.py), `xywh2xyxy()`, `scale_boxes()`, `clip_boxes()`.

### 7.1 Letterbox and input conversion

For an original BGR uint8 image of height `H0`, width `W0`, and fixed target `Ht=Wt=640`, ordinary centered letterboxing uses:

```text
r = min(Ht/H0, Wt/W0)
Wr = round(W0*r)               Hr = round(H0*r)
dw = Wt-Wr                     dh = Ht-Hr
left = round(dw/2 - 0.1)       right = round(dw/2 + 0.1)
top  = round(dh/2 - 0.1)       bottom = round(dh/2 + 0.1)
```

The resize uses OpenCV linear interpolation, followed by constant padding value **114** on all three channels. `scaleup=True` allows small images to be enlarged. `auto=True` replaces total padding by its remainder modulo stride, producing a smaller rectangular image; this can be selected by `pre_transform()` for compatible backends and rectangular prediction. Consequently `imgsz=640` alone does not guarantee a 640×640 tensor. The layer tables here assume fixed square letterboxing (`auto=False`, e.g. prediction with `rect=False`).

At this commit, for NumPy image input, preprocessing takes the following actual path:

1. Letterbox each image; add a batch dimension for one image, or stack multiple images.
2. Convert to a torch tensor and transfer **uint8** data to the target device.
3. Permute BHWC to BCHW; reverse the three channels from BGR to RGB.
4. Make the tensor contiguous; cast to float32 or float16, then divide by 255.

The resulting values are in `[0,1]`; there is no ImageNet mean/std normalization. Supplied torch tensor input is treated as already RGB/BCHW and normalized, so `preprocess()` only transfers/casts it and does not divide by 255 again or perform letterboxing.

### 7.2 Forward and filtering

Run modules 0–22, then DFL, stride-based decode, and class sigmoid. `DetectionPredictor.postprocess()` passes the outputs and configured thresholds to `non_max_suppression()`. The function unwraps the evaluation tuple if necessary and processes each image independently:

1. Mark a candidate valid if its largest class probability is strictly greater than `conf_thres`.
2. Transpose `[B,84,8400]` to `[B,8400,84]` and retain valid rows.
3. Convert center-size boxes to corners: `x1=cx-w/2`, `y1=cy-h/2`, `x2=cx+w/2`, `y2=cy+h/2`.
4. With default `multi_label=False`, choose the largest class score and its class index for each candidate. An optional multi-label path can retain several labels for one box.
5. Apply any requested class filter; if necessary restrict the NMS input to the highest-scoring `max_nms` candidates (function default 30000).
6. Apply score-ordered NMS, then keep at most `max_det` rows (default 300).

Prediction confidence normally defaults to 0.25. The configuration's NMS IoU threshold is **0.7**, passed explicitly by the predictor; the standalone NMS function's signature default **0.45** is not the normal predictor setting. Thresholds are user-configurable. See [`cfg/default.yaml`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/cfg/default.yaml) and `DetectionPredictor.__init__()`.

### 7.3 NMS arithmetic

For two corner-format boxes:

```text
intersection_w = max(0, min(x2a,x2b) - max(x1a,x1b))
intersection_h = max(0, min(y2a,y2b) - max(y1a,y1b))
intersection = intersection_w * intersection_h
IoU = intersection / (area_a + area_b - intersection)
```

Boxes use continuous coordinates; no `+1` pixel convention is added. Greedy NMS sorts by score, keeps the highest remaining box, and removes overlapping lower-scoring boxes when IoU exceeds the threshold, repeating until exhausted. Default class-aware NMS adds `class_id*max_wh` to all four coordinates before comparison (`max_wh=7680` by default); class-agnostic NMS uses no class offset. The source dispatches to torchvision NMS if already available under the relevant conditions, otherwise `TorchNMS.nms()`.

The per-image output is `[N,6]`: `(x1,y1,x2,y2,confidence,class_id)`. N varies with the image and thresholds and can be zero. NMS belongs to the predictor pipeline, not to the standard Detect module's forward graph.

### 7.4 Restore original-image coordinates

`construct_result()` calls `scale_boxes(input_shape, boxes, original_shape)` and stores the scaled boxes in `Results`. **This pinned implementation accounts for the two effective resize gains after integer rounding**, rather than always dividing both axes by the ideal scalar r.

When `ratio_pad` is omitted, it reconstructs:

```text
gain = min(H_input/H0, W_input/W0)
Hr = round(H0*gain)               Wr = round(W0*gain)
gain_y = Hr/H0                   gain_x = Wr/W0
pad_x = round((W_input-Wr)/2 - 0.1)
pad_y = round((H_input-Hr)/2 - 0.1)
x_original = (x_input-pad_x)/gain_x
y_original = (y_input-pad_y)/gain_y
```

Apply this to both corners and clip x to `[0,W0]`, y to `[0,H0]`. If explicit `ratio_pad` is supplied, `scale_boxes()` reads its gains in `(gain_y,gain_x)` order and padding in `(pad_x,pad_y)` order. Retaining the actual resize/pad metadata is useful in a custom pipeline, especially if preprocessing settings differ from centered standard letterboxing.

Example: 1280×720 input resized to 640×360 has `gain_x=gain_y=0.5` and top padding 140. A network box `(100,180,300,400)` restores to `(200,80,600,520)`. Confidence and class ID are unchanged.

## 8. Training supplement: assignment and three losses

Source: [`utils/loss.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/loss.py), `v8DetectionLoss.__init__()`, `preprocess()`, `bbox_decode()`, `get_assigned_targets_and_loss()`, `loss()`, `BboxLoss.forward()`, `DFLoss.__call__()`; [`utils/tal.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/tal.py), `TaskAlignedAssigner`, `bbox2dist()`; [`utils/metrics.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/utils/metrics.py), `bbox_iou()`.

Training returns raw logits and feature maps. The criterion permutes box logits to `[B,8400,64]` and class logits to `[B,8400,80]`, decodes box distances using softmax and the same `[0,...,15]` expectation, and forms **xyxy** boxes for loss/assignment. Ground-truth normalized xywh coordinates are converted into pixel xyxy coordinates. Training does not apply confidence filtering or NMS.

### 8.1 Task-aligned target assignment

`v8DetectionLoss` constructs `TaskAlignedAssigner(topk=10,alpha=0.5,beta=6.0,...)`. These are the loss caller's settings; the assigner class's own signature has different defaults.

Candidates are selected from grid points lying inside ground-truth boxes. The alignment metric combines the predicted score for the ground-truth class with localization quality:

```text
alignment = class_probability^0.5 * overlap^6
```

Here the implementation's overlap is **CIoU clamped to nonnegative values**, via `iou_calculation()`. It selects the top candidates per ground truth, resolves multiple-ground-truth assignments using the largest overlap, and forms foreground masks, target boxes, and class targets. The one-hot class targets are multiplied by normalized alignment quality, so positive targets can be fractional rather than exactly 1. Assignment uses detached predictions under no-gradient logic; gradients flow through the losses, not through the discrete assignment decisions.

### 8.2 Classification, box, and DFL losses

Let `S=max(sum(target_scores),1)` and let a foreground candidate's weight `w_i` be the sum of its target class scores.

**Classification:** `BCEWithLogitsLoss` is applied to every candidate/class pair, with soft assigned targets:

```text
BCE(z,t) = max(z,0) - z*t + log(1+exp(-abs(z)))
L_cls = Σ_i Σ_c BCE(z_ic,t_ic) / S
```

The source supports optional per-class weights when present on the model. No additional objectness loss is used.

**Box:** foreground decoded corner boxes use weighted complete IoU loss:

```text
L_box = Σ_foreground w_i * (1-CIoU(pred_i,target_i)) / S
CIoU = IoU - center_distance²/enclosing_diagonal² - alpha*v
v = 4/pi² * (atan(w_target/h_target)-atan(w_pred/h_pred))²
alpha = v/(1-IoU+v+eps)
```

`bbox_iou()` supplies numerical epsilons and computes alpha without gradient tracking. Box loss and DFL use grid-unit targets after dividing assigned pixel boxes by their per-candidate strides.

**Distribution focal loss:** `bbox2dist()` converts each target box to target `(l,t,r,b)` distances from its grid point. Targets are clamped to `[0,14.99]` for 16 bins, allowing both adjacent indices to be valid. For one target side distance `d`, with `k=floor(d)` and `f=d-k`:

```text
L_side = -(1-f)*log_softmax(z)[k] - f*log_softmax(z)[k+1]
L_DFL = Σ_foreground w_i * mean_over_four_sides(L_side_i) / S
```

For `d=3.25`, bins 3 and 4 receive weights 0.75 and 0.25. This encourages a distribution representing the fractional target distance. It differs from taking an expectation during inference, although both operate on the same box logits.

The criterion applies configurable gains to the three components. At this commit the default gains are `box=7.5`, `cls=0.5`, `dfl=1.5`, from [`cfg/default.yaml`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/cfg/default.yaml). Its `loss()` returns the gain-scaled three-component vector multiplied by batch size and detached loss items; the training caller sums the components for optimization. With no foreground, box/DFL contributions are zero while classification still trains background predictions.

## 9. Kernel workload arithmetic and memory accounting

Source correspondence: [`nn/modules/conv.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/conv.py), `Conv`, `Concat`; [`nn/modules/block.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/block.py), `C2f`, `SPPF`, `DFL`; [`nn/modules/head.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/modules/head.py), `Detect.forward_head()`; [`nn/tasks.py`](https://github.com/ultralytics/ultralytics/blob/ce1399439b93c490b648b55dedd0a6334f0199da/ultralytics/nn/tasks.py), `BaseModel._predict_once()`.

The following costs are analytical counts derived from the module dimensions, not measured latency. They exclude image resize, BN/SiLU, bias additions, pooling comparisons, residual additions, sigmoid/softmax, decoding, copying, and NMS unless explicitly stated.

### 9.1 Convolution MACs

```text
MACs = B * H_out * W_out * C_out * (C_in/groups) * k_h * k_w
weights = C_out * (C_in/groups) * k_h * k_w
```

One multiply-accumulate is one MAC. Under the convention of counting a multiply and an add separately, convolution FLOPs are approximately `2*MACs`; this convention must be stated when comparing reported GFLOPs. A fused multiply-add instruction does not make the two conventions interchangeable.

Example: module 0 uses `320*320*16*3*3*3 = 44,236,800 MACs`. A 1×1 Conv reduces channels at each spatial location; a dense 3×3 Conv performs nine spatial positions per input channel. Doubling both channel dimensions approximately quadruples MACs at fixed resolution. Width scaling does not change the input RGB width, prediction widths, or all Detect hidden widths proportionally, and channel caps/rounding also affect the total.

For C2f, with hidden width `c=C_out/2`, spatial area `A=H*W`, batch 1:

```text
MACs_C2f = A * [C_in*(2c) + n*(2*9*c*c) + ((2+n)*c)*C_out]
```

For module 9 SPPF, the learned convolution MACs are `400*(256*128+512*256)=65,536,000`. The three 5×5 pools add comparison and memory work separately.

| Module | Learned-convolution MACs (millions) |
|---:|---:|
| 0 | 44.2368 |
| 1 | 117.9648 |
| 2 | 183.5008 |
| 3 | 117.9648 |
| 4 | 314.5728 |
| 5 | 117.9648 |
| 6 | 314.5728 |
| 7 | 117.9648 |
| 8 | 183.5008 |
| 9 | 65.5360 |
| 10 | 0.0000 |
| 11 | 0.0000 |
| 12 | 235.9296 |
| 13 | 0.0000 |
| 14 | 0.0000 |
| 15 | 235.9296 |
| 16 | 58.9824 |
| 17 | 0.0000 |
| 18 | 196.6080 |
| 19 | 58.9824 |
| 20 | 0.0000 |
| 21 | 196.6080 |
| 22 | 1810.6368 |
| **Total** | **4371.4560** |

The total is **4.371456 billion learned-convolution MACs**, or **8.742912 billion FLOPs** under the two-operations-per-MAC convention. Zero entries mean no learned convolution, not zero runtime cost. The fixed DFL projection adds `4*8400*16=537600` MACs if counted as a convolution; softmax is additional. The graph contains **63 learned Conv2d operations**: 57 Conv-BN-SiLU blocks and six biased linear prediction convolutions, plus the fixed DFL projection. There are 10 internal Bottlenecks and six residual additions. A scalar parameter count from these shapes is **3,157,200**, including the 16 fixed DFL weights, consistent with the YAML summary; profiler totals can differ because they include other operators.

### 9.2 Activation storage and data movement

For an activation tensor, storage is `B*C*H*W*bytes_per_element`. FP32 uses 4 bytes; FP16 uses 2. The figures below describe tensor payloads, not allocator reservations, temporary convolution workspaces, or total peak memory.

| Tensor/output | Elements | FP32 MiB | FP16 MiB |
|---|---:|---:|---:|
| Input `[1,3,640,640]` | 1,228,800 | 4.6875 | 2.3438 |
| Module 0 `[1,16,320,320]` | 1,638,400 | 6.2500 | 3.1250 |
| Module 10 upsample `[1,256,40,40]` | 409,600 | 1.5625 | 0.7813 |
| Module 11 concat `[1,384,40,40]` | 614,400 | 2.3438 | 1.1719 |
| Module 13 upsample `[1,128,80,80]` | 819,200 | 3.1250 | 1.5625 |
| Module 14 concat `[1,192,80,80]` | 1,228,800 | 4.6875 | 2.3438 |
| Module 17 concat `[1,192,40,40]` | 307,200 | 1.1719 | 0.5859 |
| Module 20 concat `[1,384,20,20]` | 153,600 | 0.5859 | 0.2930 |
| Raw box logits `[1,64,8400]` | 537,600 | 2.0508 | 1.0254 |
| Raw class logits `[1,80,8400]` | 672,000 | 2.5635 | 1.2817 |
| Decoded predictions `[1,84,8400]` | 705,600 | 2.6917 | 1.3458 |

MiB means `2^20` bytes. Parameter storage for 3,157,200 scalar parameters is approximately 12.04 MiB in FP32, excluding BatchNorm running-statistic buffers and other buffers.

**Concatenation:** an ordinary materialized concat reads the input payload and writes an equal-sized output payload. Module 14 alone moves approximately 9.375 MiB in FP32 for one read plus one write, before the next Conv reads it again. The four top-level concatenations together write 2,304,000 elements; C2f and SPPF add further internal concatenations. They perform no useful convolution arithmetic but consume bandwidth and allocate storage.

**Upsampling:** an explicit ×2 nearest output has four times its input's elements. The two top-level upsamplers together write 1,228,800 elements. A tiled implementation can reuse source values, but output traffic and the downstream read remain if the tensor is materialized.

**Saved graph features:** the unique saved outputs `[4,6,9,12,15,18,21]` total 1,638,400 elements, or 6.25 MiB in FP32. In `_predict_once()` these references remain in the saved-output list for the remainder of the forward call; they are not copies of the same outputs. This aggregate is not peak memory: current activations, C2f intermediates, concat buffers, head intermediates, workspaces, and raw outputs can coexist. Ordinary non-export evaluation also returns the raw dictionary containing `feats`, retaining the three Detect input feature tensors beyond the forward return.

A custom inference scheduler can release saved features after their last consumer: module 4 after 14, 6 after 11, 9 after 20, 12 after 17, and 15/18/21 after their respective head branches are computed. Never overwrite a tensor while a later branch still needs it. Within backbone Bottlenecks, the residual input must survive both convolutions until addition; within C2f, each intermediate must survive until the final projection has consumed its channel slice.

`view`, `transpose`, `permute`, and `chunk` can be metadata-only operations, but strides and contiguity matter. For example, a C2f channel slice may require honoring a larger batch stride for batches above 1. A reshape after a permutation can require a copy; a kernel must not assume every logical reshape produces a contiguous buffer for free.

### 9.3 Kernel mapping and optimization opportunities

| Computation family | Required behavior | Kernel consideration |
|---|---|---|
| Dense 3×3/1×1 Conv | Correct padding, channel reduction, stride, bias | Tile spatial/channel dimensions; compare direct, implicit-GEMM, and library approaches for these sizes. |
| BN + SiLU | Stored evaluation statistics and `z*sigmoid(z)` | Fold BN into weights/bias; put SiLU in the Conv epilogue to reduce memory passes. |
| Residual addition | Backbone Bottlenecks only; add after second SiLU | Can share the second Conv epilogue if the residual input remains accessible. |
| C2f split + concat | Preserve `[A,B0,B1,...,Bn]` channel order | Views avoid split copies; a projection consuming separate channel segments can avoid a concat buffer. |
| SPPF | Three sequential stride-1 max pools, correct border semantics | Reuse pooled intermediates and account for halo loading and comparisons. |
| Upsample + concat | Nearest ×2 mapping and source channel order | A downstream Conv can read replicated samples and channel segments directly instead of materializing both operations. |
| DFL | Four independent 16-bin softmax reductions and expectations | Fuse stable softmax, weighted reduction, point decode, and stride scaling; preserve bin axis and candidate order. |
| Class sigmoid + filtering | Independent probabilities and threshold comparison | Fuse score computation/max-class selection/compaction when the output contract permits it. |
| NMS | Score ordering, class separation, IoU threshold, output cap | Workload is data-dependent; keep compaction and sorting costs separate from network Conv timings. |
| Image preprocessing | Linear resize, padding 114, BGR→RGB, BCHW, divide by 255 | Fuse compatible conversion/layout steps; match OpenCV resize semantics for numerical comparison. |

These are proposed implementation opportunities, not statements that the official PyTorch graph already performs those fusions. In particular, convolution consuming disjoint C2f/concat segments must still accumulate every input channel with the corresponding weight slice. If split accumulation changes reduction order, numerical differences must be assessed.

For kernel validation, compare with the pinned implementation at several checkpoints: every top-level output; C2f branch and residual outputs; raw head logits; DFL expected distances; decoded input-space boxes and scores; NMS selections; and restored original-space coordinates. Test odd-padding/non-square original images, empty detections, overlapping boxes from the same and different classes, and FP32/FP16 tolerances. Post-NMS row order and count can change near thresholds or tied scores even for small upstream numerical errors, so validate logits/boxes before diagnosing an NMS difference.

## 10. Local computation references and verification boundary

The relevant official source files are copied byte-for-byte into [computation reference/ultralytics](ultralytics). Start with the [local README and function index](README.md), and consult the [standard-v8 usage audit](YOLOv8-USAGE-AUDIT.md) for the precise execution paths and exclusions. The source paths below are relative to that package directory; the original sections retain pinned upstream links. The snapshot includes full official files, so shared files still contain out-of-scope model classes. Follow only the standard-v8 functions identified here. These Python files specify computations and invoke PyTorch operators; they do not contain PyTorch/cuDNN low-level Conv or Upsample kernel implementations and are not a standalone installable Ultralytics package.

| Topic | File | Class/function to follow |
|---|---|---|
| Graph definition and scale constants | `cfg/models/v8/yolov8.yaml` | `backbone`, `head`, `scales` |
| Graph construction and execution | `nn/tasks.py` | `yaml_model_load`, `guess_model_scale`, `parse_model`, `DetectionModel.__init__`, `BaseModel._predict_once`, `BaseModel.fuse` |
| Basic convolution and concat | `nn/modules/conv.py` | `autopad`, `Conv.forward`, `Conv.forward_fuse`, `Concat.forward` |
| Residual/CSP/pooling/integral | `nn/modules/block.py` | `Bottleneck`, `C2f`, `SPPF`, `DFL` |
| Prediction branches and decode | `nn/modules/head.py` | `Detect.forward_head`, `forward`, `_inference`, `_get_decode_boxes`, `decode_bboxes` |
| Points, box distances, assignment | `utils/tal.py` | `make_anchors`, `dist2bbox`, `bbox2dist`, `TaskAlignedAssigner` |
| Preprocessing | `engine/predictor.py` | `BasePredictor.pre_transform`, `preprocess`, `inference` |
| Letterbox geometry | `data/augment.py` | `LetterBox.get_params`, `apply_image` |
| Detection result construction | `models/yolo/detect/predict.py` | `DetectionPredictor.postprocess`, `construct_result` |
| Filtering and suppression | `utils/nms.py` | `non_max_suppression`, `TorchNMS.nms` |
| Coordinate conversion/restoration | `utils/ops.py` | `xywh2xyxy`, `scale_boxes`, `clip_boxes`, `make_divisible` |
| Training criterion | `utils/loss.py` | `v8DetectionLoss`, `BboxLoss`, `DFLoss` |
| CIoU computation | `utils/metrics.py` | `bbox_iou` |
| BN settings/folding | `utils/torch_utils.py` | `initialize_weights`, `fuse_conv_and_bn` |
| Thresholds and loss gains | `cfg/default.yaml` | `conf`, `iou`, `max_det`, `box`, `cls`, `dfl` |

The layer shapes, all five scaling configurations, saved-feature indices, 63 learned convolution count, parameter count, and convolution MAC totals were checked with independent scalar arithmetic against the downloaded YAML and module constructors. The specified source paths and compatibility branches were inspected directly. The document does **not** claim that a PyTorch forward, exported engine, kernel implementation, latency benchmark, or trained-weight accuracy evaluation was executed: PyTorch was unavailable in the Python environment used for this documentation pass. Those runtime checks remain necessary when implementing kernels.
