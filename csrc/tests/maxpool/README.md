# Max-pool correctness tests

The checked API in ../../include/maxpool.h provides 5x5 stride-1 pooling
with negative-infinity padding, caller-owned scratch, and unchanged NCHW
dimensions. Link ../../layers/maxpool.c and ../../kernels/maxpool.c.
AVX2 is required. The 20x20 path uses 480 scratch floats; other shapes use
separable horizontal and vertical passes.

Sync current sources to ECE006 and verify hostname -s is ece006 before
running these commands from the repository root:

```sh
make -C csrc/tests/maxpool all check sanitize
python3 csrc/tests/maxpool/export_inputs.py . build/maxpool/inputs.bin
make -C csrc/tests/maxpool check-real
```

check.c compares the production API against an independent scalar reference
for 513 cases, including narrow shapes, tails, negative values, batches,
output/workspace guards, and undersized scratch. Clang ASan/UBSan runs the
same checks. production_check.c verifies all 24 PyTorch pooling stages from
eight repository images, workspace sizing, and invalid arguments.
The exporter requires the existing checkpoint, 640x640 test images, and the
project's PyTorch/Ultralytics environment.
