# Single-case convolution microkernel driver

> Current project machine: **ECE006** (`ece006.ece.local.cmu.edu`), Xeon E5-2640 v4 (Broadwell, AVX2/FMA; no AVX-512). Use ECE006 for new runs. ECE018 measurements, assembly audits, and artifact names below are historical and do not describe ECE006.

On ECE006, build `make driver_avx256 driver_avx256_tile`, then run `./driver_avx256 0` and `./driver_avx256_tile 0` for correctness. The AVX-512 commands and fixed 3.2/2.1 timing assumptions below belong to the historical experiment.

```sh
cd csrc/tests/conv_microkernel
make
./driver          # correctness plus timing, 1000 repetitions per batch
./driver 10000    # optional timing repetition count
./driver 0        # correctness only
```

The default executable is ./driver in this directory. make test and make bench
remain available. BUILD can override the output directory.

One large case: ci=512, co=8, k=3, stride=1, no padding/bias, ni=1,
input shape [3,512,5,55], output shape [3,8,3,53]. The kernel computes
48 positions x 8 channels in row zero of image 1, reducing 4608 terms per
output (3,538,944 FLOPs per call). The actual conv2d_f32 is linked separately.

Every computed output is compared with an independent double-precision scalar
reference, tolerance 1e-4+1e-4*abs(reference). Two initial output patterns
(NaN and finite sentinels) check overwrite semantics, untouched outputs in all
batches, and allocation guards. Nonfinite results fail. Failure exits nonzero
and suppresses timing. The kernel's experimental API is described in conv.h;
it is incompatible with the former full-convolution callers.

After correctness and warmup, seven timing batches report the median using
RDTSC and the matrix lab driver's frequency constants:

- estimated cycles = TSC ticks * 3.2 / 2.1
- FLOPs/cycle = 3,538,944 / estimated cycles
- FLOPs/s = 3,538,944 * 2.1e9 / TSC ticks

Ticks are normalized per call. Cycle estimates assume maximum turbo, which
may differ from the actual AVX frequency. FLOPs/s assumes a 2.1 GHz TSC.
The Silver 4208 FP32 theoretical peak is 32 FLOPs/core-cycle.

Sanitizer check on this host (GCC's ASan runtime is unavailable):

```sh
make test CC=clang BUILD=../../../build/conv-microkernel-clang-sanitize CFLAGS='-O1 -g -std=c11 -Wall -Wextra -fsanitize=address,undefined -fno-omit-frame-pointer'
```

The build adds -mavx512f; an AVX-512F CPU is required.

## 256-bit comparison and warmup

make now builds driver (original AVX-512 kernel) and driver_avx256 (AVX2/FMA).
Both accept ./driver[_avx256] ITERATIONS, default 1000, maximum 10000000.
0 means correctness only. Each performs ITERATIONS untimed warmup calls and
seven trials of ITERATIONS timed calls. Larger counts warm caches and let the
CPU settle, but do not guarantee maximum turbo frequency.

The 256-bit implementation computes the identical output region and FLOP count
using four 24-position x 4-channel tiles per 48x8 region. This keeps 12 vector
accumulators plus 3 inputs and 1 broadcast in the 16-register AVX register set.
It repeats the reduction for each tile; this is a comparison of implementations,
not an isolated instruction-throughput test. make test checks both executables.

For a longer comparison pinned to the same core:

```sh
taskset -c 2 ./driver 10000
taskset -c 2 ./driver_avx256 10000
```

The AVX2 target uses -mtune=skylake to avoid GCC 8 generic tuning splitting
256-bit loads into 128-bit loads and insert instructions. Both versions passed
Clang AddressSanitizer/UndefinedBehaviorSanitizer correctness checks.

### Independent AVX256 tile experiment

`make driver_avx256_tile` builds a 24-position x 4-channel tile, specialized
for a 3x3 filter, stride 1, no bias/padding. Run
`taskset -c 2 ./driver_avx256_tile 30000`. The argument controls warmup
and repetitions per trial. Checks all outputs against a double reference and
checks untouched output regions and guards before timing.

Each trial reports `actual` FLOPs per hardware core cycle using a per-thread
Linux perf CPU_CYCLES event around the timed loop (user mode only). Counter
multiplexing is rejected. `estimated` uses the lab's fixed 3.2/2.1 ratio.
`GHz` is cycles divided by elapsed TSC time assuming 2.1 GHz TSC, not a
frequency sensor; descheduling can lower this effective value. Perf access
is required for timed runs, but not correctness-only runs (`0`).

Twelve accumulators, three input vectors and one live weight fit sixteen
YMM registers. The three filter columns are unrolled. No vector stack
accesses were found in the GCC -O3 assembly on ece018.
