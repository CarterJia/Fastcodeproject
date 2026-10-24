import os, subprocess, json, re, random
from pathlib import Path
root=Path(__file__).resolve().parents[4]
out=root/'build/avx2-chunk-packing'
exe=str(out/'bench')
def run(layout,ci,co,block,n,ni=1):
 env=os.environ.copy()
 env.update(TEST_K="3",PACK_LAYOUT=str(layout),GAP_CI=str(ci),TEST_CO=str(co),BLOCK_CI=str(block),GAP_PACK='0',TEST_NI=str(ni))
 return subprocess.check_output(['taskset','-c','2',exe,str(n)],env=env,universal_newlines=True)
count=0
for layout in range(5):
 for ci in [3,33,128,512]:
  for co in [4,16]:
   for block in [16,128]:
    run(layout,ci,co,block,0,ni=count%3);count+=1
print('Correctness cases passed:',count,flush=True)
rows=[]
cases=[(layout,co,b) for layout in range(5) for co in [4,16,64] for b in [0,16,32,128]]
for repeat in range(3):
 random.Random(645+repeat).shuffle(cases)
 for layout,co,b in cases:
  n=max(300,16000//co)
  raw=run(layout,512,co,b,n)
  (out/('run_%d_layout%d_co%d_b%d.txt'%(repeat,layout,co,b))).write_text(raw)
  m=re.search(r'SUMMARY FLOPs/cycle=([\d.]+) GFLOP/s=([\d.]+) ns=([\d.]+)',raw)
  rows.append(dict(repeat=repeat,layout=layout,co=co,block=b,fpc=float(m[1]),gflops=float(m[2]),ns=float(m[3])))
 (out/'results.json').write_text(json.dumps(rows,indent=2))
 print('Completed repeat',repeat+1,flush=True)
