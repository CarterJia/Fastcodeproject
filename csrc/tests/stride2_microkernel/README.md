# AVX2 stride-2 microkernel comparison

> Current project machine: **ECE006** (`ece006.ece.local.cmu.edu`), Xeon E5-2640 v4 (Broadwell, AVX2/FMA; no AVX-512). Use ECE006 for new runs. ECE018 measurements, assembly audits, and artifact names below are historical and do not describe ECE006.

Run `make check`, `make sanitize`, `make run` on AVX2 Linux.
Production conv.c is unchanged. kernels.c derives from the full tile in
../pack_pad_compare/conv_snapshot.c, specializes k=3, and retains its 12
accumulators (24 spatial outputs by 4 output channels per channel group).

Modes:
- 0: stride 1, [ci][3][32], contiguous loads.
- 1: stride 2, [ci][3][64], each row holds even[32], odd[32].
  Filter column 0 loads even[q], 1 odd[q], 2 even[q+1].
- 2: stride 2, contiguous [ci][3][56]. Each 8-output load selects eight
  alternating floats using two loadu instructions, shuffle, and permute.
  Physical row padding permits overreads beyond the 49 useful columns.

All modes produce [co][24] and support co divisible by 4. This is a full
microtile benchmark, not a complete convolution driver. No padding-edge or
output-remainder path is included. The supplied input patches are safely
padded. No bias, activation, or packing time is included. Input preparation
in the driver establishes the required layouts outside timing.

Every output is checked against a double-accumulated scalar reference based
on original input coordinates. 7 ci values x 3 co values x 3 implementations
= 63 checks, including ci=3,16,32,64,128,256,512 and co=4,16,64.

On ece018, pinned CPU 2, GCC -O3 -mavx2 -mfma -mtune=skylake. Seven rotating
rounds, 2000 warmup calls per measurement, adaptive repetition counts for
at least 10 ms samples. Buffers and weights reused (warm microkernel test).
Cycles are serialized LFENCE/RDTSC/LFENCE ticks * 3.2/2.1, matching the
requested legacy metric, NOT measured hardware core cycles. FLOPs per call
= 2 * 24 * co * ci * 9. Wall GFLOP/s uses CLOCK_MONOTONIC.

Compare modes 1/2 to assess stride-2 input strategies. Mode 0 is a throughput
reference with the same output count and arithmetic but a smaller input
footprint. These results cannot decide total pack+convolution performance.
