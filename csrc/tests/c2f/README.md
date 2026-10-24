# Standalone scalar C2f reference

`../../layers/c2f.c` is a readable baseline for designing your own kernels.
It implements convolution, SiLU and residual addition in ordinary C loops,
independently of Chris's AVX-512 convolution and the shared Concat placeholder.
It works on ARM and x86 and links only the C math library. It is not an
optimized implementation or an integrated full-model inference path.

## Run the Python comparison

From the repository root, with a Python environment containing PyTorch and NumPy:

```sh
make -C csrc/tests/c2f test
make -C csrc/tests/c2f test-yolo
# Or choose an existing Python environment:
make -C csrc/tests/c2f test PYTHON=/path/to/python
```

The test compiles only `c2f.c` into `build/c2f/libc2f.so` and calls it via
ctypes. Python is the test harness; the C implementation never calls Python.
Override `CC` and `CFLAGS` through environment variables if needed. No
Ultralytics installation or model download is required: the test extracts
and executes the actual `autopad`, `Conv`, `Bottleneck` and `C2f` definitions
from the repository's Python reference files using Python's AST module.

The default seven cases cover batch > 1, rectangular/one-pixel spatial
dimensions, odd channel counts, 0/1/2/3 Bottlenecks, shortcut on/off and NULL
bias pointers. Tests use seeded random inputs/weights and nontrivial BN
statistics. BN is folded with PyTorch's `fuse_conv_bn_eval`, and the folded
Python result is checked against the unfused eval result before C comparison
(except the separate NULL-bias case, which explicitly zeroes folded biases).

`test-yolo` adds all eight actual YOLOv8n C2f configurations, for 15 cases.
These are synthetic tensors at real model sizes, not checkpoint inference.
Every C output must be finite and satisfy:

```text
abs(C - PyTorch) <= 1e-4 + 1e-4 * abs(PyTorch)
```

Repeated calls exercise scratch reuse; sentinel guards check buffer bounds,
and invalid configuration/undersized scratch checks verify early rejection.
The test is for correctness, not performance measurement.

## C interface and memory layout

Include `c2f.h` and link `c2f.c` with `-lm`. All tensors are FP32. Input/output
are contiguous NCHW; weights are OIHW. The implementation supports stride 1,
groups 1, dilation 1 and preserves H/W. For the current model, use:

```c
C2fConfig cfg = {
    .cin = 64, .cout = 64, .hidden = 32, .blocks = 2, .shortcut = 1
};
size_t scratch_count = c2f_workspace_floats(&cfg, H, W);
/* Allocate scratch_count floats; set up input/output and BN-folded weights. */
int status = c2f_forward_scalar(input, output, N, H, W,
                                &cfg, &weights, scratch, scratch_count);
```

`weights.cv1` has shape `[2*hidden, cin, 1, 1]`; `weights.cv2` has shape
`[cout, (2+blocks)*hidden, 1, 1]`. `weights.bottlenecks[i].cv1/cv2` each
have shape `[hidden, hidden, 3, 3]`. Each bias has one value per output
channel, or may be NULL for zero bias. Parameters must already include BN
folding. Output contains `N*cout*H*W` floats. All buffers are caller-owned
and nonoverlapping; allocate/free outside future timed regions.

Scratch holds `(blocks+3)*hidden*H*W` floats, reused one image at a time:

```text
[ A | B0 | B1 | ... | Bn | temporary ]
```

The first 1x1 Conv+SiLU writes A and B0. Each Bottleneck reads the previous
branch, uses `temporary` for its first 3x3 Conv+SiLU, and writes the next
branch with its second 3x3 Conv+SiLU. Optional residual addition follows
the second SiLU. The branches already have the required concat ordering;
the final 1x1 Conv+SiLU reads them directly. No branch is overwritten early.

## Starting your kernel design

Keep `c2f_forward_scalar` as the correctness baseline. Start a separate
optimized implementation and compare both against the same PyTorch results.
`conv_silu_scalar` is the straightforward convolution loop to study first.
Later investigate SIMD/register tiles, cache blocking, and activation/add
fusion. Use a native C timing harness on the target machine for performance;
this Python comparison includes setup and is not a kernel benchmark.

The existing `../conv/` and `../conv_microkernel/` workflows are unchanged.
