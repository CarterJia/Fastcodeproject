# Run the proposed SiLU raw-RCP kernel on ECE006

The implementation is in `rcp.c`; it does not replace the original DIV kernels
or production `silu_f32`. u5 computes 5 independent vectors / 40 FP32 outputs.
u1 and u4 are controls. All use split-ln2 reduction, five Horner FMAs,
`d=fma(scale,p,1)`, raw `_mm256_rcp_ps(d)`, then `x*q`. No Newton refinement.

## Run from the repository root on Linux ECE006

Use the `dev-from-main` branch containing `rcp.c` and the runner's `rcp` mode.

```bash
# Fast first run: correctness + three sizes, three trials; require real core cycles.
QUICK=1 REQUIRE_CYCLES=1 bash csrc/tests/exp_silu_avx2/run.sh rcp

# Full run: seven trials and sizes 240/256/1024/4000/16384/262144/4194304.
REQUIRE_CYCLES=1 bash csrc/tests/exp_silu_avx2/run.sh rcp

# Native sanitizer checks (original and raw-RCP paths).
bash csrc/tests/exp_silu_avx2/run.sh sanitize
```

The runner chooses the first permitted CPU. Override with `CPU=<allowed-id>`;
avoid competing work on its SMT sibling. It records CPU/compiler/flags/MXCSR,
correctness, assembly, raw samples, and summary CSVs in the printed directory:
`build/exp_silu_avx2/results/<timestamp>-<pid>/`.

`REQUIRE_CYCLES=1` intentionally fails if perf is denied/unavailable. Without that
setting, wall-time measurements are permitted, but cycle rates and `% of 19`
remain blank. Never convert ns or TSC using assumed 2.4 GHz to fill those fields.

## Read the results

Open `rcp-performance.csv` in the result directory:

| Column | Interpretation |
|---|---|
| variant | rcp_u1/u4/u5 = guarded array entry; rcp_fast_u1/u4/u5 = unchecked array entry |
| ns_per_element | median wall time per output |
| cycles_per_element | median measured user core cycles per output |
| outputs_per_cycle | 1 / cycles_per_element |
| flops_per_core_cycle | 19 * outputs_per_cycle |
| percent_of_19 | 100 * flops_per_core_cycle / 19 |

For example, a hypothetical 0.5 outputs/cycle means 9.5 FLOPs/core-cycle and
50% of the declared 19-FLOP arithmetic ceiling. This is an example, not a result.
The convention counts FMA=2, MUL=1 and RCP=1 per FP32 lane: 8*2+2+1=19.

The `rcp_fast_u5` row is closest to the slide's fast-path design, but still
includes the array loop, noinline 40-element tile calls, constant loads/copies,
input reload, stores and any tails. It is NOT arithmetic-only timing. Guarded
entries additionally measure range checks and dispatch. n=240/4000 have no u5
tail; other sizes can include u1 or scalar cleanup. All timed inputs are fixed-seed
values in [-8,8]; buffers are warmed/reused, no repeated activation feedback.
Variant order is fixed; repeat runs to assess drift. No packing or Conv fusion
is included. Arrays at 4,194,304 elements total 32 MiB, above the 25 MiB socket LLC.

The 19-FLOP ceiling is the optimistic arithmetic port bound for the discussed
algorithm, not an achieved hardware rate or a guarantee about compiler output.
Compare GCC's `silu_rcp_tile_u5` in `rcp.s` / `rcp.disassembly.txt` with the model;
compiler changes, copies, constants, spills and non-core costs can change results.

## Accuracy is a separate result

The raw-RCP experiment explicitly uses the gate
`abs(error) <= 1e-5 + 5e-4*abs(reference)`. This looser tolerance does NOT change
the original DIV paths' `1e-5 + 1e-5*abs(reference)` contract. It is motivated by
the instruction's approximate-reciprocal bound, not a model-level accuracy promise.

`rcp-checks.txt` reports max absolute/relative error, max normalized experimental
error and `original_strict_failures`. Benchmark validation also logs strict
failure counts in `bench.stderr.txt`, so speed cannot hide the precision tradeoff.
Dense [-80,80], zero and sign, specials, mixed vectors, boundaries, misalignment,
short/vector/tile boundary lengths, repeated calls, guards and immutable inputs
are checked. Fast-only entries are tested only on their finite [-80,80] domain.
Guarded entries use scalar stable fallback for exceptional vectors and tails.

No original strict-tolerance or whole-model quality claim is made for raw RCP.
Accuracy requires round-to-nearest, FTZ/DAZ off. Drivers report/refuse other modes.

## Implementation and current evidence

The u5 source exposes r/scale/p per vector and one shared coefficient. nf occupies
the future p slot while preserving z. After forming the denominator, a compiler-only
signal fence discourages keeping original inputs live; it emits no CPU fence.
Reloaded x may be folded into the final multiply's memory operand.

Local AppleClang Broadwell cross-assembly: 5 VRCPPS, 0 VDIVPS in the u5 fast tile;
all 16 YMM names, no vector stack accesses observed. This does not establish
GCC 8.5's allocation, Linux native execution or ECE006 speed. No native raw-RCP
result has been obtained in this task.

Local verification commands:

```bash
python3 -m unittest discover -s csrc/tests/exp_silu_avx2 -p 'test_*.py'
make -C csrc/tests/exp_silu_avx2 model-check model-sanitize cross-assembly
bash -n csrc/tests/exp_silu_avx2/run.sh
```

12 Python tests passed; original scalar-model 8,146,416 checks and model
ASan/UBSan passed. These scalar-model aliases do not validate native RCP. The
new native harness was mutation-checked locally against an intentionally wrong
zero-output implementation, which failed as expected; this only validates the
harness can detect wrong outputs. Independent review found no blocking issues.
Root `make test` cannot compile existing x86-only `csrc/kernels/conv.c` on this
ARM Mac; its architecture error is unrelated to this standalone experiment.

To assess the target result, retain `rcp-performance.csv`, `rcp-checks.txt`,
`bench.stderr.txt`, `environment.txt`, and `rcp.s` from the same run.
