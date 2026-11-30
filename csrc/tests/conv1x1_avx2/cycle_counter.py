"""Pinned per-thread Linux user core cycles; never substitute wall time or TSC."""
import ctypes
import math
import os
import time
from layer_diagnostics import batch_timing
from typing import NamedTuple


class CounterValue(NamedTuple):
    cycles: int
    enabled: int
    running: int


def checked_sample(before, after, repetitions):
    if repetitions <= 0:
        raise ValueError('Cycle repetitions must be positive')
    enabled = after.enabled - before.enabled
    running = after.running - before.running
    if after.cycles <= 0 or running <= 0 or enabled != running:
        raise RuntimeError('CPU_CYCLES unscheduled/multiplexed/invalid; no cycle result published')
    return dict(core_cycles_per_call=after.cycles / repetitions,
                enabled_ns=enabled, running_ns=running, cycle_repetitions=repetitions)


class CoreCycles:
    def __init__(self, lib):
        self.lib = lib
        lib.conv1x1_cycles_open.argtypes = []
        lib.conv1x1_cycles_open.restype = ctypes.c_int
        for name in ('conv1x1_cycles_begin', 'conv1x1_cycles_end'):
            fn = getattr(lib, name)
            fn.argtypes = [ctypes.c_int, ctypes.POINTER(ctypes.c_uint64)]
            fn.restype = ctypes.c_int
        self.fd = lib.conv1x1_cycles_open()
        if self.fd < 0:
            code = ctypes.get_errno()
            raise RuntimeError('perf_event_open CPU_CYCLES: {}. Hardware cycles are required; '
                               'check host perf permissions, no frequency conversion fallback.'
                               .format(os.strerror(code)))

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        os.close(self.fd)

    def measure(self, fn, seconds):
        # Wall time chooses batch length only, never the reported cycle value.
        repetitions = max(1, min(1048576, math.ceil(0.01 / seconds)))
        before = (ctypes.c_uint64 * 3)()
        after = (ctypes.c_uint64 * 3)()
        wall_start = time.perf_counter_ns()
        cpu_start = time.thread_time_ns()
        if self.lib.conv1x1_cycles_begin(self.fd, before):
            raise OSError(ctypes.get_errno(), 'CPU_CYCLES begin failed')
        try:
            for _ in range(repetitions):
                fn()
        finally:
            if self.lib.conv1x1_cycles_end(self.fd, after):
                raise OSError(ctypes.get_errno(), 'CPU_CYCLES end/read failed')
        cpu_elapsed = time.thread_time_ns() - cpu_start
        wall_elapsed = time.perf_counter_ns() - wall_start
        sample = checked_sample(CounterValue(*before), CounterValue(*after), repetitions)
        sample.update(batch_timing(wall_elapsed, cpu_elapsed, repetitions))
        return sample
