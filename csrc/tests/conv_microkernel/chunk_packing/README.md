# 24-column input chunk experiment

Isolated experiment; production conv.c is unchanged. Assumes FP32, stride 1,
3x3 filters, 24 output positions, output channels divisible by 4. Packing is
performed once before correctness checks and timed calls. Not a full-layer benchmark.

For 32 KiB, 8-way L1, way-size is 4096 bytes. A [Z][3][24] input panel
uses 288*Z bytes. The smallest positive Z making that an exact multiple of
4096 is 128: 36864 bytes, nine way-size units, already larger than L1.

24 output positions require 26 input columns. Layout 3 keeps 24 columns
in the main array and puts two additional columns per row in a separate
halo array. The main array is 4096-byte aligned. Channel blocks are
contiguous [Z][3][24] slices of it; at Z=128 each starts 4096-byte aligned
(for benchmark ci=512). The selected batch uses the same alignment.
The halo adds 3072 useful bytes per 128-channel block; it does not count
as part of the main chunk's exact 4096-byte multiple.

The final vector for kx=1/2 loads from the main allocation, then replaces
one/two lanes with halo values. Allocated padding makes the final overread
safe. This reconstruction is timed, but packing is not. No input-window
duplication or im2col layout is used.

PACK_LAYOUT:
- 0: original [ci][5][55] test input.
- 1: prior packing [ci][5][32], only three rows used.
- 2: compact [ci][3][26].
- 3: requested [ci][3][24] with separate [ci][3][2] halo.
- 4: compact-height padded [ci][3][32].

BLOCK_CI=0 traverses all input channels per output-channel group.
BLOCK_CI=16/32/128 loops input-channel blocks outside output-channel groups,
reloading partial sums between blocks. Changing BLOCK_CI does not repack
these contiguous channel slices; it changes when the next slice is visited.
Weights stay OIHW, outputs stay NCHW. Width is the physical packed row pitch,
not the logical original input width. No stride-2 handling is implemented.

```sh
make test
PACK_LAYOUT=3 BLOCK_CI=128 TEST_CO=16 GAP_CI=512 taskset -c 2 ../../../../build/avx2-chunk-packing/bench 1000
make sweep
```

The sweep uses ci=512, co=4/16/64, all five layouts, blocks=0/16/32/128,
three randomized repetitions, seven trials per repetition with N warmup
calls and N calls per trial (N=max(300,16000/co)). Timing uses hardware
CPU cycles, not an assumed clock. Reference checks use original input
values and double accumulation, plus output sentinels and guards.
