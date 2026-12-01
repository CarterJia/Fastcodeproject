import csv,json,statistics
from pathlib import Path
p=Path(__file__).resolve().parent
groups={}
for r in csv.DictReader((p/'ece023_recheck.csv').open()):groups.setdefault((int(r['shape']),r['name']),[]).append(r)
med={key:{k:statistics.median(float(r[k])for r in rows)for k in ['ns','fpc','actual_fpc','core_GHz','gflops']}for key,rows in groups.items()}
lines=['# Longer ece023 confirmation','', 'GCC; CPU 2; 11 rounds with >=50ms adaptive batches; 100 warmups per sample. Primary scaled cycle metric = RDTSC ticks * 3.2/2.1. Actual cycles and frequency are supplemental perf counters. Same NHWC/compact-weight inputs and 30-position panel as the main experiment. Packing is excluded. Baselines and candidates rotate order within each round.','', '| convolution | stride | baseline scaled | candidate scaled | candidate actual | candidate GHz | scaled speedup |','|---|---:|---:|---:|---:|---:|---:|']
for sh,label,k,method in [(2,'3x3 ci16/co16',3,'u1'),(4,'3x3 ci64/co64',3,'taploop4'),(6,'3x3 ci512/co64',3,'taploop4'),(8,'1x1 ci128/co16',1,'ordered2')]:
 for s in [1,2]:
  b=med[sh,'t6_k%d_s%d_u1'%(k,s)];r=med[sh,'t6_k%d_s%d_%s'%(k,s,method)]
  lines+=['| %s | %d | %.2f | %.2f | %.2f | %.3f | %.1f%% |'%(label,s,b['fpc'],r['fpc'],r['actual_fpc'],r['core_GHz'],100*(r['fpc']/b['fpc']-1))]
lines+=['','Small ci16 uses the original u1 kernel as the selected approach; rolled taps were also measured and their raw samples are retained. No source changes were made for this confirmation. Every measured variant/shape was scalar-reference checked before timing. These are microkernel/panel results, not full-layer latency.']
(p/'ECE023_RECHECK.md').write_text('\n'.join(lines)+'\n')
(p/'ece023_recheck_summary.json').write_text(json.dumps([dict(shape=sh,name=n,**r)for (sh,n),r in med.items()],indent=2))
print('\n'.join(lines))
