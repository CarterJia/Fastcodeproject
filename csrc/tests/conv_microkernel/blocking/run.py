import os, subprocess, json, re, random
from pathlib import Path
root=Path(__file__).resolve().parents[4]
out=root/'build/avx2-blocking'
exe=str(out/'bench')
def run(k,ci,co,block,n,ni=1):
 env=os.environ.copy()
 env.update(TEST_K=str(k),GAP_CI=str(ci),TEST_CO=str(co),BLOCK_CI=str(block),GAP_PACK='0',TEST_NI=str(ni))
 return subprocess.check_output(['taskset','-c','2',exe,str(n)],env=env,universal_newlines=True)
count=0
for k in [1,3]:
 for ci in [3,33,512]:
  for co in [4,16,64]:
   for block in [8,32,128]:
    run(k,ci,co,block,0,ni=count%3);count+=1
print('Correctness cases passed:',count,flush=True)
rows=[]
cases=[(k,co,b) for k in [1,3] for co in [4,16,64] for b in [0,8,16,32,64,128,512]]
for repeat in range(3):
 random.Random(645+repeat).shuffle(cases)
 for k,co,b in cases:
  n=max(300,16000//co)
  raw=run(k,512,co,b,n)
  (out/('run_%d_k%d_co%d_b%d.txt'%(repeat,k,co,b))).write_text(raw)
  m=re.search(r'SUMMARY FLOPs/cycle=([\d.]+) GFLOP/s=([\d.]+) ns=([\d.]+)',raw)
  rows.append(dict(repeat=repeat,k=k,co=co,block=b,fpc=float(m[1]),gflops=float(m[2]),ns=float(m[3])))
 (out/'results.json').write_text(json.dumps(rows,indent=2))
 print('Completed repeat',repeat+1,flush=True)
