"""Pure reporting helpers; no Torch, hardware counter or NumPy dependency."""
import math
import statistics


def sample_spread(samples):
    values = list(samples)
    if not values or any(not math.isfinite(x) or x <= 0 for x in values):
        raise ValueError('Require positive finite samples')
    median = statistics.median(values)
    return dict(median=median, minimum=min(values), maximum=max(values),
                relative_range=(max(values)-min(values))/median)


def batch_timing(wall_ns, cpu_ns, repetitions):
    if wall_ns <= 0 or cpu_ns <= 0 or repetitions <= 0:
        raise ValueError('Require positive batch times and repetitions')
    return dict(batch_wall_seconds_per_call=wall_ns/repetitions/1e9,
                batch_thread_cpu_seconds_per_call=cpu_ns/repetitions/1e9,
                batch_thread_cpu_fraction=cpu_ns/wall_ns)
