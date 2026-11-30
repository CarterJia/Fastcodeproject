#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
root=$(cd -- "$here/../../.." && pwd)
mode=${1:-check}
if [[ "$mode" != check && "$mode" != bench && "$mode" != bench-real && "$mode" != bench-both && "$mode" != bench-vanilla && "$mode" != bench-layer && "$mode" != bench-layer-c2f && "$mode" != bench-layer-both-full && "$mode" != bench-layer-prepacked && "$mode" != bench-layer-pack-full && "$mode" != bench-layer-input-all && "$mode" != bench-layer-weight && "$mode" != bench-layer-profile && "$mode" != bench-layer-all && "$mode" != bench-layer-input && "$mode" != bench-input ]]; then
    echo 'Usage: bash csrc/tests/conv1x1_avx2/run.sh [check|bench|bench-real|bench-both|bench-vanilla|bench-input|bench-layer|bench-layer-c2f|bench-layer-input|bench-layer-all|bench-layer-profile|bench-layer-weight|bench-layer-input-all|bench-layer-pack-full|bench-layer-prepacked|bench-layer-both-full]' >&2
    exit 2
fi
if [[ $(uname -s) != Linux || $(uname -m) != x86_64 ]]; then
    echo 'Run on Linux x86-64 AVX2/FMA (ECE006).' >&2
    exit 77
fi
if [[ "$mode" == bench-layer || "$mode" == bench-layer-c2f || "$mode" == bench-layer-input || "$mode" == bench-layer-all || "$mode" == bench-layer-both-full || "$mode" == bench-layer-prepacked || "$mode" == bench-layer-pack-full || "$mode" == bench-layer-input-all || "$mode" == bench-layer-weight || "$mode" == bench-layer-profile ]]; then
    layer_python=${PYTHON:-python3.11}
    if ! "$layer_python" -c 'import torch; import torch.utils.benchmark' >/dev/null 2>&1; then
        echo "$mode needs CPU PyTorch in $layer_python; see README (PYTHON override supported)." >&2
        exit 2
    fi
fi
cpu=${CPU:-$(python3 -c 'import os; print(min(os.sched_getaffinity(0)))')}
result_dir="$root/build/conv1x1_avx2/results/$(date +%Y%m%d-%H%M%S)-$$"
mkdir -p "$result_dir"
{
    date -u
    hostname
    uname -a
    git -C "$root" rev-parse HEAD
    lscpu
    "${CC:-gcc}" --version
    python3 --version
    echo "selected_cpu=$cpu mode=$mode"
    cat "/sys/devices/system/cpu/cpu$cpu/topology/thread_siblings_list"
    cat /proc/sys/kernel/perf_event_paranoid
} > "$result_dir/environment.txt" 2>&1
make -C "$here" -B CC="${CC:-gcc}" all assembly | tee "$result_dir/build.txt"
cp "$root/build/conv1x1_avx2/kernels.s" "$result_dir/kernels.s"
objdump -d -Mintel "$root/build/conv1x1_avx2/kernels.o" > "$result_dir/kernels.disassembly.txt"
objdump -d -Mintel "$root/build/conv1x1_avx2/bench" > "$result_dir/bench.disassembly.txt"
echo "Results directory: $result_dir"
if [[ "$mode" == bench-layer || "$mode" == bench-layer-c2f || "$mode" == bench-layer-input || "$mode" == bench-layer-all || "$mode" == bench-layer-both-full || "$mode" == bench-layer-prepacked || "$mode" == bench-layer-pack-full || "$mode" == bench-layer-input-all || "$mode" == bench-layer-weight || "$mode" == bench-layer-profile ]]; then
    make -C "$here" -B CC="${CC:-gcc}" layer-library | tee "$result_dir/layer-build.txt"
    taskset -c "$cpu" "$root/build/conv1x1_avx2/check" --tiles | tee "$result_dir/checks.txt"
    layer_args=()
    if [[ "$mode" == bench-layer-c2f || "$mode" == bench-layer-input || "$mode" == bench-layer-all || "$mode" == bench-layer-both-full || "$mode" == bench-layer-prepacked || "$mode" == bench-layer-pack-full || "$mode" == bench-layer-input-all || "$mode" == bench-layer-weight || "$mode" == bench-layer-profile ]]; then
        workload_args=()
        if [[ "$mode" == bench-layer-all || "$mode" == bench-layer-both-full || "$mode" == bench-layer-prepacked || "$mode" == bench-layer-pack-full || "$mode" == bench-layer-input-all || "$mode" == bench-layer-weight || "$mode" == bench-layer-profile ]]; then workload_args+=(all-1x1); fi
        python3 "$here/workloads.py" "$root/computation reference/YOLOv8n-CONV-WORKLOADS.csv" "$result_dir/workloads.tsv" "${workload_args[@]}"
        if [[ "$mode" == bench-layer-all || "$mode" == bench-layer-both-full || "$mode" == bench-layer-prepacked || "$mode" == bench-layer-pack-full || "$mode" == bench-layer-input-all || "$mode" == bench-layer-weight || "$mode" == bench-layer-profile ]]; then
            layer_args+=(--all-shapes --all-tiles --core-cycles)
            if [[ "$mode" == bench-layer-profile ]]; then layer_args+=(--profile); fi
            if [[ "$mode" == bench-layer-weight ]]; then layer_args+=(--weight-only); fi
            if [[ "$mode" == bench-layer-input-all ]]; then layer_args+=(--input-only-all); fi
            if [[ "$mode" == bench-layer-pack-full ]]; then layer_args+=(--input-full-compare); fi
            if [[ "$mode" == bench-layer-prepacked ]]; then layer_args+=(--prepacked-compare); fi
            if [[ "$mode" == bench-layer-both-full ]]; then layer_args+=(--both-full-compare); fi
        else
            layer_args+=(--c2f --core-cycles)
        fi
        if [[ "$mode" == bench-layer-input ]]; then
            layer_args+=(--input-only)
        fi
    else
        python3 "$here/workloads.py" "$root/computation reference/YOLOv8n-CONV-WORKLOADS.csv" "$result_dir/workloads.tsv" all-1x1
    fi
    OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 \
        taskset -c "$cpu" "$layer_python" "$here/bench_layer.py" \
        "$root/build/conv1x1_avx2/libconv1x1_layer.so" "$result_dir/workloads.tsv" "$result_dir" \
        --trials "${TRIALS:-5}" --min-run-time "${MIN_RUN_TIME:-0.1}" "${layer_args[@]}" 2>&1 | tee "$result_dir/layer.log"
elif [[ "$mode" == bench-both || "$mode" == bench-vanilla || "$mode" == bench-input ]]; then
    suite=${mode#bench-}
    taskset -c "$cpu" "$root/build/conv1x1_avx2/check" --tiles | tee "$result_dir/checks.txt"
    python3 "$here/workloads.py" "$root/computation reference/YOLOv8n-CONV-WORKLOADS.csv" "$result_dir/workloads.tsv" all-1x1
    # Full trial output stays in the result directory; show only a compact summary.
    if ! taskset -c "$cpu" "$root/build/conv1x1_avx2/bench" "${TRIALS:-7}" "$result_dir/workloads.tsv" "$suite" > "$result_dir/raw.csv" 2> "$result_dir/bench.stderr.txt"; then
        cat "$result_dir/bench.stderr.txt" >&2
        tail -n 10 "$result_dir/raw.csv" >&2
        exit 1
    fi
    python3 "$here/summarize.py" "$result_dir/raw.csv" "$suite" | tee "$result_dir/summary.csv"
elif [[ "$mode" == bench || "$mode" == bench-real ]]; then
    taskset -c "$cpu" "$root/build/conv1x1_avx2/check" --tiles | tee "$result_dir/checks.txt"
    if [[ "$mode" == bench-real ]]; then
        python3 "$here/workloads.py" "$root/computation reference/YOLOv8n-CONV-WORKLOADS.csv" "$result_dir/workloads.tsv"
        taskset -c "$cpu" "$root/build/conv1x1_avx2/bench" "${TRIALS:-7}" "$result_dir/workloads.tsv" | tee "$result_dir/raw.csv"
    else
        taskset -c "$cpu" "$root/build/conv1x1_avx2/bench" "${TRIALS:-7}" | tee "$result_dir/raw.csv"
    fi
    python3 "$here/summarize.py" "$result_dir/raw.csv" | tee "$result_dir/summary.csv"
else
    python3 "$here/workloads.py" "$root/computation reference/YOLOv8n-CONV-WORKLOADS.csv" "$result_dir/workloads.tsv"
    taskset -c "$cpu" "$root/build/conv1x1_avx2/check" "$result_dir/workloads.tsv" | tee "$result_dir/checks.txt"
fi
