# Longer ece023 confirmation

GCC; CPU 2; 11 rounds with >=50ms adaptive batches; 100 warmups per sample. Primary scaled cycle metric = RDTSC ticks * 3.2/2.1. Actual cycles and frequency are supplemental perf counters. Same NHWC/compact-weight inputs and 30-position panel as the main experiment. Packing is excluded. Baselines and candidates rotate order within each round.

| convolution | stride | baseline scaled | candidate scaled | candidate actual | candidate GHz | scaled speedup |
|---|---:|---:|---:|---:|---:|---:|
| 3x3 ci16/co16 | 1 | 24.92 | 24.92 | 28.70 | 2.805 | 0.0% |
| 3x3 ci16/co16 | 2 | 25.02 | 25.02 | 28.50 | 2.829 | 0.0% |
| 3x3 ci64/co64 | 1 | 22.69 | 25.90 | 29.18 | 2.858 | 14.2% |
| 3x3 ci64/co64 | 2 | 23.24 | 25.80 | 29.00 | 2.869 | 11.0% |
| 3x3 ci512/co64 | 1 | 22.56 | 24.80 | 28.25 | 2.827 | 9.9% |
| 3x3 ci512/co64 | 2 | 22.02 | 24.22 | 27.24 | 2.863 | 10.0% |
| 1x1 ci128/co16 | 1 | 26.39 | 26.53 | 30.64 | 2.786 | 0.5% |
| 1x1 ci128/co16 | 2 | 25.92 | 26.83 | 30.34 | 2.848 | 3.5% |

Small ci16 uses the original u1 kernel as the selected approach; rolled taps were also measured and their raw samples are retained. No source changes were made for this confirmation. Every measured variant/shape was scalar-reference checked before timing. These are microkernel/panel results, not full-layer latency.
