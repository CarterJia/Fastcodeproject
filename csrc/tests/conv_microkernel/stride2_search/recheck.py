import concurrent.futures as cf
import subprocess,csv,json,statistics
from pathlib import Path
p=Path(__file__).resolve().parent/'survey_results'
def one(host):
 text=(p/(host+'_machine.txt')).read_text();remote=next(line for line in text.splitlines()if line.startswith('/tmp/czhou5-stride2-'))
 cmd='cd '+remote+' && SHAPES=1,4,6 VARIANTS=0,75,76,80,90 ROUNDS=11 TARGET_SEC=.05 taskset -c 2 ./bench_linux'
 r=subprocess.run(['ssh','-o','BatchMode=yes','czhou5@'+host+'.ece.local.cmu.edu',cmd],stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=300)
 (p/(host+'_recheck.csv')).write_text(r.stdout);(p/(host+'_recheck.log')).write_text(r.stderr)
 if r.returncode:raise RuntimeError(r.stderr)
 groups={}
 for a in csv.DictReader(r.stdout.splitlines()):groups.setdefault((a['shape'],a['name']),[]).append(a)
 out=[]
 for (sh,name),rows in groups.items():out.append({'shape':int(sh),'name':name,**{key:statistics.median(float(r[key])for r in rows)for key in ['fpc','gflops','ns']}})
 return host,out
with cf.ThreadPoolExecutor(max_workers=2) as ex:results=list(ex.map(one,['ece021','ece023']))
(p/'recheck_summary.json').write_text(json.dumps(results,indent=2));print(json.dumps(results,indent=2))
