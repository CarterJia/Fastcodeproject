import csv
from pathlib import Path
p=Path(__file__).resolve().parent
rows=list(csv.DictReader((p/'sweep.csv').open()))
lines=['# Maximum-throughput scheduling sweep on ece023','',
       'Maxima of warmed timed batches, not medians. Each row uses the sample with highest scaled RDTSC FLOPs/cycle; actual-cycle throughput and GHz come from that same sample. Scaled cycles = TSC ticks * 3.2/2.1. NHWC input/output, compact weights, packing excluded; 30 output positions per call. CPU 2. Nine rounds, each batch >=10 ms, 100 warmups. All 672 reference cases and ASan/UBSan passed.','',
       '| k | ci | co | stride | tile | variant | max scaled FLOPs/cycle | actual FLOPs/cycle | GHz |',
       '|---|---|---|---|---|---|---|---|---|']
ids=set()
for sh in [2,4,6,8]:
 for s in [1,2]:
  for tile in [5,6]:
   group=[r for r in rows if int(r['shape'])==sh and int(r['stride'])==s and int(r['tile'])==tile]
   if not group: continue
   r=max(group,key=lambda r:float(r['fpc']));ids.add(int(r['variant']))
   lines.append('| {k} | {ci} | {co} | {stride} | {tile}x16 | {name} | {fpc} | {actual_fpc} | {core_GHz} |'.format(**r))
(p/'MAX_RESULTS.md').write_text('\n'.join(lines)+'\n')
print('\n'.join(lines))
print('VARIANTS='+','.join(map(str,sorted(ids))))
