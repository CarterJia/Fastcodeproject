#!/usr/bin/env python3
"""Plot real core-cycle measurements; never treat TSC ticks as core cycles."""
import argparse
import csv
import json
from pathlib import Path
import statistics
import sys


def summarize(rows):
    grouped = {}
    for row in rows:
        mode = row["mode"]
        if mode not in ("scalar_c", "packed_avx2"):
            raise ValueError(f"Unknown mode: {mode}")
        cycles, flops = float(row["core_cycles"]), float(row["useful_flops"])
        if not cycles > 0 or not flops > 0:
            raise ValueError("A sample has no valid core-cycle/FLOP count")
        value = flops / cycles
        if abs(value - float(row["flops_per_core_cycle"])) > 1e-6 * max(1, value):
            raise ValueError("Inconsistent FLOPs/core-cycle in raw.csv")
        grouped.setdefault((row["case"], mode), []).append((value, float(row["ns"])))
    result = []
    for (case, mode), samples in grouped.items():
        values = sorted(s[0] for s in samples)
        # Min/max display the observed spread without interpolating small samples.
        result.append(dict(case=case, mode=mode, samples=len(samples),
                           median_flops_per_core_cycle=statistics.median(values),
                           min_flops_per_core_cycle=min(values), max_flops_per_core_cycle=max(values),
                           median_ns=statistics.median(s[1] for s in samples),
                           peak_fraction=statistics.median(values) / 32))
    return result


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("directory", type=Path)
    args = p.parse_args()
    out = args.directory.resolve()
    meta = json.loads((out / "metadata.json").read_text())
    if meta.get("prepared_only") or meta.get("benchmark_exit_code") != 0:
        p.error("This directory has no successful hardware benchmark")
    with (out / "raw.csv").open() as f:
        summary = summarize(list(csv.DictReader(f)))
    cases = json.loads((out / "cases.json").read_text())
    by_key = {(r["case"], r["mode"]): r for r in summary}
    for case in cases:
        for mode in ("scalar_c", "packed_avx2"):
            if (case["case"], mode) not in by_key:
                p.error(f"Missing measurements for {case['case']}/{mode}")
    for row in summary:
        base = by_key[(row["case"], "scalar_c")]
        row["speedup_vs_scalar_wall_time"] = base["median_ns"] / row["median_ns"]
    with (out / "summary.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(summary[0]))
        w.writeheader(); w.writerows(summary)
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt
    except ImportError:
        print("Results and summary saved. Install plotting dependency: python3 -m pip install matplotlib\n"
              f"Then run: python3 {Path(__file__).name} '{out}'", file=sys.stderr)
        raise SystemExit(1)
    fig, ax = plt.subplots(figsize=(max(9, len(cases) * .55), 5.8), constrained_layout=True)
    x = list(range(len(cases)))
    for mode, label, color, marker in [
        ("scalar_c", "Scalar C baseline (NCHW)", "#6c757d", "s"),
        ("packed_avx2", "AVX2 4×24 (prepacked input)", "#1565c0", "o"),
    ]:
        values = [by_key[(c["case"], mode)] for c in cases]
        y = [v["median_flops_per_core_cycle"] for v in values]
        err = [[v["median_flops_per_core_cycle"] - v["min_flops_per_core_cycle"] for v in values],
               [v["max_flops_per_core_cycle"] - v["median_flops_per_core_cycle"] for v in values]]
        ax.errorbar(x, y, yerr=err, label=label, color=color, marker=marker,
                    linewidth=1.3, markersize=4, capsize=2)
    ax.axhline(32, color="#b71c1c", linestyle="--", linewidth=1.5,
               label="Broadwell FP32 FMA ceiling: 32 FLOPs/core-cycle")
    labels = [f"{c['ci']}→{c['co']}\n{c['h']}×{c['w']}" for c in cases]
    ax.set_xticks(x)
    ax.set_xticklabels(labels, rotation=45, ha="right")
    ax.set_xlabel("Input → output channels; H × W (batch = 1)")
    ax.set_ylabel("Useful FLOPs / measured core cycle")
    maximum = max(32, max(r["max_flops_per_core_cycle"] for r in summary))
    ax.set_ylim(0, maximum * 1.08)
    ax.grid(axis="y", alpha=.25)
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.set_title("Conv1×1 compute only — packing excluded\n"
                 "Single thread; warm buffers; median and min–max across trials", fontsize=11)
    ax.legend(fontsize=8, loc="best")
    fig.savefig(out / "performance.png", dpi=180)
    fig.savefig(out / "performance.svg")
    plt.close(fig)
    print(f"Saved {out / 'performance.png'} and performance.svg; summary.csv records speedup and peak fraction.")


if __name__ == "__main__":
    main()
