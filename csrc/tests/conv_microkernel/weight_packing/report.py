from pathlib import Path
import csv,json,statistics,math
p=Path(__file__).resolve().parent
data=json.loads((p/'summary.json').read_text())
shapes=[(3,16,3,49),(16,16,320,320),(32,64,160,160),(64,64,80,80),(128,128,40,80),(512,16,5,55),(512,64,3,49),(17,32,3,49),(512,16,3,49),(512,32,3,49),(512,128,3,49),(256,64,3,49),(128,64,3,49),(64,64,3,49)]
lines=['# Compact weight panel experiment','', 'All kernel figures are median FLOPs/scaled cycle (RDTSC ticks * 3.2/2.1). Both stride values are shown as s1 / s2. No packing or layout conversion is included in kernel timing. All 6x16 kernels use NHWC activation input/output. See README for complete method.','']
for host in ['ece023','ece018']:
 for compiler in ['bench','bench_clang']:
  lines+=['## '+host+' / '+('GCC' if compiler=='bench' else 'Clang'),'', '| shape | ci/co | HxW | HWIO | compact only | compact + block32 | compact + block128 | 24x4 control |','|---:|---|---|---:|---:|---:|---:|---:|']
  for sh,(ci,co,h,w) in enumerate(shapes):
   if sh==7:continue
   d={a['name']:a for a in data if a['host']==host and a['compiler']==compiler and a['shape']==sh}
   lines+=['| %d | %d/%d | %dx%d | %s |'%(sh,ci,co,h,w,' | '.join('%.2f / %.2f'%(d[n+'_s1']['fpc'],d[n+'_s2']['fpc'])for n in ['hwio','compact','compact_b32','compact_b128','spatial']))]
  lines+=['']
lines+=['## Weight packing cost (ece023 / GCC)','', 'HWIO to compact panels, warm buffers, SIMD loads/stores, allocation excluded. The full layer weight tensor is packed once per sample. Break-even is packing time divided by the saved time per 24-position panel, rounded up; each stride is compared separately. It is an amortization estimate, not a measured full-layer latency. For co=16 the layouts are identical and this copy can be skipped.','', '| shape | weight KiB | packing us | scaled cycles | read+write GB/s | compact-only break-even panels s1 / s2 |','|---:|---:|---:|---:|---:|---:|']
groups={}
for a in csv.DictReader((p/'ece023_bench_packing.csv').open()):groups.setdefault(int(a['shape']),[]).append(a)
for sh,rows in sorted(groups.items()):
 ci,co,_,_=shapes[sh];m={k:statistics.median(float(a[k])for a in rows)for k in ['ns','scaled_cycles','read_write_GBs']}
 d={a['name']:a for a in data if a['host']=='ece023' and a['compiler']=='bench' and a['shape']==sh}
 b=[]
 for s in [1,2]:
  saving=d['hwio_s'+str(s)]['ns']-d['compact_s'+str(s)]['ns']
  b.append('skip copy' if co==16 else str(math.ceil(m['ns']/saving)) if saving>0 else 'no gain')
 lines+=['| %d | %.1f | %.3f | %.1f | %.2f | %s |'%(sh,ci*co*9*4/1024,m['ns']/1000,m['scaled_cycles'],m['read_write_GBs'],' / '.join(b))]
lines+=['','## Validation and interpretation limits','', '- GCC, Clang, and ASan/UBSan passed 140 scalar-reference/unaligned/output-sentinel cases each. Includes ci=17 to cover reduction-block tails.', '- GCC disassembly has no vector stack references in any of the eight 6x16 variants. Thus a change in accumulator spilling is not the explanation for the GCC packed/unpacked difference.', '- Compact-only changes weight addressing while retaining the same loop nesting and arithmetic order. Blocking additionally changes when partial outputs are loaded/stored; these operations are timed.', '- co=16 already has compact HWIO weights: differences there cannot demonstrate a packing-layout benefit and may reflect generated addressing instructions, cache placement, or measurement variation.', '- Shared-host timing and the requested fixed TSC scaling do not isolate actual core frequency. Use within-run comparisons; these are warm interior panels, not a full-network benchmark.', '- Packing costs assume HWIO source weights, not OIHW source weights; an OIHW-to-panel packer may have a different cost. Fixed inference weights can be prepared once and reused.', '- Raw sample CSVs, machine metadata, GCC assembly, generated kernels, and medians are preserved in this directory. Earlier layout_compare results and production conv.c were not modified.']
(p/'RESULTS.md').write_text('\n'.join(lines)+'\n')
print('\n'.join(lines[:22]))
