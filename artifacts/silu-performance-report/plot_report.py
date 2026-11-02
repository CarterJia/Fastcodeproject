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
fig, axes = plt.subplots(1, 2, figsize=(8.0, 3.0))
blue = "#1e5d9f"
axes[0].errorbar(x, y, yerr=[low,high], fmt="o-", color=blue,
                 capsize=3, markersize=4, linewidth=1.5, label="Interleaved40")
axes[0].axhline(14.4, color="#6a6a6a", linestyle="--", linewidth=1.2,
                label="Division bound (14.4)")
axes[0].set_ylim(0, 15.6)
axes[0].set_ylabel("Equivalent FLOPs/core-cycle")
axes[0].set_title("(a) Useful throughput", loc="left", fontsize=10)
axes[0].legend(loc="lower right", frameon=False)
for mode, name, color, marker in [
        ("vector8", "Vector8", "#438577", "s"),
        ("staged40", "Staged40", "#878787", "^"),
        ("vector40", "Interleaved40", blue, "o")]:
    values = [row["scalar_ns"]/row[mode+"_ns"] for row in rows]
    axes[1].plot(x, values, marker=marker, color=color, markersize=4,
                 linewidth=1.4, label=name)
axes[1].set_ylim(10, 16)
axes[1].set_ylabel("Wall-time speedup over scalar C")
axes[1].set_title("(b) Baseline comparison", loc="left", fontsize=10)
axes[1].legend(loc="lower right", frameon=False)
for ax in axes:
    ax.set_xscale("log")
    ax.set_xticks([25600, 102400, 409600, 1638400])
    ax.set_xticklabels(["25.6k", "102.4k", "409.6k", "1.64M"])
    ax.minorticks_off()
    ax.set_xlabel("FP32 elements (log scale)")
    ax.grid(axis="y", color="#dddddd", linewidth=0.6)
    ax.set_axisbelow(True)
fig.tight_layout(w_pad=1.7)
fig.savefig(HERE / "silu_yolo_performance.png", dpi=300)
plt.close(fig)
