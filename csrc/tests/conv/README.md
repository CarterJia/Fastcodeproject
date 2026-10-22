# Standalone convolution development

Run on the Linux project machine. From the repository root:

```sh
cd csrc/tests/conv
make                 # compile driver.c + ../../kernels/conv.c only
make generate        # create five small PyTorch reference cases, once
make test            # compare all outputs; nonzero exit on failure
make bench           # validate, warm up, time repeated C calls
```

After editing `csrc/kernels/conv.c`, run `make test` or `make bench` again.
Both rebuild automatically. No Python is involved in the C driver execution;
Python/PyTorch is needed only for `make generate`. `make` alone just builds.
From the repository root, the equivalent is `make -C csrc/tests/conv test`.

The current conv.c uses AVX-512F: an O=4, V=6 microkernel computes four output
channels by 96 output positions, with separate stride-1/2 interior paths and
a masked 4-by-16 boundary/remainder path. Each tile completes the full reduction.
The compiler target attribute enables AVX-512 for these helpers without global
ISA flags; unsupported CPUs return status 2. Packing/cache blocking are future
work. Keep its public declaration in
`csrc/include/conv.h`. No activation, residual add, or runtime BN is included.
Your teammates' kernels are not compiled or modified by this Makefile.
The older csrc/python bridge is optional and not part of this workflow.

The AVX-512 tile-edge suite also tests batches, channel tails, exact 96-position
tiles, and neighboring sizes, with square kernels/strides:

```sh
make generate SUITE=tiles DATA=../../../artifacts/conv/tiles
make test DATA=../../../artifacts/conv/tiles
```

## Actual YOLO shapes

```sh
make generate SUITE=yolo DATA=../../../artifacts/conv/yolo
make test DATA=../../../artifacts/conv/yolo
make bench DATA=../../../artifacts/conv/yolo ITERATIONS=10 WARMUP=2
```

The YOLO suite deduplicates convolution configurations from
`computation reference/YOLOv8n-CONV-WORKLOADS.csv`. Inputs, weights and bias are
seeded synthetic values, not captured activations/checkpoint weights. Metadata
records PyTorch version, seed and dimensions. The small suite covers strides
1/2, kernels 1/3, odd dimensions, batches, absent bias and boundary padding. All kernels are square and strides
are equal in both dimensions. References come from torch.nn.functional.conv2d.
Regenerate when changing the generator, not after every kernel edit.

Generated files live under artifacts/conv; the executable is build/conv/driver.
To run one case, create a manifest with just that fixture filename in the same
directory as the fixture, then pass it to the driver:

```sh
../../../build/conv/driver ../../../artifacts/conv/small/manifest.txt 20 3
```

## Measurement and compiler options

```sh
make bench CFLAGS='-O3 -march=native -std=c11 -Wall -Wextra' ITERATIONS=50
make test CC=clang BUILD=../../../build/conv-sanitize CFLAGS='-O1 -g -std=c11 -fsanitize=address,undefined -fno-omit-frame-pointer'
```

Builds run each time so changed flags take effect. Set CC, CFLAGS, LDFLAGS,
LDLIBS, PYTHON or BUILD on the make command line as needed. Do not use sanitizer
builds for performance conclusions. Default build has no fast-math.

Correctness requires |got-ref| <= 1e-4 + 1e-4*|ref| for every element and rejects
nonfinite outputs. Failure exits before that case is timed. Output storage is
initialized to NaN to catch missing writes. It reports maximum absolute error,
median/minimum wall time and nominal GFLOP/s (two FLOPs per dense MAC; includes
padding positions in the operation count). All repeated calls reuse the same
buffers: this is a warm-buffer kernel measurement, not end-to-end inference or
a cold-cache benchmark. Very small cases can be dominated by clock overhead;
use actual model shapes for performance conclusions. Record CPU and flags with
results; avoid concurrent loads. No multithreading is enabled by the driver.

## Fixture format

Little-endian: 8-byte magic CONV001 followed by a NUL byte; twelve int64 values
(N,Cin,Hin,Win,Cout,Kh,Kw,Sh,Sw,Ph,Pw,bias_present); then contiguous FP32 input
(NCHW), weights (OIHW), optional Cout-element bias and reference output (NCHW).
Output dimensions follow conv.h. Header and payload sizes are checked; fixtures
are trusted local generator output. A manifest contains one relative filename
per line. Do not treat .npy files as this format.

