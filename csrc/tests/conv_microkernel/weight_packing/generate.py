from pathlib import Path
import re
p=Path(__file__).resolve().parent
old=(p.parent/'layout_compare'/'kernels.c').read_text()
out=['#include <immintrin.h>\n#include <stddef.h>\n#include "kernels.h"']
names=[]
for s in [1,2]:
 name='spatial_s'+str(s)
 out.append(re.search(r'__attribute__\(\(noinline\)\) void '+name+r'\(.*?(?=__attribute__|struct variant)',old,re.S).group(0))
 names.append((name,s,0,0))
for kind,block in [('hwio',0),('compact',0),('compact_b32',32),('compact_b128',128)]:
 for s in [1,2]:
  name=kind+'_s'+str(s);names.append((name,s,1 if kind=='hwio' else 2,1))
  a=['__attribute__((noinline)) void '+name+'(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){','(void)hi;','#pragma GCC unroll 1','for(int o=0;o<co;o+=16){']
  if block:a+=['#pragma GCC unroll 3','for(int r=0;r<3;r++){','#pragma GCC unroll 3','for(int k=0;k<3;k++){','for(int cb=0;cb<ci;cb+='+str(block)+'){','int end=cb+'+str(block)+'<ci?cb+'+str(block)+':ci;']
  a+=['#pragma GCC unroll 1','for(int t=0;t<24;t+=6){']
  for v in range(6):
   for j in range(2):a+=['__m256 c%d=%s;'%(v*2+j,('(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+%d)*co+o+%d)'%(v,j*8)) if block else '_mm256_setzero_ps()')]
  if not block:a+=['#pragma GCC unroll 3','for(int r=0;r<3;r++){','#pragma GCC unroll 3','for(int k=0;k<3;k++){']
  a+=['#pragma GCC unroll 1','for(int c='+('cb;c<end' if block else '0;c<ci')+';c++){']
  idx='(((size_t)r*3+k)*ci+c)*co+o' if kind=='hwio' else '(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16'
  a+=['const float*q=w+'+idx+';','__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);']
  for v in range(6):
   a+=['__m256 a%d=_mm256_broadcast_ss(x+((size_t)r*wi+(t+%d)*%d+k)*ci+c);'%(v,v,s)]
   for j in range(2):a+=['c%d=_mm256_fmadd_ps(a%d,w%d,c%d);'%(v*2+j,v,j,v*2+j)]
  a+=['}' if block else '}}}']
  for v in range(6):
   for j in range(2):a+=['_mm256_storeu_ps(y+(t+%d)*co+o+%d,c%d);'%(v,j*8,v*2+j)]
  a+=['}']
  if block:a+=['}}}']
  a+=['}}'];out+=a
header=['typedef void (*kernel)(const float*,const float*,float*,int,int,int,int);','struct variant {const char*name; kernel fn; int stride,channel,nhwc;};','extern struct variant variants[];','extern const int nvariants;']
for name,*_ in names:header+=['void '+name+'(const float*,const float*,float*,int,int,int,int);']
out+=['struct variant variants[]={']+['{"%s",%s,%d,%d,%d},'%(n,n,s,c,h) for n,s,c,h in names]+['};','const int nvariants=%d;'%len(names)]
(p/'kernels.c').write_text('\n'.join(out)+'\n');(p/'kernels.h').write_text('\n'.join(header)+'\n')
