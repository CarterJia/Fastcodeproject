# No-packing blocking sweep

3x3 stride-1 AVX2 convolution over a horizontal panel of full 24-position
tiles. Original NCHW input and OIHW weights, no input copying or packing.
One output row only: this is a panel benchmark, not a full-layer benchmark.
All output channels and all input channels participate in each output.
Each microkernel holds 24 positions x 4 output channels in 12 accumulators.
Reduction blocks reload/store output partial sums; those costs are timed.

Input-channel blocks: 8,16,32,64,128. Output-channel blocks: 16,64.
Spatial blocks: 1 or 4 adjacent microtiles (24 or 96 output positions,
clamped to the actual panel length). Four outer-to-inner block orders:

- mode 1: spatial, output-channel, input-channel (TOC)
- mode 2: spatial, input-channel, output-channel (TCO)
- mode 3: output-channel, input-channel, spatial (OCT)
- mode 4: input-channel, spatial, output-channel (CTO)
- mode 0: unblocked baseline, spatial tile then four output channels,
  with full input-channel reduction in each microkernel call.

80 blocked configurations plus baseline. Five correctness geometries,
including ci=33/co=20 and clamped block tails: 405 configurations checked
against double-accumulated scalar references, also under ASan/UBSan.
Four timed geometries (ci,co,hi,wi,number of 24-position tiles):
(512,16,5,55,2), (64,64,80,80,3), (32,64,160,160,6),
(128,128,40,80,3). Input row/channel pitches remain the original dimensions.
No spatial remainder, border padding, bias, activation, or stride 2.

GCC -O3 -mavx2 -mfma -mtune=skylake. Single thread pinned to logical CPU 2.
Warm reusable buffers, 10 warmup invocations; adaptive repetitions >=5ms
per sample, five rounds with permuted configuration order. Survey selects
the best blocked configuration per shape per host, then independently
rechecks it against the baseline with nine rounds and >=30ms samples.
Use confirmation medians, not the best single timing.

Cycle metric: LFENCE/RDTSC/LFENCE ticks * 3.2/2.1 (scaled estimates,
not hardware core cycles). Also records CLOCK_MONOTONIC wall GFLOP/s.
FLOPs = 2 * 24 * tiles * co * ci * 9.

`make check`, `make sanitize`, `make run` execute on AVX2 Linux.
Local survey.py discovers Xeon Silver machines among ece015--031 and copies
bench_linux into unique /tmp directories using the user's SSH credentials,
then runs one benchmark process per host. Raw CSV, CPU metadata, logs,
per-host confirmation trials and summary.json are in survey_results/.
Production conv.c and existing benchmarks remain unchanged.
