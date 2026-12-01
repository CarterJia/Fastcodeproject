import concurrent.futures as cf
import subprocess,csv,statistics,json
from pathlib import Path
p=Path(__file__).resolve().parent/'survey_results'
def one(host):
 remote=(p/(host+'_stage.txt')).read_text().strip();out=[]
 for sh,cfg in [(0,32),(1,28),(2,28),(3,48)]:
  cmd='cd '+remote+' && ONLY_SHAPE=%d ONLY_CFG=%d ROUNDS=11 TARGET_SEC=.05 taskset -c 2 ./bench'%(sh,cfg)
  r=subprocess.run(['ssh','-o','BatchMode=yes','czhou5@'+host+'.ece.local.cmu.edu',cmd],stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=180)
  (p/('%s_recheck_%d.csv'%(host,sh))).write_text(r.stdout)
  (p/('%s_recheck_%d.log'%(host,sh))).write_text(r.stderr)
  if r.returncode:raise RuntimeError(r.stderr)
  rows=list(csv.DictReader(r.stdout.splitlines()))
  m={}
  for name,group in [('baseline',[v for v in rows if v['mode']=='0']),('blocked',[v for v in rows if v['mode']!='0'])]:
   m[name]={key:statistics.median(float(v[key]) for v in group)for key in ['fpc','gflops','ns']}
   m[name]['min_fpc']=min(float(v['fpc'])for v in group);m[name]['max_fpc']=max(float(v['fpc'])for v in group)
  out.append({'shape':sh,'cfg':cfg,'results':m})
 return host,out
with cf.ThreadPoolExecutor(max_workers=3) as ex:
 results=list(ex.map(one,['ece018','ece021','ece023']))
(p/'recheck_summary.json').write_text(json.dumps(results,indent=2))
print(json.dumps(results,indent=2))
