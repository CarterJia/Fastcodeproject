# No-packing blocking survey, 2026-10-26

All eight Xeon Silver 4208 hosts ece017--ece024 were tested. The other hosts in ece015--031 were probed and excluded based on model. Single thread on CPU 2, scaled RDTSC cycles = ticks * 3.2/2.1. No packing or input transformation in any timed path. See README.md for geometries, loop orders and validation.

Best final recheck: ece023, shape 1 (ci=co=64, input 80x80, 72 output positions), TCO ordering, ci block 16, co block 64, spatial block up to 4 microtiles (all 3 actual microtiles). 26.98227 FLOPs/scaled cycle, 86.13296 GFLOP/s, 61.630481 us per panel. Same-host baseline: 23.09675 FLOPs/scaled cycle, 71.998487 us; 16.8% throughput improvement. ece018 nearly ties at 26.95143, so this is not evidence of a meaningful hardware difference.

The earlier confirmation reached 27.63723 on ece023 shape 0, but this did not persist in the final recheck (20.28845). Host load/frequency conditions varied; no causal performance-counter diagnosis was collected. Do not present the transient high result as a stable guarantee.

## Initial per-host confirmation medians

| Host | Shape 0 | Shape 1 | Shape 2 | Shape 3 |
|---|---:|---:|---:|---:|
| ece017 | 19.639 | 20.430 | 17.622 | 21.770 |
| ece018 | 26.174 | 27.001 | 23.105 | 26.578 |
| ece019 | 22.727 | 23.266 | 19.881 | 22.425 |
| ece020 | 22.204 | 23.256 | 20.035 | 22.479 |
| ece021 | 25.986 | 26.740 | 23.326 | 25.724 |
| ece022 | 22.173 | 22.355 | 15.666 | 20.786 |
| ece023 | 27.637 | 25.278 | 22.815 | 26.955 |
| ece024 | 21.273 | 22.027 | 15.670 | 17.793 |

## Final identical-configuration recheck

11 rounds, >=50ms timing batches, baseline interleaved with blocked configuration. Configurations: shape 0 TCO/ci32/co64/spatial4; shapes 1 and 2 TCO/ci16/co64/spatial4; shape 3 OCT/ci16/co64/spatial4. Shape 2 uses a genuine split of ci=32 in this recheck; its initial best was generally a full-reduction configuration, indicating no useful reduction-blocking gain.

| Host | Shape | Baseline FPC | Blocked FPC | Blocked GFLOP/s | Throughput change |
|---|---:|---:|---:|---:|---:|
| ece018 | 0 | 21.951 | 25.931 | 82.779 | +18.1% |
| ece018 | 1 | 23.139 | 26.951 | 86.035 | +16.5% |
| ece018 | 2 | 23.248 | 22.425 | 71.584 | -3.5% |
| ece018 | 3 | 22.128 | 26.622 | 84.983 | +20.3% |
| ece021 | 0 | 19.060 | 19.170 | 61.194 | +0.6% |
| ece021 | 1 | 22.865 | 25.637 | 81.839 | +12.1% |
| ece021 | 2 | 23.300 | 22.468 | 71.724 | -3.6% |
| ece021 | 3 | 22.055 | 26.467 | 84.487 | +20.0% |
| ece023 | 0 | 19.388 | 20.288 | 64.765 | +4.6% |
| ece023 | 1 | 23.097 | 26.982 | 86.133 | +16.8% |
| ece023 | 2 | 23.326 | 22.259 | 71.056 | -4.6% |
| ece023 | 3 | 21.847 | 26.513 | 84.634 | +21.4% |

405 scalar-reference configurations passed ASan/UBSan; each host also checked all configurations during benchmark runs. Saved raw results include all sweep samples, per-host confirmations, final rechecks, CPU metadata, and logs. Tests cover full interior horizontal panels, not full convolution layers, borders or stride 2. No packing-inclusive comparison is made here.
