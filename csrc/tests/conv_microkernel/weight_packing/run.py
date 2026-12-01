import subprocess,concurrent.futures,csv,json,statistics
from pathlib import Path
p=Path(__file__).resolve().parent
repo='/afs/ece/usr/czhou5/Private/18645/project/Fastcodeproject/csrc/tests/conv_microkernel/weight_packing'
def run(args):
 r=subprocess.run(args,stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=600)
 if r.returncode:raise RuntimeError(str(args)+'\n'+r.stderr)
 return r
for binary in ['bench','bench_clang']:
 run(['scp','czhou5@ece018.ece.local.cmu.edu:'+repo+'/'+binary,str(p/(binary+'_linux'))])
def host(h):
 address='czhou5@'+h+'.ece.local.cmu.edu'
 dest=run(['ssh',address,'mktemp -d /tmp/czhou5-weights-XXXXXX']).stdout.strip()
 (p/(h+'_machine.txt')).write_text(dest+'\n'+run(['ssh',address,'lscpu; uptime']).stdout)
 for b in ['bench','bench_clang']:run(['scp',str(p/(b+'_linux')),address+':'+dest+'/'+b])
 result=[]
 for b in (['bench','bench_clang'] if h=='ece018' else ['bench_clang','bench']):
  r=run(['ssh',address,'cd '+dest+' && chmod 700 '+b+' && PACK_CSV='+b+'_packing.csv ROUNDS=7 TARGET_SEC=.01 taskset -c 2 ./'+b])
  (p/(h+'_'+b+'_packing.csv')).write_text(run(['ssh',address,'cat '+dest+'/'+b+'_packing.csv']).stdout)
  (p/(h+'_'+b+'.csv')).write_text(r.stdout);(p/(h+'_'+b+'.log')).write_text(r.stderr)
  groups={}
  for row in csv.DictReader(r.stdout.splitlines()):groups.setdefault((row['shape'],row['name']),[]).append(row)
  for (sh,name),rows in groups.items():result.append(dict(host=h,compiler=b,shape=int(sh),name=name,**{k:statistics.median(float(a[k])for a in rows)for k in ['ns','fpc','gflops']}))
 return result
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as ex:results=sum(ex.map(host,['ece018','ece023']),[])
(p/'summary.json').write_text(json.dumps(results,indent=2))
for a in results:
 if a['host']=='ece023' and a['compiler']=='bench' and a['shape'] in [1,6]:print(a)
