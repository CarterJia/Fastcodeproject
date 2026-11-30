# exp first, SiLU second: dependency and resource model

Target/reference parameters come from `artifacts/machine.md` in the local project
checkout. That ignored file may be absent on ECE006; primary source links below
make this experiment self-contained. Numbers are architectural reference data,
not instruction microbenchmarks conducted on ECE006.

## Shared exponential DAG

For z in [-80,80], nf is a floating-point integer, ni is int32, and s is a float
constructed by interpreting exponent bits. No numerical int-to-float conversion
occurs when casting the exponent bits.

```mermaid
flowchart TD
    Z[Load z; for SiLU z = -x] --> M[t = z * log2e]
    M --> N[nf = round nearest even t]
    Z --> R1[r0 = z - nf * ln2_hi]
    N --> R1
    R1 --> R[r = r0 - nf * ln2_lo]
    N --> R
    N --> I[ni = truncate nf]
    I --> S[s bits = ni + 127 shifted left 23]
    R --> P[Five dependent Horner FMAs]
    P --> E[exp result = s * p]
    S --> E
    P --> D[SiLU denominator = fma s,p,1]
    S --> D
    X[Reload original x] --> Y[SiLU = x / denominator]
    D --> Y
```

The last MUL for standalone exp becomes a denominator FMA in SiLU. The functions
are instantiated separately: SiLU never calls an array exp kernel or writes an
intermediate exponential array. Sigmoid/Softmax are future consumers, not current
deliverables.

## Intrinsics and selected Broadwell parameters

RT is reciprocal throughput, cycles/instruction. p01 means **one** selected port
of p0 or p1. An instruction with multiple micro-ops has multiple resource demands.

| Operation | Intrinsic | Reference machine operation | Latency | RT | Resources |
|---|---|---|---:|---:|---|
| SiLU negate | `_mm256_xor_ps` | VXORPS | 1 | 1 | p5 |
| Multiply | `_mm256_mul_ps` | VMULPS | 3 | 0.5 | p01 |
| Round | `_mm256_round_ps` | VROUNDPS | 6 | 2 | 2*p1 |
| Reduction | `_mm256_fnmadd_ps` | VFNMADD | 5 | 0.5 | p01 |
| Conversion | `_mm256_cvttps_epi32` | VCVTTPS2DQ | 3 | 1 | p1 |
| Exponent bias | `_mm256_add_epi32` | VPADDD | 1 | 0.5 | p15 |
| Shift immediate | `_mm256_slli_epi32` | VPSLLD | 1 | 1 | p0 |
| Polynomial / denominator | `_mm256_fmadd_ps` | VFMADD | 5 | 0.5 | p01 |
| Divide | `_mm256_div_ps` | VDIVPS YMM | <=17 | ~10 measured | 2*p0+1*p015, plus divider |
| Unaligned load | `_mm256_loadu_ps` | VMOVUPS YMM,M256 | memory->result <=6 | 0.5 | p23 |
| Unaligned store | `_mm256_storeu_ps` | VMOVUPS M256,YMM | no single result-register latency | 1 | p4+p237 |

Range checks also use `_mm256_cmp_ps`, `_mm256_and_ps`, `_mm256_movemask_ps`,
integer tests and branches. Constants use `_mm256_set1_ps/epi32` (compiler-selected
broadcast/load forms). `_mm256_cast*` is a bit interpretation, not a conversion
instruction. Compiler-generated moves, VZEROUPPER and loop/call instructions also
belong in the final assembly count. A negative reduction constant may cause the
compiler to select FMA instead of FNMADD; exponent construction may be reordered.

## Stage live values and u5

| Stage | Main per-group state | Shared/temporary state |
|---|---|---|
| Load and reduction | z/r and nf | current constant |
| Exponent construction | r and nf transitioning to s | bias/temporary integer operations |
| Horner | r, s, p | current coefficient |
| Denominator | p transitioning to d; release r/s when unused | constant 1 |
| Final SiLU | d and reloaded x; output may overwrite either dead operand | output store |

Horner peak budget is `3U+1`; u5 fits 16 architectural YMMs. Initialize all p from
c5, then reuse the shared coefficient register for c4, c3, c2 and 1. Since c1=c0=1,
one constant may serve the final two Horner levels and SiLU denominator.
Actual compiler allocation can differ; u5 is a candidate rather than a proof of
optimality or spill freedom. noinline fast-only tile functions make inspection
simple; function-call overhead is included in measured public wrappers.

The signal fence is a **compiler-only** memory barrier before the original-x
reload. It generates no CPU fence and is not a cross-iteration execution barrier.
It discourages preserving all original inputs across the register-heavy Horner
stage. Inspect GCC output to see whether the intended tradeoff was obtained.

## Port-only lower bound: arithmetic core, per eight outputs

For standalone exp the core has 13 instructions and 14 executed micro-ops:
two MUL, ROUND, two reduction FMA, CVTT, integer ADD, shift, five Horner FMA.
For SiLU it has 15 instructions and 18 executed micro-ops: negate, one MUL,
ROUND, two reduction FMA, CVTT, integer ADD, shift, five Horner FMA, denominator
FMA and DIV. The following is an ideal long-run allocation, not CPU routing commands.

| Resource | exp-only work | SiLU work |
|---|---:|---:|
| p0 | 6.5 | 7.5 |
| p1 | 6.5 | 7.5 |
| p5 | 1 | 3 |
| Divider | none | 10 cycles/vector reference constraint |

For SiLU p0/p1 each take 4 FMA and half a MUL; p0 also takes shift+2 DIV micro-ops,
p1 takes 2 ROUND micro-ops+CVTT. p5 takes XOR+ADD+the flexible DIV micro-op.
Fractional counts are averages over many vectors. This bound omits guards,
constants, copies, loads/stores, branches, frontend details and dependencies.
Thus exp core port bound is 6.5 cycles/vector; SiLU has divider bound ~10
cycles/vector, giving `<=0.8 outputs/core-cycle`. Do not label that number as
exp's peak. Broadwell's 32-FLOPs/core-cycle FMA peak is not this kernel's ceiling.

## Latency hiding illustration, not a measured execution trace

Given ready r and coefficients, one chain issues Horner FMA at cycles
0,5,10,15,20 and its result is ready at 25 in the five-cycle FMA model.
With five independent groups, the model can issue:

```text
cycle:   0  1  2  3  4 | 5  6  7  8  9 |10 11 12 13 14
FMA:    A1 B1 C1 D1 E1 |A2 B2 C2 D2 E2 |A3 B3 C3 D3 E3

cycle:  15 16 17 18 19 |20 21 22 23 24
FMA:    A4 B4 C4 D4 E4 |A5 B5 C5 D5 E5
ready:  A=25, B=26, C=27, D=28, E=29
```

Each group's latency remains 25 cycles; work from other groups fills the waits.
This example feeds one FMA/cycle, not the two-FMA/cycle machine maximum. Constant
availability, actual compiler reordering and the rest of the kernel are excluded.

Input/constants-ready core critical-path examples: exp-only about
`3+6+10+25+3=47` cycles; SiLU about `1+3+6+10+25+5+17=67` cycles.
The exponent-integer branch is shorter in this simple model. These are not end-to-end
measured latencies and omit possible domain bypass penalties and load dependencies.
`ceil(67/10)=7` is a rough in-flight-work heuristic, not a requirement to use u7.

Importantly, 16 architectural names do not mean 16 physical vector registers.
After renaming, older stores retain their old operand versions while newer
iterations may write the same architectural name. Therefore a hand drawing that
waits for every old DIV/store to complete before assigning the next tile's YMMs
does not prove an actual inter-tile bubble. Conversely, ROB/scheduler/physical
register capacities are finite; unlimited overlap cannot be assumed either.
Measure the loop; optionally use llvm-mca on a carefully delimited assembly region.

## Evidence and target-side unknowns

Local scalar-model tests and Apple Clang cross-assembly are described in README.
No ECE006 native instruction execution, GCC spill analysis or speed result has
been obtained yet. First collect runtime/compiler/affinity/perf information with
`run.sh env`; then correctness, sanitizer and benchmark commands. The C drivers
report MXCSR so FTZ/DAZ need not be guessed from shell tools.

If deeper analysis is needed later, obtain Broadwell-specific CMP/AND/MOVMSK and
actual broadcast/memory instruction data after inspecting GCC's selected forms;
do not infer the full loop's port pressure from the arithmetic-only table. Cache
miss costs, sustained AVX frequency and system contention require measurements.

Sources:
- [uops.info instruction table](https://uops.info/table.html), select Broadwell.
- [Broadwell YMM FMA](https://uops.info/html-instr/VFMADD213PS_YMM_YMM_YMM.html#BDW).
- [Broadwell YMM divide](https://uops.info/html-instr/VDIVPS_YMM_YMM_YMM.html#BDW).
- [Broadwell YMM load](https://uops.info/html-instr/VMOVUPS_YMM_M256.html#BDW).
- [LLVM Broadwell model](https://raw.githubusercontent.com/llvm/llvm-project/main/llvm/lib/Target/X86/X86SchedBroadwell.td).
