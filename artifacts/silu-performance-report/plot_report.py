#!/usr/bin/env python3
"""Plot user-reported scalar/default-A summary values, not raw batch samples."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

HERE = Path(__file__).resolve().parent


def main():
    with (HERE / "reported_summary.csv").open(newline="") as source:
        rows = [{key: float(value) for key, value in row.items()}
                for row in csv.DictReader(source)]
    assert len(rows) == 10 and sum(row["calls"] for row in rows) == 57
    x = [row["count"] for row in rows]
    plt.rcParams.update({
        "font.family": "DejaVu Sans", "font.size": 8.5,
        "axes.spines.top": False, "axes.spines.right": False,
        "axes.labelsize": 8.5, "xtick.labelsize": 8, "ytick.labelsize": 8,
        "legend.fontsize": 7.5, "pdf.fonttype": 42, "ps.fonttype": 42,
    })
    fig, ax = plt.subplots(figsize=(3.6, 2.65))
    for mode, label, color, marker in (
        ("scalar", "Scalar C reference", "#a35a20", "s"),
        ("vector40", "AVX2/FMA (default A)", "#1e5d9f", "o"),
    ):
        y = [row[mode+"_flops_per_core_cycle"] for row in rows]
        low = [value-row[mode+"_min"] for value, row in zip(y, rows)]
        high = [row[mode+"_max"]-value for value, row in zip(y, rows)]
        assert all(value >= 0 for value in low+high)
        ax.errorbar(x, y, yerr=[low, high], fmt=marker+"-", color=color,
                    capsize=2.5, markersize=3.5, linewidth=1.2,
                    elinewidth=0.8, label=label)
    ax.axhline(14.4, color="#666666", linestyle="--", linewidth=1.0,
               label="Division-throughput upper bound (14.4)")
    ax.set_ylim(0, 15.3)
    ax.set_yticks([0, 3, 6, 9, 12, 15])
    ax.set_ylabel("Equivalent FLOPs/core-cycle")
    ax.set_xscale("log")
    ax.set_xticks([25600, 102400, 409600, 1638400])
    ax.set_xticklabels(["25.6k", "102.4k", "409.6k", "1.64M"])
    ax.minorticks_off()
    ax.set_xlabel("FP32 elements (log scale)")
    ax.grid(axis="y", color="#dddddd", linewidth=0.6)
    ax.set_axisbelow(True)
    ax.legend(loc="lower right", bbox_to_anchor=(1, 0.13), frameon=False,
              handlelength=2.0, labelspacing=0.5)
    fig.tight_layout(pad=0.65)
    for extension in ("png", "pdf", "svg"):
        output = HERE / ("silu_yolo_performance."+extension)
        fig.savefig(output, dpi=300)
        if extension == "svg":
            output.write_text("\n".join(line.rstrip() for line in output.read_text().splitlines())+"\n")
    plt.close(fig)


if __name__ == "__main__":
    main()
