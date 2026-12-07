# SiLU: default five-vector AVX2/FMA kernel

The optimized implementation is `silu_f32` in `../../kernels/silu.c`.
It uses the selected A design: five independent AVX2 vectors (40 FP32
outputs), the original interleaved Horner schedule, and one sign-mask load
per microkernel block. Previous experimental implementations and public
entry points have been removed.

The scalar `silu_f32_scalar` remains as a reference and benchmark baseline.
A private `silu_tail` helper handles eight-output chunks, scalar remainders
and exceptional blocks. It is not a separately selectable implementation.
The default falls back to scalar arithmetic when compiled without AVX2/FMA.

## Algorithm and contract

For finite inputs with `|x| <= 80`, range reduction computes
`n=round(-x*log2(e))` and `r=-x-n*ln(2)` using two FMAs with split ln(2).
Five Horner FMAs evaluate the degree-five Taylor polynomial for `exp(r)`.
Integer operations construct normal FP32 `2^n`; an FMA forms
`d=1+2^n*P5(r)`, and VDIVPS computes `x/d`. No approximate reciprocal is used.

The five-stream schedule is fully expanded in `SILU40_SCHEDULE` in `silu.c`.
For stream j, ymm[j] holds input/remainder/reloaded input, ymm[5+j] holds
exponent/scale, and ymm[10+j] holds polynomial/denominator/output. ymm15
holds the sign mask, loaded once before the first PREPARE. Coefficients use
replicated memory operands. Native extended assembly fixes the instruction
order and registers; the CPU can still execute independent instructions
out of order. The portable semantic backend uses the same schedule.

Buffers are contiguous FP32 and may be unaligned. Exact in-place execution
is supported, and otherwise the buffers must be disjoint. No padding is required. `count == 0` permits null pointers. No allocation occurs inside
the kernel. All five range checks precede output stores; blocks containing
NaN, infinity, or `|x| > 80` use the private helper, which applies the stable
scalar reference only to exceptional eight-element chunks. Signed zeros
and infinite limits are preserved. Default round-to-nearest with gradual
underflow is assumed; do not compile with `-ffast-math`.

## Correctness and assembly

On ece006, from the repository root:

```sh
make -C csrc/tests/silu check
make -C csrc/tests/silu sanitize CC=clang
make -C csrc/tests/silu asm
```

Both test and benchmark executables directly compile `../../kernels/silu.c`.
Changes to that C file rebuild both executables. Tests compare against an
independent stable double-precision reference with `atol=2e-6, rtol=5e-6`.
They cover a dense sweep over [-80,80], random FP32 bit patterns, NaN and
infinities, signed zeros, unaligned buffers, all tails, exceptional lanes,
and guard pages. Guard pages matter because ASan cannot instrument the
loads and stores inside inline assembly.

Inspect the actual target kernel:

```sh
sed -n '/^silu_block40:/,/^[[:space:]]*\.size[[:space:]]*silu_block40/p' build/silu/silu.s
```

Expected fast path: one sign-mask load, five VDIVPS instructions, ten
range-reduction FMAs, thirty polynomial/denominator FMAs, and no YMM spills.

On an ARM development host:

```sh
make -C csrc/tests/silu scalar-check CC=clang
make -C csrc/tests/silu portable-check CC=clang
python3 -m unittest discover -s csrc/tests/silu -p 'test_*.py'
```

The portable target uses a test-only intrinsic shim with ASan/UBSan. It
checks arithmetic, schedule semantics and buffer access, not real AVX2
execution or Broadwell performance.

## Performance measurement

```sh
make bench-silu SILU_CPU=2
```

The runner forces a rebuild, runs correctness checks, and measures two
modes: `scalar` and `vector40`. **vector40 now means the selected A kernel**,
not the older five-mask-load baseline. The metadata records the selected
kernel variant. The runner generates a timestamped directory containing
cases, machine/compiler metadata, build log, target assembly, raw CSV and
summary. The summarizer accepts the current two-mode format; historical
multi-variant results remain in previous artifacts and git revisions.

The workload contains 57 SiLU sites, 13 NCHW shapes and ten unique element
counts from YOLOv8n at 1x3x640x640 input. Measurements use shared deterministic
synthetic FP32 input in [-10,10], one pinned software thread, and seven
warmed batches by default. Repetition counts adapt to at least 30 ms per
batch. Allocation and validation are excluded. Linux perf counts actual
user-mode core cycles; TSC ticks and wall time are recorded separately.

Equivalent FLOPs/core-cycle use 18 FLOPs per element; each FMA counts as
two FLOPs. Rounding, integer operations and memory accesses are excluded
from the numerator but consume execution resources. The 14.4 comparison
is a division-throughput upper bound, not a measured machine ceiling.
The timed complete-array call includes block calls, checks, loads, stores
and tails. It is not a standalone fixed-block L1 throughput test.

Summary rows show median throughput with batch min/max ranges, wall time,
and speedup over scalar. Weighted sums estimate isolated calls over the
57 sites, not full-network inference. For generic boundary-size cases:

```sh
make -C csrc/tests/silu all
./build/silu/bench 2 7 30
```
