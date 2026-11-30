"""Complete Conv1x1 operator comparison, not a C2f/network benchmark. Python 3.11 + CPU PyTorch."""
import argparse
from contextlib import nullcontext
import ctypes
import csv
import json
import os
from pathlib import Path
import platform
import random
import statistics
import sys

import torch
import torch.nn.functional as F
from torch.utils.benchmark import Timer
from cycle_counter import CoreCycles
from layer_diagnostics import sample_spread

PTR = ctypes.POINTER(ctypes.c_float)
SIZE = ctypes.c_size_t


def pointer(t):
    assert t.device.type == 'cpu' and t.dtype == torch.float32 and t.is_contiguous()
    return ctypes.cast(t.data_ptr(), PTR)


class PackedLayer:
    def __init__(self, lib, x, w, mr, kc):
        self.x, self.w, self.mr, self.kc = x, w, mr, kc
        self.ci, self.co = x.shape[1], w.shape[0]
        self.spatial = x.shape[2] * x.shape[3]
        self.y = torch.empty((1, self.co, x.shape[2], x.shape[3]))
        self.pw = torch.empty(((self.co + mr - 1) // mr) * self.ci * mr)
        self.nr = {4: 24, 5: 16, 6: 16, 10: 8}[mr]
        self.scratch = torch.empty(min(kc or self.ci, self.ci) * self.nr)
        self.lib = lib
        self.pack_args = (pointer(w), pointer(self.pw), self.ci, self.co, mr)
        self.forward_args = (pointer(x), pointer(self.pw), pointer(self.y),
                             pointer(self.scratch), self.ci, self.co, self.spatial, mr, kc)
        if lib.conv1x1_layer_pack(*self.pack_args):
            raise RuntimeError('Weight packing rejected dimensions')

    def forward(self):
        return self.lib.conv1x1_layer_packed(*self.forward_args)

    def forward_repack(self):
        status = self.lib.conv1x1_layer_pack(*self.pack_args)
        return status or self.forward()


    def profile(self):
        stats = (ctypes.c_uint64 * 6)()
        status = self.lib.conv1x1_layer_profile(
            pointer(self.x), pointer(self.w), pointer(self.pw), pointer(self.y),
            pointer(self.scratch), self.ci, self.co, self.spatial, self.mr, stats)
        if status:
            raise RuntimeError('Profile traversal or thread CPU clock failed')
        names = ('weight_cpu_ns', 'input_cpu_ns', 'compute_cpu_ns', 'total_cpu_ns',
                 'empty_timer_pair_cpu_ns', 'spatial_tiles')
        return dict(zip(names, stats))


class WeightPackedLayer:
    """Original NCHW input; only weights are packed, no input scratch exists."""
    def __init__(self, lib, x, w, mr, kc=0):
        self.lib, self.x, self.w, self.mr = lib, x, w, mr
        self.ci, self.co = x.shape[1], w.shape[0]
        self.spatial = x.shape[2]*x.shape[3]
        self.y = torch.empty((1, self.co, x.shape[2], x.shape[3]))
        self.pw = torch.empty(((self.co+mr-1)//mr)*self.ci*mr)
        self.pack_args = (pointer(w), pointer(self.pw), self.ci, self.co, mr)
        self.forward_args = (pointer(x), pointer(self.pw), pointer(self.y),
                             self.ci, self.co, self.spatial, mr)
        if lib.conv1x1_layer_pack(*self.pack_args):
            raise RuntimeError('Weight-only packing rejected dimensions')

    def forward(self):
        return self.lib.conv1x1_layer_weight_packed(*self.forward_args)

    def forward_repack(self):
        status = self.lib.conv1x1_layer_pack(*self.pack_args)
        return status or self.forward()


def check_weight_edges(lib):
    for ci in (1, 3, 32, 128, 384, 512):
        for co, spatial in ((1, 1), (4, 23), (4, 24), (5, 25), (5, 15), (6, 16),
                            (7, 17), (10, 8), (11, 9), (11, 33), (20, 48)):
            ax, x = guarded(ci*spatial)
            aw, w = guarded(co*ci)
            x = x.view(1, ci, 1, spatial)
            w = w.view(co, ci, 1, 1)
            x.normal_()
            w.normal_().div_(ci**0.5)
            ref = (w.double().view(co, ci) @ x.double().view(ci, spatial)).view(1, co, 1, spatial)
            original = (x.clone(), w.clone())
            for mr in (5, 6, 10, 4):
                runner = WeightPackedLayer(lib, x, w, mr)
                ay, y = guarded(co*spatial)
                ap, pw = guarded(runner.pw.numel())
                runner.y = y.view(1, co, 1, spatial)
                runner.pw = pw
                runner.pack_args = (pointer(w), pointer(pw), ci, co, mr)
                runner.forward_args = (pointer(x), pointer(pw), pointer(y), ci, co, spatial, mr)
                expected = torch.zeros((co+mr-1)//mr, ci, mr)
                for oc in range(co):
                    expected[oc//mr, :, oc%mr] = w[oc, :, 0, 0]
                for initial in (float('nan'), -777.0):
                    y.fill_(initial)
                    pw.fill_(float('nan'))
                    if runner.forward_repack() or not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                        raise RuntimeError('Weight-only double reference mismatch: '+str((ci, co, spatial, mr)))
                    if not torch.equal(pw, expected.flatten()):
                        raise RuntimeError('Weight-only panel map/mutation mismatch')
                    if not all(guard_ok(a) for a in (ax, aw, ay, ap)):
                        raise RuntimeError('Weight-only guard overwritten')
                    if not torch.equal(x, original[0]) or not torch.equal(w, original[1]):
                        raise RuntimeError('Weight-only source mutation')
    print('# PASS: weight-only four tiles; double reference, exact weight map, tails, overwrite, guards, immutable inputs; no input scratch', flush=True)


class InputPackedLayer:
    """Original [Cout][Cin] weights; no weight packing or weight scratch."""
    def __init__(self, lib, x, w, mr, full=False):
        self.x, self.w, self.lib = x, w, lib
        ci, co = x.shape[1], w.shape[0]
        spatial = x.shape[2] * x.shape[3]
        self.y = torch.empty((1, co, x.shape[2], x.shape[3]))
        self.nr = {4: 24, 5: 16, 6: 16, 10: 8}[mr]
        self.full = full
        panels = (spatial+self.nr-1)//self.nr if full else 1
        self.scratch = torch.empty(panels * ci * self.nr)
        self.forward_args = (pointer(x), pointer(w), pointer(self.y), pointer(self.scratch),
                             ci, co, spatial, mr)

    def forward(self):
        fn = self.lib.conv1x1_layer_input_full_packed if self.full else self.lib.conv1x1_layer_input_packed
        return fn(*self.forward_args)


    def prepare(self):
        x, w, y, packed, ci, co, spatial, mr = self.forward_args
        if self.lib.conv1x1_layer_pack_input_full(x, packed, ci, spatial, mr):
            raise RuntimeError('Full input preparation rejected dimensions')
        self.compute_args = (packed, w, y, ci, co, spatial, mr)

    def compute_prepacked(self):
        return self.lib.conv1x1_layer_compute_input_full(*self.compute_args)


class BothFullLayer:
    """All weight/input preparation precedes all compute; two timing scopes."""
    def __init__(self, lib, x, w, mr):
        self.lib, self.x, self.w, self.mr = lib, x, w, mr
        self.ci, self.co = x.shape[1], w.shape[0]
        self.spatial = x.shape[2]*x.shape[3]
        self.nr = {4:24, 5:16, 6:16, 10:8}[mr]
        self.y = torch.empty((1,self.co,x.shape[2],x.shape[3]))
        self.px = torch.empty(((self.spatial+self.nr-1)//self.nr)*self.ci*self.nr)
        self.pw = torch.empty(((self.co+mr-1)//mr)*self.ci*mr)
        self.bind()

    def bind(self):
        self.compute_args = (pointer(self.px),pointer(self.pw),pointer(self.y),
                             self.ci,self.co,self.spatial,self.mr)
        self.forward_args = (pointer(self.x),pointer(self.w),pointer(self.px),
                             pointer(self.pw),pointer(self.y),self.ci,self.co,self.spatial,self.mr)

    def prepare(self):
        if self.lib.conv1x1_layer_pack(pointer(self.w),pointer(self.pw),self.ci,self.co,self.mr):
            raise RuntimeError('Both-full weight preparation failed')
        if self.lib.conv1x1_layer_pack_input_full(pointer(self.x),pointer(self.px),self.ci,self.spatial,self.mr):
            raise RuntimeError('Both-full input preparation failed')

    def forward(self):
        return self.lib.conv1x1_layer_both_full(*self.forward_args)

    def compute_prepacked(self):
        return self.lib.conv1x1_layer_compute_both_full(*self.compute_args)


def check_both_full_edges(lib):
    for ci in (1,3,32,129,384,512):
        for co, spatial in ((1,1),(4,23),(4,24),(5,25),(6,16),(7,17),(10,8),(11,9),(11,33),(20,48)):
            ax,x=guarded(ci*spatial); aw,w=guarded(co*ci)
            x=x.view(1,ci,1,spatial); w=w.view(co,ci,1,1)
            x.normal_(); w.normal_().div_(ci**0.5)
            original=(x.clone(),w.clone())
            ref=(w.double().view(co,ci) @ x.double().view(ci,spatial)).view(1,co,1,spatial)
            for mr in (5,6,10,4):
                runner=BothFullLayer(lib,x,w,mr)
                apx,px=guarded(runner.px.numel()); apw,pw=guarded(runner.pw.numel()); ay,y=guarded(co*spatial)
                runner.px,runner.pw,runner.y=px,pw,y.view(1,co,1,spatial); runner.bind()
                expected_w=torch.zeros((co+mr-1)//mr,ci,mr)
                for oc in range(co): expected_w[oc//mr,:,oc%mr]=w[oc,:,0,0]
                expected_x=torch.zeros((spatial+runner.nr-1)//runner.nr,ci,runner.nr)
                for t in range(expected_x.shape[0]):
                    start=t*runner.nr; count=min(runner.nr,spatial-start)
                    expected_x[t,:,:count]=x.view(ci,spatial)[:,start:start+count]
                for fn in (runner.forward,runner.compute_prepacked):
                    runner.prepare()
                    for initial in (float('nan'),-777.0):
                        y.fill_(initial)
                        if fn == runner.forward:
                            px.fill_(float('nan')); pw.fill_(float('nan'))
                        if fn() or not torch.allclose(runner.y.double(),ref,atol=1e-4,rtol=1e-4):
                            raise RuntimeError('Both-full reference mismatch: '+str((ci,co,spatial,mr)))
                        if not torch.equal(px,expected_x.flatten()) or not torch.equal(pw,expected_w.flatten()):
                            raise RuntimeError('Both-full panel map or immutability mismatch')
                        if not all(guard_ok(a) for a in (ax,aw,apx,apw,ay)):
                            raise RuntimeError('Both-full guard overwritten')
                        if not torch.equal(x,original[0]) or not torch.equal(w,original[1]):
                            raise RuntimeError('Both-full source mutation')
    print('# PASS: both-full incl/excl, double reference, exact input/weight maps, tails, guards, overwrite and immutability',flush=True)


def guarded(n):
    allocation = torch.full((n + 32,), 12345.0)
    return allocation, allocation[16:-16]


def guard_ok(allocation):
    return bool(torch.all(allocation[:16] == 12345.0) and
                torch.all(allocation[-16:] == 12345.0))


def check_edges(lib, all_tiles=False, profile=False):
    # Independent double reduction checks KC boundaries, all channel/spatial tails,
    # overwrite semantics and guards. Nonzero initial outputs expose bad kb logic.
    for ci in (1, 127, 128, 129, 255, 256, 257, 384, 512):
        for co, spatial in ((1, 1), (4, 23), (4, 24), (5, 15), (5, 24), (5, 25), (6, 16), (7, 17), (10, 8), (11, 9), (11, 33), (20, 48)):
            x = torch.randn(1, ci, 1, spatial)
            w = torch.randn(co, ci, 1, 1) / ci**0.5
            ref = (w.double().view(co, ci) @ x.double().view(ci, spatial)).view(1, co, 1, spatial)
            for mr in ((5, 6, 10, 4) if all_tiles else (5, 6)):
                for kc in ((0,) if mr in (4, 10) else (0, 128, 256)):
                    runner = PackedLayer(lib, x, w, mr, kc)
                    ay, y = guarded(co * spatial)
                    ap, pw = guarded(runner.pw.numel())
                    ax, scratch = guarded(runner.scratch.numel())
                    runner.y = y.view(1, co, 1, spatial)
                    runner.pw, runner.scratch = pw, scratch
                    runner.pack_args = (pointer(w), pointer(pw), ci, co, mr)
                    runner.forward_args = (pointer(x), pointer(pw), pointer(y), pointer(scratch),
                                           ci, co, spatial, mr, kc)
                    if lib.conv1x1_layer_pack(*runner.pack_args):
                        raise RuntimeError('Packing edge case rejected')
                    expected = torch.zeros((co + mr - 1) // mr, ci, mr)
                    for oc in range(co):
                        expected[oc // mr, :, oc % mr] = w[oc, :, 0, 0]
                    if not torch.equal(pw, expected.flatten()):
                        raise RuntimeError('Weight panel map mismatch')
                    original = (x.clone(), w.clone(), pw.clone())
                    for initial in (float('nan'), -777.0):
                        y.fill_(initial)
                        if runner.forward():
                            raise RuntimeError('Forward edge case rejected')
                        if not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                            raise RuntimeError('Double reference mismatch: ' + str((ci, co, spatial, mr, kc)))
                        if profile and kc == 0:
                            y.fill_(initial)
                            runner.profile()
                            if not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                                raise RuntimeError('Profile double reference mismatch')
                        width = runner.nr
                        start = ((spatial - 1) // width) * width
                        chunk = min(kc or ci, ci)
                        begin = ((ci - 1) // chunk) * chunk
                        count = ci - begin
                        expected_input = torch.zeros(count, width)
                        expected_input[:, :spatial-start] = x.view(ci, spatial)[begin:, start:]
                        if not torch.equal(scratch[:count*width].view(count, width), expected_input):
                            raise RuntimeError('Input panel map mismatch')
                        if not all(guard_ok(a) for a in (ay, ap, ax)):
                            raise RuntimeError('Panel/output guard overwritten')
                        if not all(torch.equal(a, b) for a, b in zip((x, w, pw), original)):
                            raise RuntimeError('Input/weight mutation')
    print('# PASS: double reference, KC boundaries, spatial/channel tails, overwrite, panel maps, guards and immutability', flush=True)


def check_input_edges(lib, all_tiles=False):
    for ci in (1, 3, 127, 128, 129, 256, 384, 512):
        for co, spatial in ((1, 1), (4, 23), (4, 24), (5, 25), (5, 15), (6, 16), (7, 17), (10, 8), (11, 9), (11, 33), (12, 32)):
            ax, xflat = guarded(ci * spatial)
            aw, wflat = guarded(co * ci)
            xflat.normal_()
            wflat.normal_().div_(ci**0.5)
            x = xflat.view(1, ci, 1, spatial)
            w = wflat.view(co, ci, 1, 1)
            ref = (w.double().view(co, ci) @ x.double().view(ci, spatial)).view(1, co, 1, spatial)
            original = (x.clone(), w.clone())
            for mr in ((5, 6, 10, 4) if all_tiles else (5, 6)):
                runner = InputPackedLayer(lib, x, w, mr)
                ay, y = guarded(co * spatial)
                ab, scratch = guarded(ci * runner.nr)
                runner.y, runner.scratch = y.view(1, co, 1, spatial), scratch
                runner.forward_args = (pointer(x), pointer(w), pointer(y), pointer(scratch),
                                       ci, co, spatial, mr)
                for initial in (float('nan'), -777.0):
                    y.fill_(initial)
                    if runner.forward() or not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                        raise RuntimeError('Input-only reference mismatch: ' + str((ci, co, spatial, mr)))
                    if not all(guard_ok(a) for a in (ax, aw, ay, ab)):
                        raise RuntimeError('Input-only guard overwritten')
                    if not all(torch.equal(a, b) for a, b in zip((x, w), original)):
                        raise RuntimeError('Input-only input/weight mutation')
                # Scratch contains the last spatial panel, including zeroed tails.
                p = ((spatial - 1) // runner.nr) * runner.nr
                expected = torch.zeros(ci, runner.nr)
                expected[:, :spatial-p] = x.view(ci, spatial)[:, p:]
                if not torch.equal(scratch.view(ci, runner.nr), expected):
                    raise RuntimeError('Input-only packing map mismatch')
    print('# PASS: input-only double reference, channel/spatial tails, packing map, overwrite, guards and immutability', flush=True)


def check_full_input_edges(lib):
    for ci in (1, 3, 127, 128, 129, 256, 384, 512):
        for co, spatial in ((1, 1), (4, 23), (4, 24), (5, 25), (5, 15), (6, 16), (7, 17), (10, 8), (11, 9), (11, 33), (12, 32)):
            ax, xflat = guarded(ci * spatial)
            aw, wflat = guarded(co * ci)
            xflat.normal_()
            wflat.normal_().div_(ci**0.5)
            x = xflat.view(1, ci, 1, spatial)
            w = wflat.view(co, ci, 1, 1)
            ref = (w.double().view(co, ci) @ x.double().view(ci, spatial)).view(1, co, 1, spatial)
            original = (x.clone(), w.clone())
            for mr in (5, 6, 10, 4):
                runner = InputPackedLayer(lib, x, w, mr, full=True)
                ay, y = guarded(co * spatial)
                ab, scratch = guarded(runner.scratch.numel())
                runner.y, runner.scratch = y.view(1, co, 1, spatial), scratch
                runner.forward_args = (pointer(x), pointer(w), pointer(y), pointer(scratch),
                                       ci, co, spatial, mr)
                for initial in (float('nan'), -777.0):
                    y.fill_(initial)
                    if runner.forward() or not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                        raise RuntimeError('Input-only reference mismatch: ' + str((ci, co, spatial, mr)))
                    if not all(guard_ok(a) for a in (ax, aw, ay, ab)):
                        raise RuntimeError('Input-only guard overwritten')
                    if not all(torch.equal(a, b) for a, b in zip((x, w), original)):
                        raise RuntimeError('Input-only input/weight mutation')
                panels = (spatial+runner.nr-1)//runner.nr
                expected = torch.zeros(panels, ci, runner.nr)
                for t in range(panels):
                    start=t*runner.nr
                    count=min(runner.nr, spatial-start)
                    expected[t, :, :count] = x.view(ci, spatial)[:, start:start+count]
                if not torch.equal(scratch, expected.flatten()):
                    raise RuntimeError('Full input packing map mismatch')
                runner.prepare()
                saved_panel = scratch.clone()
                for initial in (float('nan'), -777.0):
                    y.fill_(initial)
                    if runner.compute_prepacked() or not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                        raise RuntimeError('Prepared-input compute double reference mismatch')
                    if not torch.equal(scratch, saved_panel):
                        raise RuntimeError('Prepared-input compute changed panels')
                    if not all(guard_ok(a) for a in (ax, aw, ay, ab)):
                        raise RuntimeError('Prepared-input compute guard overwritten')
                    if not torch.equal(x, original[0]) or not torch.equal(w, original[1]):
                        raise RuntimeError('Prepared-input compute source mutation')
    print('# PASS: whole-input pack double reference, channel/spatial tails, packing map, overwrite, guards and immutability', flush=True)


def profile_shape(runners, reference, trials, label, raw, summary):
    records = []
    for trial in range(trials):
        for runner in runners[trial % len(runners):] + runners[:trial % len(runners)]:
            runner.y.fill_(float('nan'))
            sample = runner.profile()
            if not torch.allclose(runner.y.double(), reference, atol=1e-4, rtol=1e-4):
                raise RuntimeError('Profile model-shape mismatch: ' + label)
            sample.update(layers=label, mr=runner.mr, trial=trial)
            # Empty intervals estimate clock cost only; never subtract it or
            # assert that stage sums equal the uninstrumented operator timing.
            sample['estimated_interval_overhead_cpu_ns'] = (
                sample['empty_timer_pair_cpu_ns'] * (1 + 2*sample['spatial_tiles']))
            records.append(sample)
    raw.writerows(records)
    for mr in (5, 6, 10, 4):
        samples = [r for r in records if r['mr'] == mr]
        row = dict(layers=label, mr=mr)
        for name in ('weight_cpu_ns', 'input_cpu_ns', 'compute_cpu_ns', 'total_cpu_ns',
                     'empty_timer_pair_cpu_ns', 'estimated_interval_overhead_cpu_ns'):
            row[name] = statistics.median(r[name] for r in samples)
        summary.writerow(row)
        print('# PROFILE {} mr={} thread CPU ms: weight={:.4f} input={:.4f} compute={:.4f} instrumented_total={:.4f}; estimated interval clock cost={:.4f} ms'.format(
            label, mr, row['weight_cpu_ns']/1e6, row['input_cpu_ns']/1e6,
            row['compute_cpu_ns']/1e6, row['total_cpu_ns']/1e6,
            row['estimated_interval_overhead_cpu_ns']/1e6), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('library', type=Path)
    parser.add_argument('workloads', type=Path)
    parser.add_argument('results', type=Path)
    selection = parser.add_mutually_exclusive_group()
    selection.add_argument('--all-shapes', action='store_true', help='Run every shape in workloads.tsv')
    selection.add_argument('--c2f', action='store_true', help='Run all C2f cv1/cv2 call identities in workloads.tsv')
    parser.add_argument('--core-cycles', action='store_true', help='Require pinned Linux user CPU_CYCLES; report FLOPs/core-cycle')
    parser.add_argument('--input-only', action='store_true', help='Compare input-only against both-packed/PyTorch; fix KC=0 for every C case')
    parser.add_argument('--all-tiles', action='store_true', help='Compare 5x16/6x16/10x8/4x24, full Cin, weight AND input packing timed each call')
    parser.add_argument('--both-full-compare', action='store_true', help='Both operands fully packed up front: incl/excl packing versus PyTorch')
    parser.add_argument('--prepacked-compare', action='store_true', help='Input packed once outside timing versus packing+compute every call, compared with PyTorch')
    parser.add_argument('--input-full-compare', action='store_true', help='Compare streaming versus whole-input packing; packing timed every call')
    parser.add_argument('--input-only-all', action='store_true', help='Four input-only complete operators versus PyTorch; input packing timed, no weight packing or stage timers')
    parser.add_argument('--weight-only', action='store_true', help='Four complete operators, original input, per-call weight packing timed; no stage timers')
    parser.add_argument('--profile', action='store_true', help='Separate thread-CPU stage diagnostics; requires --all-tiles')
    parser.add_argument('--trials', type=int, default=5)
    parser.add_argument('--min-run-time', type=float, default=0.1)
    args = parser.parse_args()
    if args.trials < 3 or args.min_run_time <= 0:
        parser.error('Require >=3 trials and positive min-run-time')
    if args.all_tiles and args.input_only:
        parser.error('--all-tiles compares both-packed operators; incompatible with --input-only')
    if args.profile and not (args.all_tiles and args.core_cycles):
        parser.error('--profile requires --all-tiles --core-cycles (KC=0)')
    if args.weight_only:
        if args.input_only or args.profile:
            parser.error('--weight-only is incompatible with --input-only/--profile')
        args.all_tiles = True
    if args.prepacked_compare:
        args.input_full_compare = True
    if args.input_full_compare:
        args.input_only_all = True
    if args.input_only_all:
        if args.weight_only or args.profile:
            parser.error('--input-only-all is incompatible with --weight-only/--profile')
        args.all_tiles, args.input_only = True, True
    if args.both_full_compare:
        if args.input_only or args.weight_only or args.profile or args.prepacked_compare:
            parser.error('--both-full-compare is a separate timing mode')
        args.all_tiles = True
    args.results.mkdir(parents=True, exist_ok=True)
    torch.set_num_threads(1)
    torch.set_num_interop_threads(1)
    torch.manual_seed(123)
    if len(os.sched_getaffinity(0)) != 1:
        parser.error('Pin to one CPU with taskset before benchmarking')
    lib = ctypes.CDLL(str(args.library.resolve()), use_errno=True)
    lib.conv1x1_layer_pack.argtypes = [PTR, PTR, SIZE, SIZE, ctypes.c_int]
    lib.conv1x1_layer_pack.restype = ctypes.c_int
    lib.conv1x1_layer_packed.argtypes = [PTR, PTR, PTR, PTR, SIZE, SIZE, SIZE, ctypes.c_int, SIZE]
    lib.conv1x1_layer_packed.restype = ctypes.c_int
    if args.both_full_compare:
        lib.conv1x1_layer_pack_input_full.argtypes = [PTR,PTR,SIZE,SIZE,ctypes.c_int]
        lib.conv1x1_layer_pack_input_full.restype = ctypes.c_int
        lib.conv1x1_layer_compute_both_full.argtypes = [PTR,PTR,PTR,SIZE,SIZE,SIZE,ctypes.c_int]
        lib.conv1x1_layer_compute_both_full.restype = ctypes.c_int
        lib.conv1x1_layer_both_full.argtypes = [PTR,PTR,PTR,PTR,PTR,SIZE,SIZE,SIZE,ctypes.c_int]
        lib.conv1x1_layer_both_full.restype = ctypes.c_int
    if args.weight_only:
        lib.conv1x1_layer_weight_packed.argtypes = [PTR, PTR, PTR, SIZE, SIZE, SIZE, ctypes.c_int]
        lib.conv1x1_layer_weight_packed.restype = ctypes.c_int
    if args.profile:
        lib.conv1x1_layer_profile.argtypes = [PTR, PTR, PTR, PTR, PTR, SIZE, SIZE, SIZE,
                                              ctypes.c_int, ctypes.POINTER(ctypes.c_uint64)]
        lib.conv1x1_layer_profile.restype = ctypes.c_int
    if args.input_only:
        lib.conv1x1_layer_input_packed.argtypes = [PTR, PTR, PTR, PTR, SIZE, SIZE, SIZE, ctypes.c_int]
        lib.conv1x1_layer_input_packed.restype = ctypes.c_int
        lib.conv1x1_layer_input_full_packed.argtypes = lib.conv1x1_layer_input_packed.argtypes
        lib.conv1x1_layer_input_full_packed.restype = ctypes.c_int
        lib.conv1x1_layer_pack_input_full.argtypes = [PTR, PTR, SIZE, SIZE, ctypes.c_int]
        lib.conv1x1_layer_pack_input_full.restype = ctypes.c_int
        lib.conv1x1_layer_compute_input_full.argtypes = [PTR, PTR, PTR, SIZE, SIZE, SIZE, ctypes.c_int]
        lib.conv1x1_layer_compute_input_full.restype = ctypes.c_int
    metadata = dict(python=sys.version, torch=torch.__version__, platform=platform.platform(),
                    affinity=sorted(os.sched_getaffinity(0)), threads=torch.get_num_threads(),
                    interop_threads=torch.get_num_interop_threads(),
                    mkldnn_enabled=torch.backends.mkldnn.enabled,
                    config=torch.__config__.show(), timer='wall time; torch.utils.benchmark.Timer',
                    dtype='float32', layout='contiguous NCHW', bias=False, activation=False,
                    batch=1, stride=1, groups=1, trials=args.trials,
                    min_run_time=args.min_run_time, all_shapes=args.all_shapes, c2f=args.c2f,
                    cycle_timer='pinned per-thread PERF_COUNT_HW_CPU_CYCLES, user only' if args.core_cycles else None,
                    cycle_scope='separate ~10ms batch; complete calls plus Python/ctypes/loop overhead; no overhead subtraction',
                    useful_flops='2*N*Cin*Cout*H*W; FMA=2; excludes padded operations',
                    c_allocations=('output/input scratch preallocated; no packed-weight allocation' if args.input_only_all else 'output/scratch/packed weights preallocated'),
                    torch_allocations='returned output allocated per F.conv2d call',
                    weight_only=args.weight_only,
                    input_packing_timed=not args.weight_only,
                    stage_profile=args.profile,
                    profile_timer="CLOCK_THREAD_CPUTIME_ID, includes kernel, excludes descheduled time; raw intervals include clock overhead",
                    profile_scope="separate full-Cin traversal; Mr5/6 use microkernel entrypoints rather than layer chunk5/6; stage sums are not an exact decomposition of ordinary timing",
                    all_tiles=args.all_tiles,
                    tiles={4: "4x24", 5: "5x16", 6: "6x16", 10: "10x8"},
                    weight_packing_each_call=args.all_tiles and not args.input_only_all,
                    input_only_all=args.input_only_all,
                    input_full_compare=args.input_full_compare,
                    prepacked_compare=args.prepacked_compare,
                    both_full_compare=args.both_full_compare,
                    input_only_comparison=args.input_only,
                    input_only_weights='original contiguous [Cout][Cin]; never packed',
                    input_only_tails='1xNr AVX2 for remaining output channels; bounded temporary spatial tile')
    (args.results / 'torch_environment.json').write_text(json.dumps(metadata, indent=2))
    if args.both_full_compare:
        print('# BOTH PACKING: both_full_included packs ALL weights and input BEFORE compute each call; both_prepacked_compute prepares both ONCE outside timing; full Conv1x1, no stage timers',flush=True)
    if args.prepacked_compare:
        print('# SCOPES: input_prepacked_compute = pack once OUTSIDE timing; input_full_pack = packing+compute EVERY call; PyTorch = full F.conv2d', flush=True)
    print('# Complete Conv1x1 operator, FP32 NCHW, 1 thread, no bias/activation; ' + ('original input, no input packing; weight packing timed EVERY call' if args.weight_only else 'packing scope is method-specific' if args.prepacked_compare or args.both_full_compare else 'input packing ALWAYS timed'), flush=True)
    if args.both_full_compare:
        print('# Four both-packed tiles, all packing up front; included/excluded scopes are distinct',flush=True)
    elif args.prepacked_compare:
        print('# Four input-only tiles, full operator; per-method packing scopes above; no stage timers', flush=True)
    elif args.input_only_all:
        print('# input-only four tiles: original weights, no weight packing/allocation; per-call input packing timed, full Cout/HW traversal; no stage timers', flush=True)
    elif args.weight_only:
        print('# weight-only: 5x16/6x16/10x8/4x24, full Cin, complete Cout/HW traversal, scalar tails; no input scratch or stage timers', flush=True)
    elif args.all_tiles:
        print('# all four tiles, KC=full Cin: weight_each_call ONLY; input AND weight packing timed every invocation', flush=True)
    else:
        print('# weight_once: weights prepared outside timing; weight_each_call: weight packing also timed', flush=True)
    if args.input_only:
        print('# input_only: original weights, no weight packing; all C cases KC=0; 1xNr AVX2 output-channel tails', flush=True)
    print('# C output/scratch allocation excluded; torch F.conv2d includes returned output allocation; Python/ctypes overhead included', flush=True)
    fieldnames = ['layers', 'cin', 'cout', 'h', 'w', 'method', 'mr', 'kc',
                  'trial', 'seconds', 'iqr_seconds', 'number_per_run', 'gflops', 'speedup_vs_torch']
    cycle_fields = ['core_cycles_per_call', 'flops_per_core_cycle', 'cycle_speedup_vs_torch',
                    'cycle_repetitions', 'enabled_ns', 'running_ns',
                    'batch_wall_seconds_per_call', 'batch_thread_cpu_seconds_per_call',
                    'batch_thread_cpu_fraction'] if args.core_cycles else []
    fieldnames += cycle_fields
    profile_fields = ['layers', 'mr', 'trial', 'weight_cpu_ns', 'input_cpu_ns',
                      'compute_cpu_ns', 'total_cpu_ns', 'empty_timer_pair_cpu_ns',
                      'spatial_tiles', 'estimated_interval_overhead_cpu_ns']
    profile_summary_fields = [f for f in profile_fields if f not in ('trial', 'spatial_tiles')]
    stability_fields = ['layers', 'method', 'mr', 'kc', 'wall_min_ms', 'wall_max_ms',
                        'wall_relative_range', 'cycles_min', 'cycles_max', 'cycles_relative_range',
                        'batch_wall_ms', 'batch_thread_cpu_ms', 'batch_thread_cpu_fraction']
    with (args.results / 'layer_stability.csv').open('w', newline='') as stabilityfile, \
            ((args.results / 'layer_profile_raw.csv').open('w', newline='') if args.profile else nullcontext()) as profilefile, \
            ((args.results / 'layer_profile_summary.csv').open('w', newline='') if args.profile else nullcontext()) as profilesummaryfile, \
            (args.results / 'layer_raw.csv').open('w', newline='') as rawfile, \
            (args.results / 'layer_summary.csv').open('w', newline='') as summaryfile, \
            torch.inference_mode(), (CoreCycles(lib) if args.core_cycles else nullcontext()) as counter:
        if counter is not None:
            print('# Core cycles: pinned per-thread hardware event, user only; separate repeated-call batches, no assumed GHz', flush=True)
        if args.both_full_compare:
            check_both_full_edges(lib)
        elif args.input_only_all:
            check_input_edges(lib, all_tiles=True)
            if args.input_full_compare:
                check_full_input_edges(lib)
        elif args.weight_only:
            check_weight_edges(lib)
        else:
            check_edges(lib, args.all_tiles, args.profile)
        stability = csv.DictWriter(stabilityfile, fieldnames=stability_fields)
        stability.writeheader()
        if args.profile:
            profile_raw = csv.DictWriter(profilefile, fieldnames=profile_fields)
            profile_summary = csv.DictWriter(profilesummaryfile, fieldnames=profile_summary_fields)
            profile_raw.writeheader()
            profile_summary.writeheader()
        if args.input_only and not args.input_only_all:
            check_input_edges(lib)
        raw = csv.DictWriter(rawfile, fieldnames=fieldnames)
        raw.writeheader()
        summary = csv.writer(summaryfile)
        header = ['layers', 'cin', 'cout', 'h', 'w', 'method', 'mr', 'kc', 'median_ms', 'gflops', 'speedup_vs_torch']
        if args.core_cycles:
            header += ['median_core_cycles', 'flops_per_core_cycle', 'cycle_speedup_vs_torch']
        if args.profile:
            header += ['wall_range_pct', 'cycles_range_pct', 'batch_cpu_pct']
        summary.writerow(header)
        print(','.join(header), flush=True)
        for line in args.workloads.read_text().splitlines():
            label, n, ci, co, h, w = line.split()
            c2f_names = {str(i) + '.' + op for i in (2, 4, 6, 8, 12, 15, 18, 21) for op in ('cv1', 'cv2')}
            if args.c2f and not any(name in c2f_names for name in label.split('+')):
                continue
            if not args.all_shapes and not args.c2f and label not in ('6.cv1', '12.cv1'):
                continue
            n, ci, co, h, w = map(int, (n, ci, co, h, w))
            if n != 1:
                raise ValueError('Only batch 1 supported')
            x = torch.randn(n, ci, h, w)
            weight = torch.randn(co, ci, 1, 1) / ci**0.5
            ref = (weight.double().view(co, ci) @ x.double().view(ci, h*w)).view(n, co, h, w)
            def pytorch_call():
                return F.conv2d(x, weight, bias=None, stride=1, padding=0)
            if not torch.allclose(pytorch_call().double(), ref, atol=1e-4, rtol=1e-4):
                raise RuntimeError('PyTorch disagrees with double reference: ' + label)
            cases = [('pytorch', 0, 0, pytorch_call)]
            runners = []
            for mr in ((5, 6, 10, 4) if args.all_tiles else (5, 6)):
                if args.both_full_compare:
                    runner=BothFullLayer(lib,x,weight,mr)
                    runners.append(runner)
                    runner.prepare()
                    for method,fn in (('both_prepacked_compute',runner.compute_prepacked),('both_full_included',runner.forward)):
                        runner.y.fill_(float('nan'))
                        if fn() or not torch.allclose(runner.y.double(),ref,atol=1e-4,rtol=1e-4):
                            raise RuntimeError('Both-full model reference mismatch: '+str((label,mr,method)))
                        cases.append((method,mr,0,fn))
                    print('# both buffers {} mr={}: input={} bytes; weights={} bytes'.format(label,mr,runner.px.numel()*4,runner.pw.numel()*4),flush=True)
                    continue
                if args.input_only:
                    runner = InputPackedLayer(lib, x, weight, mr)
                    runners.append(runner)
                    runner.y.fill_(float('nan'))
                    if runner.forward() or not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                        raise RuntimeError('Input-only layer mismatch: ' + str((label, mr)))
                    if not args.prepacked_compare:
                        cases.append(('input_only', mr, 0, runner.forward))
                    if args.input_full_compare:
                        full_runner = InputPackedLayer(lib, x, weight, mr, full=True)
                        runners.append(full_runner)
                        full_runner.y.fill_(float('nan'))
                        if full_runner.forward() or not torch.allclose(full_runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                            raise RuntimeError('Full-input packing mismatch: '+str((label, mr)))
                        cases.append(('input_full_pack', mr, 0, full_runner.forward))
                        if args.prepacked_compare:
                            full_runner.prepare()
                            full_runner.y.fill_(float('nan'))
                            if full_runner.compute_prepacked() or not torch.allclose(full_runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                                raise RuntimeError('Prepacked compute mismatch: '+str((label, mr)))
                            cases.append(('input_prepacked_compute', mr, 0, full_runner.compute_prepacked))
                        print('# input buffer {} mr={}: streaming={} bytes; full={} bytes'.format(
                            label, mr, runner.scratch.numel()*4, full_runner.scratch.numel()*4), flush=True)
                    if args.input_only_all:
                        continue
                for kc in ((0,) if args.input_only or args.all_tiles else (0, 128, 256)):
                    runner = (WeightPackedLayer if args.weight_only else PackedLayer)(lib, x, weight, mr, kc)
                    runners.append(runner)
                    methods = ((('weight_only_each_call' if args.weight_only else 'weight_each_call'), runner.forward_repack),) if args.all_tiles else (('weight_once', runner.forward), ('weight_each_call', runner.forward_repack))
                    for method, fn in methods:
                        runner.y.fill_(float('nan'))
                        if fn() or not torch.allclose(runner.y.double(), ref, atol=1e-4, rtol=1e-4):
                            raise RuntimeError('C layer mismatch: ' + str((label, method, mr, kc)))
                        cases.append((method, mr, kc, fn))
            times = {case[:3]: [] for case in cases}
            cycle_times = {case[:3]: [] for case in cases}
            records = []
            # Rotate order so thermal/frequency drift does not always favor one method.
            random.Random(123).shuffle(cases)
            flops = 2*n*ci*co*h*w
            for trial in range(args.trials):
                for method, mr, kc, fn in cases[trial % len(cases):] + cases[:trial % len(cases)]:
                    measurement = Timer('fn()', globals={'fn': fn}, num_threads=1).blocked_autorange(min_run_time=args.min_run_time)
                    seconds = measurement.median
                    times[(method, mr, kc)].append(seconds)
                    record = dict(layers=label, cin=ci, cout=co, h=h, w=w, method=method,
                                        mr=mr, kc=kc, trial=trial, seconds=seconds,
                                        iqr_seconds=measurement.iqr, number_per_run=measurement.number_per_run,
                                        gflops=flops/seconds/1e9)
                    if counter is not None:
                        sample = counter.measure(fn, seconds)
                        record.update(sample)
                        record['flops_per_core_cycle'] = flops / sample['core_cycles_per_call']
                        cycle_times[(method, mr, kc)].append(sample['core_cycles_per_call'])
                    records.append(record)
            torch_median = statistics.median(times[('pytorch', 0, 0)])
            torch_cycles = statistics.median(cycle_times[('pytorch', 0, 0)]) if counter is not None else None
            for record in records:
                record['speedup_vs_torch'] = torch_median / record['seconds']
                if counter is not None:
                    record['cycle_speedup_vs_torch'] = torch_cycles / record['core_cycles_per_call']
                raw.writerow(record)
            for key, samples in sorted(times.items()):
                seconds = statistics.median(samples)
                row = [label, ci, co, h, w, *key, '{:.4f}'.format(seconds*1e3),
                       '{:.3f}'.format(flops/seconds/1e9), '{:.4f}'.format(torch_median/seconds)]
                if counter is not None:
                    cycles = statistics.median(cycle_times[key])
                    row += ['{:.3f}'.format(cycles), '{:.6f}'.format(flops/cycles),
                            '{:.4f}'.format(torch_cycles/cycles)]
                spread = sample_spread(samples)
                stable = dict(layers=label, method=key[0], mr=key[1], kc=key[2],
                              wall_min_ms=spread['minimum']*1e3, wall_max_ms=spread['maximum']*1e3,
                              wall_relative_range=spread['relative_range'])
                if counter is not None:
                    cycle_spread = sample_spread(cycle_times[key])
                    paired = [r for r in records if (r['method'], r['mr'], r['kc']) == key]
                    stable.update(cycles_min=cycle_spread['minimum'], cycles_max=cycle_spread['maximum'],
                                  cycles_relative_range=cycle_spread['relative_range'],
                                  batch_wall_ms=statistics.median(r['batch_wall_seconds_per_call'] for r in paired)*1e3,
                                  batch_thread_cpu_ms=statistics.median(r['batch_thread_cpu_seconds_per_call'] for r in paired)*1e3,
                                  batch_thread_cpu_fraction=statistics.median(r['batch_thread_cpu_fraction'] for r in paired))
                if args.profile:
                    row += ['{:.2f}'.format(100*stable['wall_relative_range']),
                            '{:.2f}'.format(100*stable['cycles_relative_range']),
                            '{:.2f}'.format(100*stable['batch_thread_cpu_fraction'])]
                stability.writerow(stable)
                summary.writerow(row)
                print(','.join(map(str, row)), flush=True)
            if args.profile:
                profile_shape(runners, ref, args.trials, label, profile_raw, profile_summary)
                profilefile.flush()
                profilesummaryfile.flush()
            stabilityfile.flush()
            rawfile.flush()
            summaryfile.flush()
    print('# Both-full timings: prepared compute excludes BOTH packing costs; included calls pack BOTH operands up front.' if args.both_full_compare else '# Complete Conv1x1 operator timings include all tiles/tails; prepacked compute excludes input packing.' if args.prepacked_compare else '# Complete Conv1x1 operator timings include all tiles/tails and ' + ('per-call weight packing ONLY; original input remains NCHW.' if args.weight_only else 'per-call input packing; KC=0 is unblocked.'), flush=True)


if __name__ == '__main__':
    main()
