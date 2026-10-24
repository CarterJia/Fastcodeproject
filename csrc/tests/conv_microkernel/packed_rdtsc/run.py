import os, subprocess, re, json, random, statistics
from pathlib import Path
root=Path(__file__).resolve().parents[4]
out=root/'build/packed-rdtsc'
cases=[(v,p,c) for v in ['avx2','avx512','avx512_k3'] for p in ([26,32] if v=='avx2' else [50,64]) for c in ([4,16,64] if v=='avx2' else [8,16,64])]
def run(v,p,c,ci,n,ni=1):
 env=os.environ.copy();env.update(PACK_PITCH=str(p),TEST_K='3',GAP_CI=str(ci),TEST_CO=str(c),TEST_NI=str(ni),GAP_OFFSET='0',GAP_WO='53')
 return subprocess.check_output(['taskset','-c','2',str(out/v),str(n)],env=env,universal_newlines=True)
count=0
for v,p,c in cases:
 for ci in [3,33,512]:
  run(v,p,c,ci,0,count%3);count+=1
print('Correctness cases passed',count,flush=True)
rows=[]
for repeat in range(3):
 random.Random(645+repeat).shuffle(cases)
 for v,p,c in cases:
  n=max(1000,16000//c)
  raw=run(v,p,c,512,n)
  (out/('%s_p%d_co%d_r%d.txt'%(v,p,c,repeat))).write_text(raw)
  m=re.search(r'SUMMARY scaled_RDTSC_FLOPs/cycle=([\d.]+) GFLOP/s=([\d.]+) ns=([\d.]+)',raw)
  rows.append(dict(variant=v,pitch=p,co=c,repeat=repeat,iterations=n,fpc=float(m[1]),gflops=float(m[2]),ns=float(m[3])))
 (out/'results.json').write_text(json.dumps(rows,indent=2))
 print('Finished repeat',repeat+1,flush=True)
for v,p,c in sorted(cases):
 a=[r for r in rows if (r['variant'],r['pitch'],r['co'])==(v,p,c)]
 print(v,p,c,*(round(statistics.median(r[t] for r in a),3) for t in ['fpc','gflops','ns']),flush=True)
