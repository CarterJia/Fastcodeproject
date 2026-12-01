from pathlib import Path
p=Path(__file__).resolve().parent
out=['#include <immintrin.h>\n#include <stddef.h>\n#include "kernels.h"'];names=[]
for ksize in [3,1]:
 for tile in [6,5]:
  for s in [1,2]:
   for method,unroll in [('u1',1),('ordered2',2)]+[('taploop%d'%u,u) for u in [1,2,3,4,6,8,12,16]]+[('taploop_ordered%d'%u,u) for u in [1,2,4,8]]:
    name='t%d_k%d_s%d_%s'%(tile,ksize,s,method);names.append((name,tile,ksize,s,unroll))
    a=['__attribute__((noinline)) void '+name+'(const float*x,const float*w,float*y,int ci,int co,int wi){','#pragma GCC unroll 1','for(int o=0;o<co;o+=16){','#pragma GCC unroll 1','for(int t=0;t<30;t+='+str(tile)+'){']
    for v in range(tile):
     for j in range(2):a+=['__m256 c%d=_mm256_setzero_ps();'%(v*2+j)]
    tap_unroll=1 if method.startswith('taploop') else ksize
    a+=['#pragma GCC unroll '+str(tap_unroll),'for(int r=0;r<'+str(ksize)+';r++){','#pragma GCC unroll '+str(tap_unroll),'for(int k=0;k<'+str(ksize)+';k++){','#pragma GCC unroll '+str(unroll),'for(int c=0;c<ci;c++){']
    a+=['const float*q=w+(size_t)o*'+str(ksize*ksize)+'*ci+(((size_t)r*'+str(ksize)+'+k)*ci+c)*16;','__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);']
    for v in range(tile):
     a+=['__m256 a%d=_mm256_broadcast_ss(x+((size_t)r*wi+(t+%d)*%d+k)*ci+c);'%(v,v,s)]
     for j in range(2):
      n=v*2+j
      if 'ordered' in method:a+=['asm volatile("vfmadd231ps %%2, %%1, %%0" : "+x"(c%d) : "x"(a%d), "x"(w%d) : "memory");'%(n,v,j)]
      else:a+=['c%d=_mm256_fmadd_ps(a%d,w%d,c%d);'%(n,v,j,n)]
    a+=['}}}']
    for v in range(tile):
     for j in range(2):a+=['_mm256_storeu_ps(y+(t+%d)*co+o+%d,c%d);'%(v,j*8,v*2+j)]
    a+=['}}}'];out+=a
header=['typedef void (*kernel)(const float*,const float*,float*,int,int,int);','struct variant {const char*name; kernel fn; int tile,k,stride,unroll;};','extern struct variant variants[];','extern const int nvariants;']
for name,*_ in names:header+=['void '+name+'(const float*,const float*,float*,int,int,int);']
out+=['struct variant variants[]={']+['{"%s",%s,%d,%d,%d,%d},'%(n,n,t,k,s,u)for n,t,k,s,u in names]+['};','const int nvariants=%d;'%len(names)]
(p/'kernels.c').write_text('\n'.join(out)+'\n');(p/'kernels.h').write_text('\n'.join(header)+'\n')

