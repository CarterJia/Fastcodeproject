#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
root=$(cd -- "$here/../../.." && pwd)
mode=${1:-check}
case "$mode" in
    env|check|sanitize|bench|rcp) ;;
    *) echo 'Usage: bash run.sh [env|check|sanitize|bench|rcp]' >&2; exit 2 ;;
esac
if [[ $(uname -s) != Linux || $(uname -m) != x86_64 ]]; then
    echo 'Native checks require Linux x86-64 AVX2/FMA (ECE006).' >&2
    exit 77
fi
if ! command -v python3 >/dev/null || ! command -v taskset >/dev/null; then
    echo 'python3 and taskset are required.' >&2; exit 2
fi
cpu=${CPU:-$(python3 -c 'import os; print(min(os.sched_getaffinity(0)))')}
result_dir="$root/build/exp_silu_avx2/results/$(date +%Y%m%d-%H%M%S)-$$"
mkdir -p "$result_dir"
{
    date -u
    hostname
    uname -a
    git -C "$root" rev-parse HEAD
    git -C "$root" status --short
    "${CC:-gcc}" --version
    lscpu
    taskset -pc $$
    echo "selected_cpu=$cpu mode=$mode"
    cat "/sys/devices/system/cpu/cpu$cpu/topology/thread_siblings_list"
    cat /proc/sys/kernel/perf_event_paranoid
    command -v perf || true
    command -v objdump || true
    command -v llvm-mca || true
} > "$result_dir/environment.txt" 2>&1
echo "Results directory: $result_dir"
if [[ "$mode" == env ]]; then
    cat "$result_dir/environment.txt"
    exit 0
fi
if ! python3 -c 'import sys; flags=set(open("/proc/cpuinfo").read().split()); sys.exit(not {"avx2","fma"}.issubset(flags))'; then
    echo 'CPU flags do not include AVX2 and FMA.' >&2; exit 77
fi
make -C "$here" -B CC="${CC:-gcc}" all assembly 2>&1 | tee "$result_dir/build.txt"
cp "$root/build/exp_silu_avx2/tiles.s" "$result_dir/tiles.s"
cp "$root/build/exp_silu_avx2/kernels.s" "$result_dir/kernels.s"
cp "$root/build/exp_silu_avx2/rcp.s" "$result_dir/rcp.s"
objdump -d -Mintel "$root/build/exp_silu_avx2/tiles.o" > "$result_dir/tiles.disassembly.txt"
objdump -d -Mintel "$root/build/exp_silu_avx2/kernels.o" > "$result_dir/kernels.disassembly.txt"
objdump -d -Mintel "$root/build/exp_silu_avx2/rcp.o" > "$result_dir/rcp.disassembly.txt"
taskset -c "$cpu" "$root/build/exp_silu_avx2/check" 2>&1 | tee "$result_dir/checks.txt"
taskset -c "$cpu" "$root/build/exp_silu_avx2/check-rcp" 2>&1 | tee "$result_dir/rcp-checks.txt"
if [[ "$mode" == sanitize ]]; then
    taskset -c "$cpu" make -C "$here" CC="${CC:-gcc}" sanitize 2>&1 | tee "$result_dir/sanitize.txt"
elif [[ "$mode" == bench || "$mode" == rcp ]]; then
    args=()
    if [[ ${REQUIRE_CYCLES:-0} == 1 ]]; then args+=(--require-cycles); fi
    if [[ ${QUICK:-0} == 1 ]]; then args+=(--quick); fi
    if [[ "$mode" == rcp ]]; then args+=(--rcp); fi
    taskset -c "$cpu" "$root/build/exp_silu_avx2/bench" "${args[@]}" > "$result_dir/raw.csv" 2> "$result_dir/bench.stderr.txt"
    python3 "$here/summarize.py" "$result_dir/raw.csv" > "$result_dir/summary.csv"
    python3 "$here/report_rcp.py" "$result_dir/summary.csv" > "$result_dir/rcp-performance.csv"
    cat "$result_dir/bench.stderr.txt"
    cat "$result_dir/summary.csv"
    cat "$result_dir/rcp-performance.csv"
fi
