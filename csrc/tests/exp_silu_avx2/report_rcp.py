#!/usr/bin/env python3
"""Convert measured core-cycle throughput to the declared 19-FLOP convention."""
import csv
import math
import sys

def report(source, destination):
    reader=csv.DictReader(source)
    expected=['function','variant','count','trials','ns_per_element',
              'cycles_per_element','outputs_per_cycle']
    if reader.fieldnames!=expected:
        raise ValueError('unexpected summary schema')
    writer=csv.writer(destination)
    writer.writerow(['variant','count','trials','ns_per_element','cycles_per_element',
                     'outputs_per_cycle','flops_per_core_cycle','percent_of_19'])
    for r in reader:
        if r['function']!='silu' or r['variant'] not in (
                'rcp_u1','rcp_u4','rcp_u5','rcp_fast_u1','rcp_fast_u4','rcp_fast_u5'):
            continue
        c,p=r['cycles_per_element'],r['outputs_per_cycle']
        if bool(c)!=bool(p): raise ValueError('partial cycle/rate record')
        if c:
            cycles,rate=float(c),float(p)
            if not all(math.isfinite(v) and v>0 for v in (cycles,rate)):
                raise ValueError('invalid measured cycle rate')
            if not math.isclose(cycles*rate,1,rel_tol=1e-7):
                raise ValueError('inconsistent cycle/rate record')
            flops,percent=format(19*rate,'.9g'),format(100*rate,'.9g')
        else:
            flops=percent=''
        writer.writerow([r['variant'],r['count'],r['trials'],r['ns_per_element'],c,p,flops,percent])

if __name__=='__main__':
    try:
        if len(sys.argv)==2:
            with open(sys.argv[1],newline='') as f: report(f,sys.stdout)
        elif len(sys.argv)==1: report(sys.stdin,sys.stdout)
        else: raise ValueError('usage: report_rcp.py [summary.csv]')
    except (ValueError,OSError,csv.Error) as e:
        print('raw-RCP report failed: '+str(e),file=sys.stderr);sys.exit(1)
