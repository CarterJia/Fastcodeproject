#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
root=$(cd -- "$here/../../.." && pwd)
if [[ $(uname -s) != Linux || $(uname -m) != x86_64 ]]; then
    echo 'Measurements require Linux x86-64 (run on ECE006).' >&2
    exit 77
fi
result_dir="$root/build/instruction_bench/results/$(date +%Y%m%d-%H%M%S)-$$"
mkdir -p "$result_dir"
{
    date -u
    hostname
    uname -a
    git -C "$root" rev-parse HEAD
    lscpu
    "${CC:-gcc}" --version
    cat /proc/sys/kernel/perf_event_paranoid
    echo 'CPU0 SMT siblings (not necessarily the benchmark-selected CPU):'
    cat /sys/devices/system/cpu/cpu0/topology/thread_siblings_list
} > "$result_dir/environment.txt" 2>&1
# Force a rebuild on the target, independently of any local build products.
make -C "$here" -B CC="${CC:-gcc}" all assembly | tee "$result_dir/build.txt"
CC="${CC:-gcc}" python3 "$here/check.py" | tee "$result_dir/checks.txt"
objdump -d "$root/build/instruction_bench/bench" > "$result_dir/bench.disassembly.txt"
cp "$root/build/instruction_bench/bench.s" "$result_dir/bench.s"
echo "Results directory: $result_dir"
"$root/build/instruction_bench/bench" "$@" | tee "$result_dir/raw.csv"
python3 "$here/summarize.py" "$result_dir/raw.csv" | tee "$result_dir/summary.csv"
