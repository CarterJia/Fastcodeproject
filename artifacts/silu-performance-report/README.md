# SiLU YOLOv8n report results

Source: user-supplied ece006 output from
`artifacts/silu-yolo/20261102T193829461594Z/summary.md`, generated with
`python3 csrc/tests/silu/run_yolo.py --cpu 2`.

`reported_summary.csv` transcribes the displayed, rounded per-size medians,
call counts, and vector40 min/max throughput. It is **not** the seven-batch
raw CSV. Plot whiskers reproduce the reported min/max, not confidence
intervals; speedups are ratios of the displayed median wall times. No core
cycles for the other implementations are inferred from wall time.

The 10 lengths cover 57 SiLU sites and 13 NCHW shapes in the batch-one,
640x640 YOLOv8n project workload. Inputs were shared deterministic synthetic
FP32 in [-10,10]. One thread was pinned to logical CPU 2; each implementation
used seven warmed batches targeting at least 30 ms. Allocation and validation
were excluded. Linux perf supplied user-mode actual core cycles; throughput
uses the 18-FLOP/element vector-algorithm count.

Reported call-weighted sums of isolated median times:
scalar 121.0268 ms; vector8 9.6029 ms; staged40 9.1840 ms; vector40 8.5766 ms.
These are not measured full-network execution times or end-to-end speedups.

Recreate the PNG with `python3 artifacts/silu-performance-report/plot_report.py`.
The figure accompanies `../silu-kernel-description.tex`.
