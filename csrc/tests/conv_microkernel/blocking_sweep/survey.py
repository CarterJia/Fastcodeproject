"""Run locally using existing SSH credentials; AFS holds shared binaries."""
import concurrent.futures as cf
import subprocess, json, csv, statistics, os
from pathlib import Path
ROOT=Path(__file__).resolve().parent
REMOTE='/afs/ece/usr/czhou5/Private/18645/project/Fastcodeproject/csrc/tests/conv_microkernel/blocking_sweep'
OUT=ROOT/'survey_results'; OUT.mkdir(exist_ok=True)
def ssh(host,cmd,timeout=600):
    return subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','czhou5@'+host,cmd],stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=timeout)
def probe(i):
    host='ece%03d.ece.local.cmu.edu'%i
    try:
        p=ssh(host,"lscpu; uptime",30)
        (OUT/(host.split('.')[0]+'_cpu.txt')).write_text(p.stdout+p.stderr)
        return host,p.returncode==0 and 'Xeon(R) Silver' in p.stdout
    except Exception as e:
        (OUT/(host.split('.')[0]+'_cpu.txt')).write_text(str(e));return host,False
with cf.ThreadPoolExecutor(max_workers=17) as ex:
    discovered=list(ex.map(probe,range(15,32)))
hosts=[h for h,ok in discovered if ok]
print('Silver hosts: '+', '.join(hosts),flush=True)
(OUT/'hosts.json').write_text(json.dumps(discovered,indent=2))
def medians(path):
    groups={}
    for r in csv.DictReader(path.open()):
        key=tuple(int(r[k]) for k in ['shape','mode','bc','bo','bt'])
        groups.setdefault(key,[]).append(float(r['fpc']))
    return {k:statistics.median(v) for k,v in groups.items()}
def run_host(host):
    short=host.split('.')[0]
    stage=ssh(host,'mktemp -d /tmp/czhou5-blocking-XXXXXX',30)
    if stage.returncode:return short,'STAGING FAILED',stage.stderr
    remote=stage.stdout.strip()
    copy=subprocess.run(['scp',str(ROOT/'bench_linux'),'czhou5@'+host+':'+remote+'/bench'],stdout=subprocess.PIPE,stderr=subprocess.PIPE,universal_newlines=True,timeout=60)
    if copy.returncode:return short,'COPY FAILED',copy.stderr
    ssh(host,'chmod 700 '+remote+'/bench',30)
    (OUT/(short+'_stage.txt')).write_text(remote)
    path=OUT/(short+'_sweep.csv')
    p=ssh(host,'cd '+remote+' && taskset -c 2 ./bench',600)
    path.write_text(p.stdout);(OUT/(short+'_sweep.log')).write_text(p.stderr)
    if p.returncode: return short,'FAILED',p.stderr
    scores=medians(path); chosen=[]
    for sh in range(4):
        key=max((k for k in scores if k[0]==sh and k[1]!=0),key=lambda k:scores[k])
        _,mode,bc,bo,bt=key
        z=1+(mode-1)*20+[8,16,32,64,128].index(bc)*4+([16,64].index(bo))*2+[1,4].index(bt)
        cmd='cd '+remote+' && ONLY_SHAPE=%d ONLY_CFG=%d ROUNDS=9 TARGET_SEC=.03 taskset -c 2 ./bench'%(sh,z)
        q=ssh(host,cmd,240)
        dst=OUT/('%s_confirm_%d.csv'%(short,sh));dst.write_text(q.stdout)
        (OUT/('%s_confirm_%d.log'%(short,sh))).write_text(q.stderr)
        if q.returncode: return short,'CONFIRM FAILED',q.stderr
        result=medians(dst);chosen.append({'shape':sh,'config':list(key[1:]),'sweep_fpc':scores[key],'confirm_fpc':result[key],'baseline_fpc':next(v for k,v in result.items() if k[1]==0)})
    return short,'OK',chosen
with cf.ThreadPoolExecutor(max_workers=max(1,len(hosts))) as ex:
    futures=[ex.submit(run_host,h) for h in hosts]
    results=[]
    for f in cf.as_completed(futures):
        r=f.result();results.append(r);print(json.dumps(r),flush=True)
(OUT/'summary.json').write_text(json.dumps(results,indent=2))
