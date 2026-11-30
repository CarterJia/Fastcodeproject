# SiLU default-A performance report

Source: user-supplied ece006 console summary from
`artifacts/silu-yolo/20261103T000855578435Z/summary.md`, generated with
`python3 csrc/tests/silu/run_yolo.py --cpu 2` after commit `ef1bf05`.
The default is the five-vector, 40-output kernel with original interleaving
and one sign-mask load per block. Removed experiments are not plotted.

`reported_summary.csv` transcribes the displayed per-length median times,
median equivalent throughput, and min/max throughput for both scalar C and
the default AVX2/FMA implementation. Call frequencies come from the project
YOLO workload. These are rounded summary values, not the seven-batch raw
CSV; raw counters and target metadata have not been independently inspected
locally. No core cycles are inferred from wall time. Whiskers are seven-batch
min/max ranges, not confidence intervals.

Measurements cover 57 SiLU sites, 13 NCHW shapes and ten unique lengths for
batch-one YOLOv8n at 640x640 input. Shared deterministic synthetic inputs are
FP32 in [-10,10]. One software thread is pinned to logical CPU 2 on ece006
(Xeon E5-2640 v4 / Broadwell). Seven warmed batches target at least 30 ms
per batch. Allocation and validation are excluded. Complete-array timing
includes range checks, input/constant loads, input reloads, output stores,
block calls and loop control. This is not a fixed-block L1-only measurement.
Actual user-mode core cycles come from Linux perf.

Both throughput curves use the common vector-algorithm count of 18 FLOPs
per element. Scalar expf uses a different instruction mix, so its plotted
value is an equivalent rate, not a count of retired floating-point operations.
The dashed 14.4 line is the division-throughput upper bound, not a proven
attainable peak for the complete kernel. Fractions of that bound are not
fractions of all available optimization achieved.

Latest summary:
- Default median throughput: 9.058--9.682 equivalent FLOPs/core-cycle.
- For lengths >=51,200: 9.058--9.078 equivalent FLOPs/core-cycle.
- Scalar median throughput: 0.610--0.611 equivalent FLOPs/core-cycle.
- Default fraction of the division upper bound: 62.9%--67.2%.
- Per-length median wall-time speedup: 14.42x--15.64x.
- Call-weighted isolated medians: scalar 128.6241 ms; default 8.8366 ms;
  speedup 14.56x. These are not full-model inference times.

Reproduce the plot (Matplotlib):

```sh
python3 artifacts/silu-performance-report/plot_report.py
```

Outputs: PNG (300 dpi), PDF and SVG. The LaTeX uses the vector PDF. The
register allocation table and performance plot share one figure* area,
with independent table/figure counters and the existing reference labels.
Table numbering comes from the enclosing report, so the shared report's
Table 5 remains `tab:silu-registers`; the standalone check numbers it Table 3.
The register table groups equivalent vector-indexed rows into four rows.
Register roles and the single mask load were verified against the locally
cross-compiled default-A assembly; its vector instructions match the tested
A implementation. This does not replace inspection of the latest target
GCC assembly or access to its raw counters.
