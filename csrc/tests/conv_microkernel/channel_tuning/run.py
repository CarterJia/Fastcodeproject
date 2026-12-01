import subprocess,concurrent.futures,csv,json,statistics
from pathlib import Path
p=Path(__file__).resolve().parent
repo='/afs/ece/usr/czhou5/Private/18645/project/Fastcodeproject/csrc/tests/conv_microkernel/channel_tuning'
def run(args):
 r=subprocess.run(args,stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=600)
 if r.returncode:raise RuntimeError(str(args)+'\n'+r.stderr)
 return r
for binary in ['bench','bench_clang']:
 run(['scp','czhou5@ece018.ece.local.cmu.edu:'+repo+'/'+binary,str(p/(binary+'_linux'))])
def host(h):
 address='czhou5@'+h+'.ece.local.cmu.edu'
 dest=run(['ssh',address,'mktemp -d /tmp/czhou5-channel-XXXXXX']).stdout.strip()
 (p/(h+'_machine.txt')).write_text(dest+'\n'+run(['ssh',address,'lscpu; uptime']).stdout)
 for b in ['bench','bench_clang']:run(['scp',str(p/(b+'_linux')),address+':'+dest+'/'+b])
 result=[]
 for b in (['bench','bench_clang'] if h=='ece018' else ['bench_clang','bench']):
  r=run(['ssh',address,'cd '+dest+' && chmod 700 '+b+' && COUNTERS=1 SHAPES=2,4,6,8 VARIANTS=0,4,6,7,8,12,14,15,16,20,22,23,24,28,30,31,32,36,40,44,48,52,56,60 ROUNDS=7 TARGET_SEC=.02 taskset -c 2 ./'+b])
  (p/(h+'_'+b+'.csv')).write_text(r.stdout);(p/(h+'_'+b+'.log')).write_text(r.stderr)
  groups={}
  for row in csv.DictReader(r.stdout.splitlines()):groups.setdefault((row['shape'],row['name']),[]).append(row)
  for (sh,name),rows in groups.items():result.append(dict(host=h,compiler=b,shape=int(sh),name=name,**{k:statistics.median(float(a[k])for a in rows)for k in ['ns','fpc','gflops','actual_fpc','core_GHz','instructions_per_output']}))
 return result
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as ex:results=sum(ex.map(host,['ece018','ece023']),[])
(p/'summary.json').write_text(json.dumps(results,indent=2))
for a in results:
 if a['host']=='ece018' and a['compiler']=='bench' and a['shape']==2:print(a)
