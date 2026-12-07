# YOLOv8 SPPF correctness tests

`sppf_forward_f32` computes the complete block: 1x1 convolution + SiLU,
three sequential 5x5 stride-1 pools, ordered channel concatenation, and
another 1x1 convolution + SiLU. Both convolutions use BN-folded parameters.
This is the original YOLOv8 activation configuration, without a shortcut.

The layer reuses the production max-pool kernel. The new `conv1x1` kernel
extends the project's experimental AVX2 4-output-channel by 24-position tile
to complete feature maps with bias, activation, and exact spatial/channel
remainders. The experimental `conv2d_f32` API only computes a partial tile,
requires AVX-512, and cannot run this workload on Broadwell. Its source and
existing convolution test workflows are unchanged. No BLAS dependency is added.

## API and workspace

Include `sppf.h` and compile `layers/sppf.c`, `layers/maxpool.c`,
`kernels/conv1x1.c`, `kernels/maxpool.c` and `kernels/silu.c`. Compile the
1x1 kernel with `-fopenmp`, the SiLU source with `-mavx2 -mfma`, and link
with `-fopenmp -lm`. The Makefiles supply these flags.
Set `OMP_NUM_THREADS` to choose how many workers share the output channels.
Input/output are contiguous FP32 NCHW; weights are OIHW. All storage is
caller-owned and disjoint. Bias may be NULL. No allocation occurs in the layer.

```c
SppfConfig config = {.cin = 256, .cout = 256};
size_t count = sppf_workspace_floats(&config, 20, 20);
/* Allocate input, output, weights, and count floats of scratch. */
int status = sppf_forward_f32(input, output, 1, 20, 20,
                             &config, &weights, scratch, count);
```

Hidden channels are `cin/2`. Workspace is reused per image across a batch:
`[A | pool(A) | pool(pool(A)) | pool(pool(pool(A))) | pooling scratch | packed input]`.
The first four slices already have concat order, eliminating a separate copy.
The two convolutions rebuild and reuse the packed-input buffer. At
`[1,256,20,20]`, workspace is 414,176 floats / 1,656,704 bytes.

## Run on ECE006

Sync current files, including uncommitted changes, and verify hostname -s is
ece006 before running the following from the repository root. Clang is used
for sanitizers because ECE006's GCC sanitizer runtime is missing.

```sh
make -C csrc/tests/sppf all check sanitize
OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 \
  python3 csrc/tests/sppf/export_reference.py . \
  build/sppf/reference.bin build/sppf/libsppf.so
```

The exporter requires the existing checkpoint, eight existing 640x640 images,
and the project's PyTorch/Ultralytics environment. It verifies eight full
outputs and 32 intermediate tensors against PyTorch within
2e-4 + 2e-4 * abs(reference). C tests independently use scalar
double-accumulating convolution and direct 25-position pooling for 220 cases,
including tails, batches, missing biases, unaligned buffers, scratch poisoning,
and invalid arguments. ASan/UBSan checks the same independently allocated cases.
