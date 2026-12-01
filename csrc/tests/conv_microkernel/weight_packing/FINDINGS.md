# Findings

Compact weight panels substantially repair the large-weight slowdown. On ece018/GCC, ci=512/co=64 improves from 9.44 to 23.08 at stride 1 and 9.19 to 22.36 at stride 2 (about 2.44x). The same effect appears on ece023 and with Clang. No input packing is used.

Holding H=3,W=49,ci=512 fixed on ece018/GCC, ordinary HWIO falls from about 24 FLOPs/scaled cycle at co=16/32 to about 9-10 at co=64/128. Compact panels stay around 22-25. This removes the differing-input-shape confound from the earlier comparison and supports a weight-access/cache explanation. Total weight storage and useful weights read per tile do not shrink; only their physical arrangement changes. Exact cache level/miss mechanism is not established by these timing experiments.

Small shapes are mixed: no layout change exists for co=16; co=64/ci=32 improves modestly; co=64/ci=64 is roughly unchanged; co=128/ci=128 improves. Block128 sometimes adds a gain (128/128 reaches 26.02 / 25.70 on ece018/GCC), whereas block32 generally costs too much output reload/store overhead. Compact-only is a useful starting implementation, not a universal optimal policy.

## Packing cost on ece018/GCC

Measured HWIO-to-panel copy, warmed reusable buffers, no allocation. For co=16, omit packing entirely because the layouts match. Values below are full weight-tensor preparation, not per microtile.

| ci/co | packing microseconds |
|---|---:|
| 32/64 | 1.93 |
| 64/64 | 3.74 |
| 128/128 | 30.04 |
| 512/64 | 109.40 |
| 512/128 | 219.53 |

For 512/64 the ~109 us preparation cost is less than the ~278 us (s1) / ~284 us (s2) saved per 24-position panel in this experiment. It therefore amortizes within one measured panel; fixed inference weights can be reused across all panels and images. This is an estimate from separate warmed measurements, not a measured pack-plus-convolution sequence. OIHW-source preparation cost is not measured.

All 140 correctness cases passed under GCC, Clang, and Clang ASan/UBSan. Full tables, raw samples and reproducible sources are alongside this file. No production kernel changes.
