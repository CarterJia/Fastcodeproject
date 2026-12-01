# Current 3x3 stride-1 convolution test

Run from this directory:

```sh
make             # builds ./driver and Intel-syntax conv.s; runs nothing
./driver 0 100   # shape ID 0, 100 timed full convolutions
./driver 14 0    # correctness only for small batch/border check
make clean       # removes driver and conv.s
```

Exactly two integer arguments: shape ID and timed iteration count. The commented
table in driver.c maps IDs 0-13 to every distinct 3x3 stride-1 YOLOv8n workload
in `computation reference/YOLOv8n-CONV-WORKLOADS.csv`. IDs 14-15 are synthetic
checks. Stride-2 and 1x1 are unsupported by the current entry point and are not
silently changed or routed to another implementation.

Input is prepared as NHWC with a physical one-pixel zero border; weights are
HWIO and output is NHWC. Physical padded H/W are passed to the kernel; tile
coordinates refer to the original image. No bias, BN, or activation. Preparation
is outside timing. The legacy generate.py and fixture files are not used.

Each iteration computes the FULL convolution. Six-pixel tiles cover every row;
a remainder uses a final tile at width-6, overwriting some identical results.
This redundant computation is timed. Useful FLOPs count each mathematical
output once; executed FLOPs include the repeated tail work. Both count 2/FMA.

Every invocation first checks every output against an independent double
reference using original unpadded input and explicit boundary checks. Outputs
start as NaNs and output guards are checked. Tolerance is
`2e-5 + 2e-4*abs(reference)`. Positive iteration counts run three full warmups
after the correctness call, then exactly the requested number of timed calls.

Serialized LFENCE/RDTSC/LFENCE ticks are scaled by `3.2/2.1`. The headline MAX
uses the fastest measured iteration, not the median. These are scaled reference
cycles, not actual hardware core cycles. CPU affinity can be selected externally:
`taskset -c 2 ./driver 0 100`.
