import concurrent.futures as cf
import subprocess,json,csv,statistics
from pathlib import Path
ROOT=Path(__file__).resolve().parent
OUT=ROOT/'survey_results';OUT.mkdir(exist_ok=True)
def ssh(h,cmd,timeout=600):
 return subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','czhou5@'+h+'.ece.local.cmu.edu',cmd],stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=timeout)
def one(i):
 h='ece%03d'%i;r=ssh(h,'lscpu; uptime; mktemp -d /tmp/czhou5-stride2-XXXXXX',30)
 (OUT/(h+'_machine.txt')).write_text(r.stdout+r.stderr)
 if r.returncode or 'Xeon(R) Silver' not in r.stdout:return h,'unavailable'
 remote=r.stdout.strip().splitlines()[-1]
 for name in ['bench_linux','bench_clang_linux']:
  r=subprocess.run(['scp',str(ROOT/name),'czhou5@'+h+'.ece.local.cmu.edu:'+remote+'/'+name],stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=60)
  if r.returncode:raise RuntimeError(r.stderr)
 ssh(h,'chmod 700 '+remote+'/bench*',30)
 summary=[]
 for compiler in (['gcc','clang'] if i%2 else ['clang','gcc']):
  exe='bench_linux' if compiler=='gcc' else 'bench_clang_linux'
  cmd='cd '+remote+' && VARIANTS=0,12,24,65,68,75,76,80,81,85,89,90 ROUNDS=9 TARGET_SEC=.02 taskset -c 2 ./'+exe
  r=ssh(h,cmd);(OUT/(h+'_'+compiler+'.csv')).write_text(r.stdout);(OUT/(h+'_'+compiler+'.log')).write_text(r.stderr)
  if r.returncode:raise RuntimeError(h+' '+r.stderr)
  groups={}
  for a in csv.DictReader(r.stdout.splitlines()):groups.setdefault((int(a['shape']),int(a['variant']),a['name']),[]).append(a)
  for (sh,v,n),rows in groups.items():summary.append({'compiler':compiler,'shape':sh,'variant':v,'name':n,'fpc':statistics.median(float(a['fpc'])for a in rows),'ns':statistics.median(float(a['ns'])for a in rows),'gflops':statistics.median(float(a['gflops'])for a in rows)})
  print(h+' '+compiler+' complete',flush=True)
 return h,summary
with cf.ThreadPoolExecutor(max_workers=8) as ex:
 results=list(ex.map(one,range(17,25)))
(OUT/'summary.json').write_text(json.dumps(results,indent=2))
for h,rows in results:
 if isinstance(rows,list):
  best=max((a for a in rows if a['variant']not in [0,12,75,76,89]),key=lambda a:a['fpc'])
  print(h,json.dumps(best),flush=True)
