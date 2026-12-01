# 5x16 / 6x16 tuning and cycle diagnostics

No production code changes. Both tile sizes compute the same 30 spatial positions by co output channels: six 5x16 tiles versus five 6x16 tiles. All kernels use NHWC activations/output, compact `[co/16][ky][kx][ci][16]` weights, AVX2/FMA only, and no input packing. Packing is outside timing. There are no spatial/channel tails, boundary padding, bias, or activation in these interior-panel tests.

`generate.py` emits 64 variants: 2 tile sizes, 2 strides, k=1/3, and eight methods. Methods `u1/u2/u4/u8` request input-channel unrolling by GCC pragmas. `ordered2/ordered4` use inline register-only FMA assembly to constrain scheduling. `taploop1/taploop4` retain rolled ky/kx loops while requesting ci unroll 1/4. Compiler output, not the pragma name, determines actual instruction layout. Both tile sizes keep explicit accumulators and broadcast one input scalar for two weight-vector FMAs.

`initial_sweep/` preserves the original 48-variant sweep and its source/assembly/medians. That sweep tested ten timed shapes, both compilers and both hosts, five rounds of >=4ms adaptive batches. Final top-level CSVs are longer seven-round >=20ms checks of selected methods and shapes 2/4/6/8, with actual hardware counters in addition to scaled RDTSC. Results have rotating variant order and 100 warmups per batch. Raw GCC diagnostic `counters_gcc.csv` used the initial 48-variant numbering; use names, not IDs, when joining the two generations.

Shapes `(ci,co,H,W,k)`:

```
0  (3,16,3,61,3)
1  (8,16,3,61,3)
2  (16,16,3,61,3)
3  (32,64,160,160,3)
4  (64,64,80,80,3)
5  (128,128,40,80,3)
6  (512,64,3,61,3)
7  (64,16,1,59,1)
8  (128,16,1,59,1)
9  (256,16,1,59,1)
10 (17,32,3,61,3) correctness only
11 (17,32,1,59,1) correctness only
```

Shape 2 has about 20.4 KiB input plus weights in total, plus 1.9 KiB output, fitting in 32 KiB L1 by capacity. For shape 8, actively accessed input plus weights plus output is about 24.9 KiB; stride 2 leaves gaps in the allocated input but does not read the skipped pixels. Capacity fit alone does not guarantee zero conflict misses. Shape 8 uses longer ci loops without the nine filter taps, isolating steady-state reduction throughput.

Reported primary metric: FLOPs / (serialized RDTSC ticks * 3.2/2.1). This is not actual core cycles. `COUNTERS=1` additionally uses Linux perf_event_open user-space cycles, reference cycles and instructions around each timed batch. Counts are scaled by enabled/running time if multiplexed. Secondary fields: actual_fpc, approximate core_GHz=2.1*cycles/ref_cycles, and instructions_per_output. Counter enable/disable surrounds wall/TSC timing with tiny boundary overhead; counters measure user execution and exclude kernel time. Fixed scaling still includes scheduling/wall-time effects, so differences are not solely frequency under interference.

LLVM-MCA `.s.mca` files model extracted inner reduction loops with ideal cache behavior. They are analytical predictions, not measurements, and do not model outer-loop/setup/cache effects. `.s` inputs were extracted from the initial GCC assembly; selected u4 excerpts may be scalar cleanup loops, not complete unrolled paths.

Build: `make check`. Run: `COUNTERS=1 SHAPES=2,4,6,8 ROUNDS=7 TARGET_SEC=.02 taskset -c 2 ./bench > results.csv`. `VARIANTS` accepts comma-separated numeric IDs from the current generated table. `run.py` stages binaries and gathers GCC/Clang data from ece018/ece023. Input/output are deliberately offset one float from alignment. All 384 final variant/shape combinations pass scalar-double checks and output sentinels; Clang ASan/UBSan validation is retained in validation_final.log. Production conv.c and earlier benchmark directories are unchanged.
