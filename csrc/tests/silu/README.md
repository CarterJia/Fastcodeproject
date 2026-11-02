# SiLU: degree-five exponential approximation + vector division

The implementation is in `../../kernels/silu.c`, using the existing
`silu_f32(input, output, count)` interface. Buffers are contiguous FP32,
nonoverlapping, may be unaligned, and need no padding. No allocation occurs
inside the kernel. `count == 0` allows null pointers.

- `silu_f32_scalar`: stable scalar baseline using `expf` and division.
- `silu_f32`: AVX2/FMA when compiled with both enabled, scalar otherwise.
  Eight elements per vector, scalar tail. No reciprocal approximation.

For finite values with `|x| <= 80`, set `z=-x`, compute
`n=round(z*log2(e))`, and use two explicit FMAs with split ln(2) to obtain
`r=z-n*ln(2)`. Approximate `exp(r)` with the degree-five Taylor polynomial
(coefficients `1/k!`, rounded to FP32), evaluated with five Horner FMAs.
Construct the normal FP32 value `2^n` with integer exponent bits, calculate
`d=FMA(2^n,P5(r),1)`, and finish with `_mm256_div_ps(x,d)`.
The real-arithmetic reduced interval is approximately `[-ln(2)/2,ln(2)/2]`.

A vector containing NaN, infinity, or any `|x| > 80` takes the stable scalar
path before exponent-bit construction. This avoids overflow or invalid
integer conversions. The negative-infinity limit is signed negative zero;
positive infinity and NaN are preserved. This is a numerical approximation,
not a bitwise replacement for the baseline. Default round-to-nearest with
gradual underflow is assumed; floating-point exception flags are not an API
contract. Do not compile with `-ffast-math`.

## Validation

On the Broadwell target:

```sh
make -C csrc/tests/silu check
make -C csrc/tests/silu sanitize CC=clang
make -C csrc/tests/silu asm
```

On an ARM development host:

```sh
make -C csrc/tests/silu scalar-check CC=clang
make -C csrc/tests/silu portable-check CC=clang
```

The portable target runs the actual vector algorithm with a test-only scalar
intrinsic shim and ASan/UBSan. It checks algorithm and indexing, **not x86
hardware behavior or performance**. Tests compare against an independent
stable double-precision reference using `atol=2e-6`, `rtol=5e-6`, with a
dense sweep over `[-80,80]`, random FP32 bit patterns, exceptional values,
signed zeros, unaligned buffers, and lengths covering all vector remainders.
These tolerances are provisional kernel criteria, not measured whole-model
accuracy guarantees. Real AVX2 validation and target benchmarking are still
required; this directory currently reports no performance measurements.

Inspect generated assembly when documenting the instruction table. The
compiler may absorb negation into constants/FMA forms and reorder the integer
shift/add sequence. `VDIVPS` must remain present and `VRCPPS` absent.
