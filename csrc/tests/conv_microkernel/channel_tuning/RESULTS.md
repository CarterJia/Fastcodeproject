# 5x16 / 6x16 results and remaining gap

Primary metric is FLOPs/scaled cycle = FLOPs / (RDTSC ticks * 3.2/2.1). Actual-cycle figures are supplemental Linux perf_event_open measurements around the same timed batch. Final confirmation medians: 7 rounds, >=20 ms, CPU 2. Both compilers and both hosts were tested. See README for contracts, shape definitions, and the initial 48-variant sweep.

## Findings

- 5x16 does not provide a general throughput improvement over 6x16. It frees two accumulator registers, but needs six tiles rather than five for the same 30-position output panel. Both already have sufficient independent FMA chains. With the selected tuning, 6x16 generally wins in actual-cycle efficiency.
- Much of the apparent gap to 32 is frequency normalization: the original fixed scaling assumes 3.2 GHz; observed frequencies varied roughly 2.1-3.0 GHz during the final shared-host runs. The initial supplementary ece018 control measured 28.49 scaled versus 30.76 actual FLOPs/cycle at about 2.97 GHz. Do not interpret all scaled-cycle variation as a kernel change.
- For larger 3x3 cases, rolled filter-tap loops plus ci unroll4 (taploop4) help GCC. At ci64/co64 on ece018, baseline 24.23 scaled / 26.55 actual becomes 26.31 scaled / 29.22 actual (s1); s2 24.14 / 26.30 becomes 25.92 / 29.10. Executed instructions/output fall from 147.52 to 134.10 (~9%).
- For ci512/co64 on ece018, s1 improves from 22.50 scaled / 25.52 actual to 25.05 / 28.38; s2 improves from 22.17 / 24.79 to 24.32 / 27.24. Instructions/output fall from 1160.19 to 1037.10 (~11%).
- Rolled taps are not universally better: small ci16 3x3 favors the original fully unrolled filter taps. Clang also differs; the GCC taploop4 improvement does not transfer universally. Explicit FMA ordering is useful for the 1x1 control but is not a universal win for 3x3.
- Neither GCC baseline nor taploop4 has vector stack spills. The 6x16 s1 function shrinks from 918 to 391 disassembly lines. Lower instruction overhead and more compact loop structure are supported improvements; a front-end-only bottleneck is not established.
- LLVM-MCA predicts ideal inner-loop throughput of 6 cycles per 12 FMAs for 6x16 and 5 cycles per 10 FMAs for 5x16 (32 FLOPs/cycle). This excludes outer-loop setup, output initialization/stores, cache effects and frequency.
- Cache diagnostics: shape4 has roughly 25k-41k L2 misses across multi-second external perf runs, versus ~140 million for shape6. Shape6 retains substantial cache costs even after compact weights. L1 replacements are also substantial. These are whole-process diagnostics including calibration/reference, not exact timed-region miss counts; raw files are retained. Front-end uops-not-delivered counts are not evidence for a dominant pure front-end stall here.
- The best controlled 1x1 6x16 result is about 30.7 actual FLOPs/cycle (~96% of 32). A real remaining gap exists for 3x3: about 29.2 actual for ci64 and 27-28.5 for ci512. We have not eliminated all of it.

## Selected same-method comparison (ece018/GCC)

3x3 rows use taploop4 for both sizes; 1x1 uses ordered2. All numbers are medians from the same confirmation run.

| k | ci/co | stride | 5x16 scaled | 6x16 scaled | 5x16 actual | 6x16 actual |
|---:|---|---:|---:|---:|---:|---:|
| 3 | 64/64 | 1 | 25.50 | 26.31 | 28.71 | 29.22 |
| 3 | 64/64 | 2 | 25.39 | 25.92 | 28.47 | 29.10 |
| 3 | 512/64 | 1 | 24.81 | 25.05 | 27.37 | 28.38 |
| 3 | 512/64 | 2 | 22.56 | 24.32 | 26.56 | 27.24 |
| 1 | 128/16 | 1 | 27.40 | 28.38 | 30.52 | 30.74 |
| 1 | 128/16 | 2 | 27.44 | 27.54 | 30.17 | 30.36 |

## ece018 / bench

| shape | kernel | scaled F/cycle | actual F/cycle | GHz | instructions/output |
|---:|---|---:|---:|---:|---:|
| 2 | t5_k3_s1_ordered2 | 19.470 | 28.062 | 2.251 | 41.32 |
| 2 | t5_k3_s1_taploop1 | 22.548 | 26.466 | 2.744 | 42.56 |
| 2 | t5_k3_s1_taploop4 | 24.420 | 27.080 | 2.900 | 38.81 |
| 2 | t5_k3_s1_u1 | 25.469 | 28.190 | 2.916 | 41.19 |
| 2 | t5_k3_s2_ordered2 | 21.994 | 27.953 | 2.532 | 41.31 |
| 2 | t5_k3_s2_taploop1 | 18.116 | 26.210 | 2.239 | 42.49 |
| 2 | t5_k3_s2_taploop4 | 24.101 | 27.042 | 2.878 | 38.74 |
| 2 | t5_k3_s2_u1 | 21.227 | 27.149 | 2.524 | 41.29 |
| 2 | t6_k3_s1_ordered2 | 18.198 | 28.477 | 2.052 | 39.48 |
| 2 | t6_k3_s1_taploop1 | 17.719 | 26.966 | 2.119 | 40.69 |
| 2 | t6_k3_s1_taploop4 | 18.427 | 27.386 | 2.173 | 37.47 |
| 2 | t6_k3_s1_u1 | 19.465 | 28.664 | 2.192 | 39.37 |
| 2 | t6_k3_s2_ordered2 | 19.744 | 28.140 | 2.263 | 39.38 |
| 2 | t6_k3_s2_taploop1 | 22.122 | 26.687 | 2.688 | 40.60 |
| 2 | t6_k3_s2_taploop4 | 24.464 | 27.270 | 2.891 | 37.38 |
| 2 | t6_k3_s2_u1 | 19.456 | 28.485 | 2.222 | 39.35 |
| 4 | t5_k3_s1_ordered2 | 21.593 | 24.567 | 2.836 | 155.00 |
| 4 | t5_k3_s1_taploop1 | 21.759 | 23.930 | 2.904 | 155.85 |
| 4 | t5_k3_s1_taploop4 | 25.497 | 28.705 | 2.870 | 138.60 |
| 4 | t5_k3_s1_u1 | 23.189 | 25.487 | 2.926 | 154.87 |
| 4 | t5_k3_s2_ordered2 | 21.922 | 24.150 | 2.922 | 154.95 |
| 4 | t5_k3_s2_taploop1 | 22.186 | 24.415 | 2.919 | 155.77 |
| 4 | t5_k3_s2_taploop4 | 25.387 | 28.469 | 2.887 | 138.52 |
| 4 | t5_k3_s2_u1 | 21.398 | 24.961 | 2.764 | 154.92 |
| 4 | t6_k3_s1_ordered2 | 23.482 | 25.490 | 2.943 | 147.64 |
| 4 | t6_k3_s1_taploop1 | 23.556 | 25.694 | 2.943 | 148.57 |
| 4 | t6_k3_s1_taploop4 | 26.310 | 29.215 | 2.899 | 134.10 |
| 4 | t6_k3_s1_u1 | 24.234 | 26.552 | 2.935 | 147.52 |
| 4 | t6_k3_s2_ordered2 | 22.452 | 25.306 | 2.856 | 147.50 |
| 4 | t6_k3_s2_taploop1 | 23.236 | 25.573 | 2.908 | 148.49 |
| 4 | t6_k3_s2_taploop4 | 25.921 | 29.099 | 2.879 | 134.02 |
| 4 | t6_k3_s2_u1 | 24.137 | 26.303 | 2.949 | 147.47 |
| 6 | t5_k3_s1_ordered2 | 20.953 | 23.393 | 2.897 | 1219.00 |
| 6 | t5_k3_s1_taploop1 | 20.580 | 24.039 | 2.851 | 1214.25 |
| 6 | t5_k3_s1_taploop4 | 24.814 | 27.366 | 2.912 | 1071.00 |
| 6 | t5_k3_s1_u1 | 22.111 | 24.346 | 2.930 | 1218.87 |
| 6 | t5_k3_s2_ordered2 | 19.555 | 22.878 | 2.759 | 1218.95 |
| 6 | t5_k3_s2_taploop1 | 20.824 | 23.643 | 2.842 | 1214.17 |
| 6 | t5_k3_s2_taploop4 | 22.564 | 26.559 | 2.731 | 1070.92 |
| 6 | t5_k3_s2_u1 | 21.103 | 23.262 | 2.899 | 1218.92 |
| 6 | t6_k3_s1_ordered2 | 21.340 | 24.605 | 2.843 | 1160.30 |
| 6 | t6_k3_s1_taploop1 | 23.116 | 25.414 | 2.919 | 1156.57 |
| 6 | t6_k3_s1_taploop4 | 25.052 | 28.380 | 2.832 | 1037.10 |
| 6 | t6_k3_s1_u1 | 22.499 | 25.519 | 2.842 | 1160.19 |
| 6 | t6_k3_s2_ordered2 | 21.710 | 23.876 | 2.932 | 1160.17 |
| 6 | t6_k3_s2_taploop1 | 22.397 | 24.597 | 2.919 | 1156.49 |
| 6 | t6_k3_s2_taploop4 | 24.320 | 27.242 | 2.872 | 1037.02 |
| 6 | t6_k3_s2_u1 | 22.175 | 24.794 | 2.887 | 1160.14 |
| 8 | t5_k1_s1_ordered2 | 27.396 | 30.520 | 2.888 | 31.96 |
| 8 | t5_k1_s1_u1 | 26.646 | 29.708 | 2.891 | 34.30 |
| 8 | t5_k1_s2_ordered2 | 27.439 | 30.175 | 2.930 | 31.99 |
| 8 | t5_k1_s2_u1 | 26.399 | 29.065 | 2.930 | 34.33 |
| 8 | t6_k1_s1_ordered2 | 28.376 | 30.741 | 2.970 | 30.78 |
| 8 | t6_k1_s1_u1 | 27.465 | 30.166 | 2.937 | 32.72 |
| 8 | t6_k1_s2_ordered2 | 27.541 | 30.358 | 2.924 | 30.81 |
| 8 | t6_k1_s2_u1 | 24.616 | 29.742 | 2.673 | 32.74 |

## ece018 / bench_clang

| shape | kernel | scaled F/cycle | actual F/cycle | GHz | instructions/output |
|---:|---|---:|---:|---:|---:|
| 2 | t5_k3_s1_ordered2 | 24.717 | 27.520 | 2.901 | 41.42 |
| 2 | t5_k3_s1_taploop1 | 21.857 | 23.769 | 2.954 | 48.79 |
| 2 | t5_k3_s1_taploop4 | 22.318 | 24.391 | 2.943 | 39.20 |
| 2 | t5_k3_s1_u1 | 21.130 | 23.081 | 2.945 | 46.34 |
| 2 | t5_k3_s2_ordered2 | 24.874 | 27.442 | 2.918 | 41.25 |
| 2 | t5_k3_s2_taploop1 | 18.719 | 21.573 | 2.794 | 46.91 |
| 2 | t5_k3_s2_taploop4 | 22.245 | 24.203 | 2.950 | 39.16 |
| 2 | t5_k3_s2_u1 | 21.129 | 23.038 | 2.949 | 46.45 |
| 2 | t6_k3_s1_ordered2 | 25.067 | 27.842 | 2.907 | 40.47 |
| 2 | t6_k3_s1_taploop1 | 20.574 | 22.618 | 2.928 | 46.78 |
| 2 | t6_k3_s1_taploop4 | 19.540 | 24.375 | 2.707 | 37.89 |
| 2 | t6_k3_s1_u1 | 23.682 | 26.123 | 2.918 | 44.79 |
| 2 | t6_k3_s2_ordered2 | 25.433 | 28.322 | 2.897 | 39.85 |
| 2 | t6_k3_s2_taploop1 | 22.881 | 25.475 | 2.896 | 45.19 |
| 2 | t6_k3_s2_taploop4 | 22.270 | 24.343 | 2.936 | 37.80 |
| 2 | t6_k3_s2_u1 | 22.771 | 25.126 | 2.910 | 44.86 |
| 4 | t5_k3_s1_ordered2 | 23.959 | 26.629 | 2.889 | 157.30 |
| 4 | t5_k3_s1_taploop1 | 20.821 | 23.478 | 2.857 | 189.11 |
| 4 | t5_k3_s1_taploop4 | 23.011 | 25.292 | 2.927 | 141.68 |
| 4 | t5_k3_s1_u1 | 19.541 | 23.002 | 2.739 | 181.16 |
| 4 | t5_k3_s2_ordered2 | 23.834 | 26.526 | 2.891 | 157.73 |
| 4 | t5_k3_s2_taploop1 | 19.986 | 22.091 | 2.913 | 181.83 |
| 4 | t5_k3_s2_taploop4 | 23.053 | 25.146 | 2.946 | 141.63 |
| 4 | t5_k3_s2_u1 | 20.739 | 23.088 | 2.893 | 181.87 |
| 4 | t6_k3_s1_ordered2 | 24.736 | 27.092 | 2.937 | 154.00 |
| 4 | t6_k3_s1_taploop1 | 20.681 | 23.161 | 2.877 | 181.71 |
| 4 | t6_k3_s1_taploop4 | 22.866 | 25.131 | 2.909 | 137.89 |
| 4 | t6_k3_s1_u1 | 22.976 | 25.452 | 2.908 | 175.11 |
| 4 | t6_k3_s2_ordered2 | 25.116 | 27.342 | 2.952 | 152.63 |
| 4 | t6_k3_s2_taploop1 | 22.742 | 24.896 | 2.938 | 175.61 |
| 4 | t6_k3_s2_taploop4 | 22.816 | 24.998 | 2.942 | 137.79 |
| 4 | t6_k3_s2_u1 | 22.191 | 24.548 | 2.910 | 175.69 |
| 6 | t5_k3_s1_ordered2 | 22.547 | 25.100 | 2.918 | 1240.90 |
| 6 | t5_k3_s1_taploop1 | 19.998 | 22.690 | 2.828 | 1499.52 |
| 6 | t5_k3_s1_taploop4 | 22.492 | 24.421 | 2.966 | 1099.28 |
| 6 | t5_k3_s1_u1 | 20.140 | 22.073 | 2.939 | 1441.16 |
| 6 | t5_k3_s2_ordered2 | 21.967 | 23.992 | 2.946 | 1246.93 |
| 6 | t5_k3_s2_taploop1 | 19.421 | 21.288 | 2.947 | 1441.83 |
| 6 | t5_k3_s2_taploop4 | 21.365 | 23.705 | 2.904 | 1099.23 |
| 6 | t5_k3_s2_u1 | 16.953 | 21.629 | 2.512 | 1447.48 |
| 6 | t6_k3_s1_ordered2 | 23.159 | 25.843 | 2.862 | 1215.67 |
| 6 | t6_k3_s1_taploop1 | 20.782 | 22.734 | 2.944 | 1441.71 |
| 6 | t6_k3_s1_taploop4 | 22.370 | 24.400 | 2.946 | 1072.39 |
| 6 | t6_k3_s1_u1 | 21.925 | 24.171 | 2.926 | 1393.11 |
| 6 | t6_k3_s2_ordered2 | 23.134 | 24.949 | 2.975 | 1207.29 |
| 6 | t6_k3_s2_taploop1 | 21.241 | 23.301 | 2.940 | 1393.61 |
| 6 | t6_k3_s2_taploop4 | 21.838 | 23.817 | 2.946 | 1072.29 |
| 6 | t6_k3_s2_u1 | 20.394 | 22.900 | 2.893 | 1398.35 |
| 8 | t5_k1_s1_ordered2 | 26.570 | 29.752 | 2.874 | 34.31 |
| 8 | t5_k1_s1_u1 | 24.070 | 26.402 | 2.933 | 38.99 |
| 8 | t5_k1_s2_ordered2 | 26.254 | 28.676 | 2.942 | 35.07 |
| 8 | t5_k1_s2_u1 | 23.077 | 25.349 | 2.930 | 40.58 |
| 8 | t6_k1_s1_ordered2 | 27.353 | 29.899 | 2.947 | 34.07 |
| 8 | t6_k1_s1_u1 | 23.430 | 26.005 | 2.903 | 39.28 |
| 8 | t6_k1_s2_ordered2 | 27.008 | 29.505 | 2.943 | 34.02 |
| 8 | t6_k1_s2_u1 | 23.335 | 25.944 | 2.894 | 39.27 |

## ece023 / bench

| shape | kernel | scaled F/cycle | actual F/cycle | GHz | instructions/output |
|---:|---|---:|---:|---:|---:|
| 2 | t5_k3_s1_ordered2 | 25.158 | 28.106 | 2.890 | 41.32 |
| 2 | t5_k3_s1_taploop1 | 23.514 | 26.490 | 2.865 | 42.56 |
| 2 | t5_k3_s1_taploop4 | 23.440 | 26.775 | 2.834 | 38.81 |
| 2 | t5_k3_s1_u1 | 25.254 | 28.294 | 2.880 | 41.19 |
| 2 | t5_k3_s2_ordered2 | 24.684 | 27.974 | 2.846 | 41.31 |
| 2 | t5_k3_s2_taploop1 | 23.489 | 26.188 | 2.888 | 42.49 |
| 2 | t5_k3_s2_taploop4 | 23.720 | 26.733 | 2.855 | 38.74 |
| 2 | t5_k3_s2_u1 | 24.160 | 27.280 | 2.855 | 41.29 |
| 2 | t6_k3_s1_ordered2 | 25.296 | 28.452 | 2.867 | 39.48 |
| 2 | t6_k3_s1_taploop1 | 23.359 | 26.694 | 2.827 | 40.69 |
| 2 | t6_k3_s1_taploop4 | 24.176 | 27.198 | 2.853 | 37.47 |
| 2 | t6_k3_s1_u1 | 25.505 | 28.763 | 2.859 | 39.37 |
| 2 | t6_k3_s2_ordered2 | 24.621 | 28.357 | 2.850 | 39.38 |
| 2 | t6_k3_s2_taploop1 | 24.012 | 26.432 | 2.920 | 40.60 |
| 2 | t6_k3_s2_taploop4 | 24.421 | 27.007 | 2.910 | 37.38 |
| 2 | t6_k3_s2_u1 | 25.380 | 28.563 | 2.866 | 39.35 |
| 4 | t5_k3_s1_ordered2 | 22.074 | 24.730 | 2.877 | 155.00 |
| 4 | t5_k3_s1_taploop1 | 21.464 | 24.136 | 2.870 | 155.85 |
| 4 | t5_k3_s1_taploop4 | 25.733 | 28.780 | 2.883 | 138.60 |
| 4 | t5_k3_s1_u1 | 22.590 | 25.631 | 2.846 | 154.87 |
| 4 | t5_k3_s2_ordered2 | 19.674 | 24.274 | 2.635 | 154.95 |
| 4 | t5_k3_s2_taploop1 | 21.777 | 24.605 | 2.868 | 155.77 |
| 4 | t5_k3_s2_taploop4 | 25.469 | 28.597 | 2.879 | 138.52 |
| 4 | t5_k3_s2_u1 | 22.627 | 25.119 | 2.903 | 154.92 |
| 4 | t6_k3_s1_ordered2 | 22.498 | 25.578 | 2.838 | 147.64 |
| 4 | t6_k3_s1_taploop1 | 22.747 | 25.783 | 2.847 | 148.57 |
| 4 | t6_k3_s1_taploop4 | 25.677 | 29.196 | 2.830 | 134.10 |
| 4 | t6_k3_s1_u1 | 23.869 | 26.653 | 2.888 | 147.52 |
| 4 | t6_k3_s2_ordered2 | 21.981 | 25.436 | 2.795 | 147.50 |
| 4 | t6_k3_s2_taploop1 | 22.677 | 25.681 | 2.845 | 148.49 |
| 4 | t6_k3_s2_taploop4 | 25.929 | 29.107 | 2.873 | 134.02 |
| 4 | t6_k3_s2_u1 | 23.375 | 26.468 | 2.852 | 147.47 |
| 6 | t5_k3_s1_ordered2 | 19.342 | 23.578 | 2.623 | 1219.00 |
| 6 | t5_k3_s1_taploop1 | 19.388 | 24.456 | 2.548 | 1214.25 |
| 6 | t5_k3_s1_taploop4 | 22.514 | 27.620 | 2.618 | 1071.00 |
| 6 | t5_k3_s1_u1 | 19.904 | 24.662 | 2.580 | 1218.87 |
| 6 | t5_k3_s2_ordered2 | 18.622 | 23.152 | 2.582 | 1218.95 |
| 6 | t5_k3_s2_taploop1 | 18.924 | 23.992 | 2.532 | 1214.17 |
| 6 | t5_k3_s2_taploop4 | 21.252 | 26.645 | 2.562 | 1070.92 |
| 6 | t5_k3_s2_u1 | 19.028 | 23.696 | 2.573 | 1218.92 |
| 6 | t6_k3_s1_ordered2 | 19.633 | 24.867 | 2.542 | 1160.30 |
| 6 | t6_k3_s1_taploop1 | 20.655 | 25.548 | 2.579 | 1156.57 |
| 6 | t6_k3_s1_taploop4 | 23.116 | 28.529 | 2.600 | 1037.10 |
| 6 | t6_k3_s1_u1 | 20.531 | 25.671 | 2.569 | 1160.19 |
| 6 | t6_k3_s2_ordered2 | 19.260 | 24.372 | 2.541 | 1160.17 |
| 6 | t6_k3_s2_taploop1 | 20.856 | 24.848 | 2.699 | 1156.49 |
| 6 | t6_k3_s2_taploop4 | 22.248 | 27.606 | 2.589 | 1037.02 |
| 6 | t6_k3_s2_u1 | 19.902 | 25.070 | 2.581 | 1160.14 |
| 8 | t5_k1_s1_ordered2 | 23.946 | 30.333 | 2.520 | 31.96 |
| 8 | t5_k1_s1_u1 | 23.695 | 29.531 | 2.577 | 34.30 |
| 8 | t5_k1_s2_ordered2 | 24.011 | 30.062 | 2.570 | 31.99 |
| 8 | t5_k1_s2_u1 | 22.737 | 28.959 | 2.523 | 34.33 |
| 8 | t6_k1_s1_ordered2 | 24.535 | 30.681 | 2.569 | 30.78 |
| 8 | t6_k1_s1_u1 | 24.028 | 30.103 | 2.563 | 32.72 |
| 8 | t6_k1_s2_ordered2 | 24.170 | 30.309 | 2.568 | 30.81 |
| 8 | t6_k1_s2_u1 | 23.536 | 29.661 | 2.548 | 32.74 |

## ece023 / bench_clang

| shape | kernel | scaled F/cycle | actual F/cycle | GHz | instructions/output |
|---:|---|---:|---:|---:|---:|
| 2 | t5_k3_s1_ordered2 | 23.845 | 27.324 | 2.809 | 41.42 |
| 2 | t5_k3_s1_taploop1 | 20.928 | 23.754 | 2.846 | 48.79 |
| 2 | t5_k3_s1_taploop4 | 22.197 | 24.540 | 2.910 | 39.20 |
| 2 | t5_k3_s1_u1 | 19.824 | 23.087 | 2.771 | 46.34 |
| 2 | t5_k3_s2_ordered2 | 24.767 | 27.463 | 2.902 | 41.25 |
| 2 | t5_k3_s2_taploop1 | 19.458 | 21.591 | 2.909 | 46.91 |
| 2 | t5_k3_s2_taploop4 | 21.859 | 24.462 | 2.868 | 39.16 |
| 2 | t5_k3_s2_u1 | 20.198 | 23.100 | 2.823 | 46.45 |
| 2 | t6_k3_s1_ordered2 | 24.106 | 27.745 | 2.803 | 40.47 |
| 2 | t6_k3_s1_taploop1 | 20.422 | 22.630 | 2.905 | 46.78 |
| 2 | t6_k3_s1_taploop4 | 21.882 | 24.551 | 2.869 | 37.89 |
| 2 | t6_k3_s1_u1 | 22.341 | 26.119 | 2.755 | 44.79 |
| 2 | t6_k3_s2_ordered2 | 25.163 | 28.196 | 2.877 | 39.85 |
| 2 | t6_k3_s2_taploop1 | 22.825 | 25.545 | 2.882 | 45.19 |
| 2 | t6_k3_s2_taploop4 | 21.663 | 24.503 | 2.850 | 37.80 |
| 2 | t6_k3_s2_u1 | 22.198 | 25.117 | 2.856 | 44.86 |
| 4 | t5_k3_s1_ordered2 | 23.204 | 26.575 | 2.820 | 157.30 |
| 4 | t5_k3_s1_taploop1 | 20.957 | 23.473 | 2.878 | 189.11 |
| 4 | t5_k3_s1_taploop4 | 22.845 | 25.350 | 2.897 | 141.68 |
| 4 | t5_k3_s1_u1 | 20.409 | 23.019 | 2.858 | 181.16 |
| 4 | t5_k3_s2_ordered2 | 23.593 | 26.511 | 2.856 | 157.73 |
| 4 | t5_k3_s2_taploop1 | 19.692 | 22.132 | 2.876 | 181.83 |
| 4 | t5_k3_s2_taploop4 | 22.178 | 25.354 | 2.814 | 141.63 |
| 4 | t5_k3_s2_u1 | 20.367 | 23.070 | 2.851 | 181.87 |
| 4 | t6_k3_s1_ordered2 | 24.490 | 27.108 | 2.897 | 154.00 |
| 4 | t6_k3_s1_taploop1 | 20.932 | 23.182 | 2.909 | 181.71 |
| 4 | t6_k3_s1_taploop4 | 22.548 | 25.311 | 2.862 | 137.89 |
| 4 | t6_k3_s1_u1 | 23.022 | 25.446 | 2.912 | 175.11 |
| 4 | t6_k3_s2_ordered2 | 23.768 | 27.304 | 2.802 | 152.63 |
| 4 | t6_k3_s2_taploop1 | 22.201 | 24.954 | 2.873 | 175.61 |
| 4 | t6_k3_s2_taploop4 | 21.844 | 25.252 | 2.782 | 137.79 |
| 4 | t6_k3_s2_u1 | 21.672 | 24.562 | 2.828 | 175.69 |
| 6 | t5_k3_s1_ordered2 | 22.680 | 25.058 | 2.906 | 1240.90 |
| 6 | t5_k3_s1_taploop1 | 20.373 | 22.647 | 2.912 | 1499.52 |
| 6 | t5_k3_s1_taploop4 | 21.938 | 24.357 | 2.888 | 1099.28 |
| 6 | t5_k3_s1_u1 | 19.783 | 22.049 | 2.898 | 1441.16 |
| 6 | t5_k3_s2_ordered2 | 21.527 | 23.984 | 2.891 | 1246.93 |
| 6 | t5_k3_s2_taploop1 | 19.049 | 21.229 | 2.898 | 1441.83 |
| 6 | t5_k3_s2_taploop4 | 21.300 | 23.628 | 2.905 | 1099.23 |
| 6 | t5_k3_s2_u1 | 18.649 | 21.646 | 2.785 | 1447.48 |
| 6 | t6_k3_s1_ordered2 | 23.057 | 25.806 | 2.876 | 1215.67 |
| 6 | t6_k3_s1_taploop1 | 20.324 | 22.789 | 2.886 | 1441.71 |
| 6 | t6_k3_s1_taploop4 | 21.610 | 24.234 | 2.880 | 1072.39 |
| 6 | t6_k3_s1_u1 | 21.680 | 24.035 | 2.900 | 1393.11 |
| 6 | t6_k3_s2_ordered2 | 22.397 | 24.964 | 2.896 | 1207.29 |
| 6 | t6_k3_s2_taploop1 | 20.620 | 23.250 | 2.856 | 1393.61 |
| 6 | t6_k3_s2_taploop4 | 21.311 | 23.760 | 2.904 | 1072.29 |
| 6 | t6_k3_s2_u1 | 20.304 | 22.850 | 2.864 | 1398.35 |
| 8 | t5_k1_s1_ordered2 | 26.590 | 29.478 | 2.905 | 34.31 |
| 8 | t5_k1_s1_u1 | 23.760 | 26.184 | 2.916 | 38.99 |
| 8 | t5_k1_s2_ordered2 | 25.557 | 28.652 | 2.880 | 35.07 |
| 8 | t5_k1_s2_u1 | 22.716 | 25.358 | 2.895 | 40.58 |
| 8 | t6_k1_s1_ordered2 | 26.627 | 29.819 | 2.878 | 34.07 |
| 8 | t6_k1_s1_u1 | 23.242 | 25.979 | 2.882 | 39.28 |
| 8 | t6_k1_s2_ordered2 | 25.590 | 29.405 | 2.800 | 34.02 |
| 8 | t6_k1_s2_u1 | 22.926 | 25.935 | 2.854 | 39.27 |

All 384 final reference cases passed GCC, Clang and Clang ASan/UBSan. Initial sanitizer validation also passed 288 cases. Production code and earlier experiments are unchanged. Primary results remain scaled RDTSC; actual cycles are included only to explain the theoretical comparison.
