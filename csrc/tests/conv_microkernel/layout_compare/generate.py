from pathlib import Path
p=Path(__file__).resolve().parent
out=['#include <immintrin.h>\n#include <stddef.h>\n#include "kernels.h"']
names=[]
for kind in ['spatial','channel_nchw','channel_nhwc','channel_nhwc_ci_inner']:
 for s in [1,2]:
  name=kind+'_s'+str(s); names.append((name,s,kind!='spatial', 'nhwc' in kind))
  a=['__attribute__((noinline)) void '+name+'(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){','(void)hi;']
  spatial=kind=='spatial'
  a+=['#pragma GCC unroll 1','for(int o=0;o<co;o+='+('4' if spatial else '16')+'){']
  if not spatial:a+=['#pragma GCC unroll 1','for(int t=0;t<24;t+=6){']
  for i in range(12):a+=['__m256 c%d=_mm256_setzero_ps();'%i]
  if 'ci_inner' in kind:
   a+=['#pragma GCC unroll 3','for(int r=0;r<3;r++){','#pragma GCC unroll 3','for(int k=0;k<3;k++){','#pragma GCC unroll 1','for(int c=0;c<ci;c++){']
  else:
   a+=['#pragma GCC unroll 1','for(int c=0;c<ci;c++){','#pragma GCC unroll 3','for(int r=0;r<3;r++){','#pragma GCC unroll 3','for(int k=0;k<3;k++){']
  if spatial:
   a+=['const float *q=x+((size_t)c*hi+r)*wi+k;']
   for v in range(3):
    if s==1:a+=['__m256 a%d=_mm256_loadu_ps(q+%d);'%(v,v*8)]
    else:
     high='_mm256_loadu_ps(q+%d)'%(v*16+8) if v<2 else '_mm256_maskload_ps(q+40,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0))'
     a+=['__m256 l%d=_mm256_loadu_ps(q+%d),h%d=%s;'%(v,v*16,v,high), '']
     a[-1]='__m256 a%d=_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_shuffle_ps(l%d,h%d,0x88)),0xd8));'%(v,v,v)
   for o in range(4):
    a+=['__m256 w%d=_mm256_broadcast_ss(w+((size_t)(o+%d)*ci+c)*9+r*3+k);'%(o,o)]
    for v in range(3):a+=['c%d=_mm256_fmadd_ps(a%d,w%d,c%d);'%(o*3+v,v,o,o*3+v)]
  else:
   a+=['const float *q=w+(((size_t)r*3+k)*ci+c)*co+o;','__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);']
   for v in range(6):
    idx='((size_t)r*wi+(t+%d)*%d+k)*ci+c'%(v,s) if 'nhwc' in kind else '((size_t)c*hi+r)*wi+(t+%d)*%d+k'%(v,s)
    a+=['__m256 a%d=_mm256_broadcast_ss(x+%s);'%(v,idx)]
    for j in range(2):a+=['c%d=_mm256_fmadd_ps(a%d,w%d,c%d);'%(v*2+j,v,j,v*2+j)]
  a+=['}}}']
  if spatial:
   for o in range(4):
    for v in range(3):a+=['_mm256_storeu_ps(y+(o+%d)*24+%d,c%d);'%(o,v*8,o*3+v)]
  else:
   for v in range(6):
    for j in range(2):a+=['_mm256_storeu_ps(y+(t+%d)*co+o+%d,c%d);'%(v,j*8,v*2+j)]
   a+=['}']
  a+=['}}'];out+=a
header=['typedef void (*kernel)(const float*,const float*,float*,int,int,int,int);','struct variant {const char*name; kernel fn; int stride,channel,nhwc;};','extern struct variant variants[];','extern const int nvariants;']
for name,*_ in names:header+=['void '+name+'(const float*,const float*,float*,int,int,int,int);']
out+=['struct variant variants[]={']+['{"%s",%s,%d,%d,%d},'%(n,n,s,c,h) for n,s,c,h in names]+['};','const int nvariants=8;']
(p/'kernels.c').write_text('\n'.join(out)+'\n');(p/'kernels.h').write_text('\n'.join(header)+'\n')
