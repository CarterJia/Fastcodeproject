# Packed AVX2 / AVX512 comparison using scaled RDTSC

> Current project machine: **ECE006** (`ece006.ece.local.cmu.edu`), Xeon E5-2640 v4 (Broadwell, AVX2/FMA; no AVX-512). Use ECE006 for new runs. ECE018 measurements, assembly audits, and artifact names below are historical and do not describe ECE006.

On ECE006, build only `make ../../../../build/packed-rdtsc/avx2`, then run `PACK_PITCH=26 TEST_CO=16 taskset -c 2 ../../../../build/packed-rdtsc/avx2 0` for correctness. The combined test/benchmark targets execute AVX-512 variants and are historical; the fixed 3.2/2.1 timing assumptions below do not apply to ECE006.

Isolated benchmarks; production conv.c unchanged. AVX512 source is the
commented 48-position x 8-channel microkernel extracted from the user's
conv.c snapshot. avx512 preserves its runtime filter loops; avx512_k3 is
an additional variant with compile-time k=3 and GCC unroll 3 on both filter
loops. AVX2 is the existing compile-time-k specialized 24x4 microkernel.

Input packing is [batch][ci][3][pitch], page aligned. Copy only the selected
batch and 24+2 (AVX2) or 48+2 (AVX512) columns from each needed input row.
No window duplication. Remaining columns are zero padding. Layout pitches
are 26/32 for AVX2 and 50/64 for AVX512. Packing is outside timing, and all
variants perform the full input-channel reduction without channel blocking.
Only the first spatial output row's tile is computed, not an entire layer.

Timing: LFENCE/RDTSC/LFENCE at endpoints, estimated_cycles=ticks*3.2/2.1,
matching the legacy MAX_FREQ=3.2 and BASE_FREQ=2.1 assumptions. Reported
FLOPs/cycle is FLOPs per scaled estimate, not measured hardware core cycles.
GFLOP/s independently uses monotonic wall time. Ops=2*tile_width*co*ci*9.
AVX512 computes twice the spatial outputs per invocation, so raw per-call
latencies should not be compared directly to AVX2.

ECE018 CPU 2, GCC -O3 -std=c11 -mfma -mtune=skylake with -mavx2 or
-mavx512f. ci=512,k=3,stride=1, original output dimensions 3x53. Weights
OIHW, output NCHW. Output channels are multiples of 4 or 8 respectively.
Three shuffled repetitions; warmup N then seven N-call trials per case,
N=max(1000,16000/co). Report median of the three run medians. CPU frequency
and system activity affect this scaled-RDTSC metric.

Reference validation: 54 cases across variants/pitches, ci=3/33/512,
co=4/16/64 (AVX2) or 8/16/64 (AVX512), rotating batch 0/1/2.
Double-precision reference and two initial-output sentinels check output
values, overwrite semantics, untouched output regions and allocation guards.

```sh
make test
make bench
# Single cases:
PACK_PITCH=26 TEST_CO=16 taskset -c 2 ../../../../build/packed-rdtsc/avx2 2000
PACK_PITCH=50 TEST_CO=16 taskset -c 2 ../../../../build/packed-rdtsc/avx512 2000
PACK_PITCH=64 TEST_CO=16 taskset -c 2 ../../../../build/packed-rdtsc/avx512_k3 2000
```
