import os, subprocess, re, json, statistics
from pathlib import Path
root=Path(__file__).resolve().parents[4]
out=root/'build/avx2-chunk-packing/rdtsc'
out.mkdir(exist_ok=True)
rows=[]
for repeat in range(3):
 for co in ([4,16,64] if repeat%2==0 else [64,16,4]):
  env=os.environ.copy()
  env.update(PACK_LAYOUT='4',BLOCK_CI='0',TEST_K='3',GAP_CI='512',TEST_CO=str(co),TEST_NI='1',GAP_OFFSET='0',GAP_WO='53')
  n=max(2000,32000//co)
  raw=subprocess.check_output(['taskset','-c','2',str(out.parent/'bench_rdtsc'),str(n)],env=env,universal_newlines=True)
  (out/('co%d_run%d.txt'%(co,repeat))).write_text(raw)
  m=re.search(r'SUMMARY scaled_RDTSC_FLOPs/cycle=([\d.]+) GFLOP/s=([\d.]+) ns=([\d.]+)',raw)
  rows.append(dict(co=co,repeat=repeat,iterations=n,fpc=float(m[1]),gflops=float(m[2]),ns=float(m[3])))
 print('Finished repeat',repeat+1,flush=True)
(out/'results.json').write_text(json.dumps(rows,indent=2))
for co in [4,16,64]:
 a=[r for r in rows if r['co']==co]
 print(co,{t:statistics.median(r[t] for r in a) for t in ['fpc','gflops','ns']},flush=True)
