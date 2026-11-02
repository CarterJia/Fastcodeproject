#!/usr/bin/env python3
"""Plot reported summary values; no estimates of missing per-mode core cycles."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

HERE = Path(__file__).resolve().parent
with (HERE / "reported_summary.csv").open() as source:
    rows = [{key: float(value) for key, value in row.items()} for row in csv.DictReader(source)]
x = [row["count"] for row in rows]
y = [row["vector40_flops_per_core_cycle"] for row in rows]
low = [v-row["vector40_min"] for v,row in zip(y,rows)]
high = [row["vector40_max"]-v for v,row in zip(y,rows)]
plt.rcParams.update({"font.size": 10, "axes.spines.top": False,
                     "axes.spines.right": False, "axes.labelsize": 10,
                     "xtick.labelsize": 9, "ytick.labelsize": 9,
                     "legend.fontsize": 9, "font.family": "DejaVu Sans"})
fig, ax = plt.subplots(figsize=(5.6, 2.65))
ax.errorbar(x, y, yerr=[low,high], fmt="o-", color="#1e5d9f",
            capsize=3, markersize=4, linewidth=1.5, label="Interleaved40")
ax.axhline(14.4, color="#6a6a6a", linestyle="--", linewidth=1.2,
           label="Division bound (14.4)")
ax.set_ylim(0, 15.6)
ax.set_ylabel("Equivalent FLOPs/core-cycle")
ax.legend(loc="lower right", frameon=False)
ax.set_xscale("log")
ax.set_xticks([25600, 102400, 409600, 1638400])
ax.set_xticklabels(["25.6k", "102.4k", "409.6k", "1.64M"])
ax.minorticks_off()
ax.set_xlabel("FP32 elements (log scale)")
ax.grid(axis="y", color="#dddddd", linewidth=0.6)
ax.set_axisbelow(True)
fig.tight_layout()
fig.savefig(HERE / "silu_yolo_performance.png", dpi=300)
plt.close(fig)
