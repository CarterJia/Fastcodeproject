from pathlib import Path
import re
p=Path(__file__).resolve().parent
variants=[]
for method in ['s1','select','swizzle','reuse','reuse_swizzle','gather','vlperm','vlreuse','zperm','zreuse','compress','creuse']:
    variants.append((method,4,3))
for method in ['s1','swizzle','reuse_swizzle','vlperm','vlreuse','zreuse','creuse']:
    variants.append((method,8,3))
for method in ['s1','vlreuse','reuse_swizzle','zreuse']:
    variants.append((method,16,1))
for method in ['select','swizzle','vlperm','zperm','compress','vlreuse','zreuse','reuse_swizzle','creuse']:
    variants.append(('asm_'+method,8,3))
for method in ['select','swizzle']:
    variants.append(('asm_'+method,4,3))
for method in ['s1','swizzle','vlperm','zreuse','vlreuse','reuse_swizzle']:
    variants.append(('asm_'+method,8,2))
for method in ['s1','swizzle','vlperm']:
    variants.append(('asm_'+method,16,1))
for O,V in [(4,3),(8,3),(8,2)]:
    for method in ['all_swizzle','all_vl','all_z','all_compress']:
        variants.append(('asm_'+method,O,V))
for method in ['s1','swizzle','all_swizzle','vlperm','all_vl','all_z','all_swizzle_mask']:
    variants.append(('asm_'+method,4,4))
for method in ['s1','swizzle','all_swizzle_mask']:
    variants.append(('asm_'+method,4,5))
for O,V in [(8,3),(8,2),(4,3)]:
    variants.append(('asm_all_swizzle_mask',O,V))
for method,O,V in [('all_swizzle_mask',8,3),('all_swizzle',8,3),('swizzle',8,3),('select',4,3),('swizzle',4,3),('all_swizzle_mask',4,4)]:
    variants.append(('asm_'+method+'_imm',O,V))
s=['#include <immintrin.h>','#include <stddef.h>','#include "kernels.h"']
decl=[];meta=[]
for idx,(method,O,V) in enumerate(variants):
    name='%s_o%d_v%d'%(method,O,V)
    controlled=method.startswith('asm_')
    if controlled:method=method[4:]
    immediate=method.endswith('_imm')
    if immediate:method=method[:-4]
    maskshift=method.endswith('_mask')
    if maskshift:method=method[:-5]
    evex=O>4 or V>3 or method.startswith('all_') or method in ['vlperm','vlreuse','zperm','zreuse','compress','creuse']
    target='avx2,fma,avx512f,avx512vl,avx512dq' if evex else 'avx2,fma'
    signature='void %s(const float*x,const float*w,float*y,int ci,int co,int hi,int wi)'%name
    decl.append(signature+';');meta.append('{"%s",%s,%d,%d,%d}'%(name,name,O,V*8,1 if method=='s1' else 2))
    s+=['__attribute__((target("%s"),noinline))'%target,signature+'{','for(int o=0;o<co;o+=%d){'%O]
    for a in range(O):
        for v in range(V):s.append('__m256 a%d_%d=_mm256_setzero_ps();'%(a,v))
    s+=['for(int c=0;c<ci;c++){','#pragma GCC unroll 3','for(int r=0;r<3;r++){','const float *row=x+((size_t)c*hi+r)*wi;']
    def fmas(v,k,var):
        for a in range(O):
            weight='_mm256_broadcast_ss(w+((size_t)(o+%d)*ci+c)*9+r*3+%d)'%(a,k)
            acc='a%d_%d'%(a,v)
            if controlled:s.append('asm volatile("vfmadd231ps %%2,%%1,%%0" : "+v"(%s) : "v"(%s), "v"(%s) : "memory");'%(acc,var,weight))
            else:s.append('%s=_mm256_fmadd_ps(%s,%s,%s);'%(acc,var,weight,acc))
    def loads(v,k,wide=False):
        # Last tap can legally require only 15 of the 16 loaded floats.
        tail=(v==V-1 and k==2)
        off=v*16+k
        if wide:
            return ('(wi==%d ? _mm512_maskz_loadu_ps(0x7fff,row+%d) : _mm512_loadu_ps(row+%d))'%(V*16+1,off,off)) if tail else '_mm512_loadu_ps(row+%d)'%off
        a='_mm256_loadu_ps(row+%d)'%off
        b=('(wi==%d ? _mm256_maskload_ps(row+%d,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+%d))'%(V*16+1,off+8,off+8)) if tail else '_mm256_loadu_ps(row+%d)'%(off+8)
        return a,b
    swizzled=method in ['swizzle','reuse_swizzle','all_swizzle']
    reuse=method in ['reuse','reuse_swizzle','vlreuse','zreuse','creuse']
    if method.startswith('all_'):
        for v in range(V):
            if method in ['all_swizzle','all_vl']:
                a,b=loads(v,0);s+=['__m256 l%d=%s,h%d=%s;'%(v,a,v,b)]
                if method=='all_swizzle':
                    s+=['__m256 e%d=_mm256_shuffle_ps(l%d,h%d,0x88),d%d=_mm256_shuffle_ps(l%d,h%d,0xdd);'%(v,v,v,v,v,v)]
                else:
                    s+=['__m256 e%d=_mm256_permutex2var_ps(l%d,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h%d);'%(v,v,v),'__m256 d%d=_mm256_permutex2var_ps(l%d,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h%d);'%(v,v,v)]
            else:
                s+=['__m512 l%d=%s;'%(v,loads(v,0,True))]
                if method=='all_z':
                    s+=['__m512 split%d=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l%d);'%(v,v),'__m256 e%d=_mm512_castps512_ps256(split%d),d%d=_mm512_extractf32x8_ps(split%d,1);'%(v,v,v,v)]
                else:s+=['__m256 e%d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l%d)),d%d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l%d));'%(v,v,v,v)]
        for k in range(3):
            if k==2:
                for v in range(V):
                    perm='1,4,3,6,5,2,7,0' if swizzled else '1,2,3,4,5,6,7,0'
                    if maskshift:s+=['e%d=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e%d,_mm256_setr_epi32(%s)),0x80,_mm_load_ss(row+%d));'%(v,v,perm,v*16+16)]
                    else:s+=['e%d=_mm256_blend_ps(_mm256_permutevar8x32_ps(e%d,_mm256_setr_epi32(%s)),_mm256_broadcast_ss(row+%d),0x80);'%(v,v,perm,v*16+16)]
            for a in range(O):
                s.append('{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+%d)*ci+c)*9+r*3+%d);'%(a,k))
                for v in range(V):s.append('asm volatile("vfmadd231ps %%2,%%1,%%0" : "+v"(a%d_%d) : "v"(%s%d), "v"(weight) : "memory");'%(a,v,'d' if k==1 else 'e',v))
                s.append('}')
    elif reuse:
        for v in range(V):
            s.append('{')
            if method in ['reuse','reuse_swizzle','vlreuse']:
                a,b=loads(v,0);s+=['__m256 l=%s,h=%s;'%(a,b)]
                if method=='vlreuse':
                    s+=['__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);','__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);']
                else:
                    s+=['__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);']
                    if not swizzled:
                        s+=['e=_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(0,1,4,5,2,3,6,7));','d=_mm256_permutevar8x32_ps(d,_mm256_setr_epi32(0,1,4,5,2,3,6,7));']
            elif method=='zreuse':
                s+=['__m512 l=%s;'%loads(v,0,True),'__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);','__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);']
            else:
                s+=['__m512 l=%s;'%loads(v,0,True),'__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));','__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));']
            fmas(v,0,'e');fmas(v,1,'d')
            # Shift the selected sequence and insert the next even scalar.
            # In swizzled order, lanes represent [0,1,4,5,2,3,6,7].
            perm='1,4,3,6,5,2,7,0' if swizzled else '1,2,3,4,5,6,7,0'
            s+=['__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(%s)),_mm256_broadcast_ss(row+%d),0x80);'%(perm,v*16+16)]
            fmas(v,2,'next');s.append('}')
    else:
        for k in range(3):
            s.append('{')
            for v in range(V):
                if method=='s1':s.append('__m256 x%d=_mm256_loadu_ps(row+%d);'%(v,v*8+k));continue
                if method=='gather':s.append('__m256 x%d=_mm256_i32gather_ps(row+%d,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);'%(v,v*16+k));continue
                if method in ['select','swizzle','vlperm']:
                    a,b=loads(v,k);s.append('__m256 l%d=%s,h%d=%s;'%(v,a,v,b))
                    if method=='vlperm':s.append('__m256 x%d=_mm256_permutex2var_ps(l%d,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h%d);'%(v,v,v))
                    else:
                        s.append('__m256 x%d=_mm256_shuffle_ps(l%d,h%d,0x88);'%(v,v,v))
                        if not swizzled:s.append('x%d=_mm256_permutevar8x32_ps(x%d,_mm256_setr_epi32(0,1,4,5,2,3,6,7));'%(v,v))
                else:
                    s.append('__m512 l%d=%s;'%(v,loads(v,k,True)))
                    val='_mm512_maskz_compress_ps(0x5555,l%d)'%v if method=='compress' else '_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l%d)'%v
                    s.append('__m256 x%d=_mm512_castps512_ps256(%s);'%(v,val))
            for a in range(O):
                s.append('__m256 w%d=_mm256_broadcast_ss(w+((size_t)(o+%d)*ci+c)*9+r*3+%d);'%(a,a,k))
                for v in range(V):
                    if controlled:s.append('asm volatile("vfmadd231ps %%2,%%1,%%0" : "+v"(a%d_%d) : "v"(x%d), "v"(w%d) : "memory");'%(a,v,v,a))
                    else:s.append('a%d_%d=_mm256_fmadd_ps(x%d,w%d,a%d_%d);'%(a,v,v,a,a,v))
            s.append('}')
    s+=['}}']
    for a in range(O):
        for v in range(V):
            val='a%d_%d'%(a,v)
            if swizzled:
                if immediate:val='_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(%s),0xd8))'%val
                else:val='_mm256_permutevar8x32_ps(%s,_mm256_setr_epi32(0,1,4,5,2,3,6,7))'%val
            s.append('_mm256_storeu_ps(y+(size_t)(o+%d)*%d+%d,%s);'%(a,V*8,v*8,val))
    s+=['}}']
source='\n'.join(s)
for base,stride,swizzle in [('s1_o8_v3',1,False),('asm_all_swizzle_mask_imm_o8_v3',2,True),('asm_swizzle_o8_v3',2,True)]:
    start=source.rfind('__attribute__',0,source.index('void '+base+'('))
    body=source[start:];pos=body.index('{');depth=1;end=pos+1
    while depth:
        depth+=(body[end]=='{')-(body[end]=='}');end+=1
    body=body[:end]
    helper=base+'_blocked_helper'
    body=body.replace('void '+base+'(','static void '+helper+'(').replace('int hi,int wi)','int hi,int wi,int c0,int c1)')
    body=body.replace('for(int c=0;c<ci;c++)','for(int c=c0;c<c1;c++)')
    def init(m):
        a,v=map(int,m.groups());load='_mm256_loadu_ps(y+(size_t)(o+%d)*24+%d)'%(a,v*8)
        if swizzle:load='_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(%s),0xd8))'%load
        return '__m256 a%d_%d=c0 ? %s : _mm256_setzero_ps();'%(a,v,load)
    body=re.sub(r'__m256 a(\d+)_(\d+)=_mm256_setzero_ps\(\);',init,body);s.append(body)
    for block in [8,16,32,64,128]:
        name=base+'_b%d'%block
        sig='void %s(const float*x,const float*w,float*y,int ci,int co,int hi,int wi)'%name
        decl.append(sig+';');meta.append('{"%s",%s,8,24,%d}'%(name,name,stride))
        s.append(sig+'{for(int c0=0;c0<ci;c0+=%d){int end=c0+%d;if(end>ci)end=ci;%s(x,w,y,ci,co,hi,wi,c0,end);}}'%(block,block,helper))
for name,stride in [('fixed_s1',1),('fixed_s2',2)]:
    decl.append('void %s(const float*,const float*,float*,int,int,int,int);'%name)
    meta.append('{"%s",%s,8,24,%d}'%(name,name,stride))
s+=['const struct variant variants[]={'+','.join(meta)+'};','const int nvariants=sizeof(variants)/sizeof(variants[0]);']
(p/'kernels.c').write_text('\n'.join(s)+'\n')
(p/'kernels.h').write_text('#pragma once\ntypedef void (*kernel)(const float*,const float*,float*,int,int,int,int);\nstruct variant{const char*name;kernel fn;int oc,tile,stride;};\nextern const struct variant variants[];\nextern const int nvariants;\n'+'\n'.join(decl)+'\n')
a=['.intel_syntax noprefix','.text']
for name,stride in [('fixed_s1',1),('fixed_s2',2)]:
    a+=['.p2align 6','.globl '+name,'.type '+name+', @function',name+':',
        'mov eax,DWORD PTR [rsp+8]','push r12','push r14','push r15',
        'mov r12,rdi','mov r15d,ecx','movsxd r11,eax','shl r11,2',
        'imul r9,r11','sub r9,r11','sub r9,r11','sub r9,r11',
        'imul r10,rcx,36','mov eax,128','kmovw k1,eax',
        'vmovdqa32 ymm31,YMMWORD PTR [rip+.Lshift]',
        '.Louter_'+name+':']
    for reg in range(24):a.append('vxorps ymm%d,ymm%d,ymm%d'%(reg,reg,reg))
    a+=['mov rdi,r12','mov ecx,r15d','.p2align 5','.Lci_'+name+':','mov r14d,3','.p2align 5','.Lrow_'+name+':']
    if stride==2:
        for v in range(3):
            e=24+v;d=27+v
            a+=['vmovups ymm%d,YMMWORD PTR [rdi+%d]'%(e,v*64),'vmovups ymm%d,YMMWORD PTR [rdi+%d]'%(d,v*64+32),
                'vshufps ymm30,ymm%d,ymm%d,0x88'%(e,d),'vshufps ymm%d,ymm%d,ymm%d,0xdd'%(d,e,d),'vmovaps ymm%d,ymm30'%e]
    for k in range(3):
        if stride==1:
            for v in range(3):a.append('vmovups ymm%d,YMMWORD PTR [rdi+%d]'%(24+v,v*32+k*4))
        elif k==2:
            for v in range(3):a+=['vpermps ymm%d,ymm31,ymm%d'%(24+v,24+v),'vbroadcastss ymm%d{k1},DWORD PTR [rdi+%d]'%(24+v,v*64+64)]
        a.append('lea rax,[rsi+%d]'%(k*4))
        for o in range(8):
            a.append('vbroadcastss ymm30,DWORD PTR [rax]')
            for v in range(3):a.append('vfmadd231ps ymm%d,ymm%d,ymm30'%(o*3+v,(27 if stride==2 and k==1 else 24)+v))
            if o<7:a.append('add rax,r10')
    a+=['add rdi,r11','add rsi,12','dec r14d','jnz .Lrow_'+name,'add rdi,r9','dec ecx','jnz .Lci_'+name]
    for o in range(8):
        for v in range(3):
            reg=o*3+v
            if stride==2:a.append('vpermpd ymm%d,ymm%d,0xd8'%(reg,reg))
            a.append('vmovups YMMWORD PTR [rdx+%d],ymm%d'%(o*96+v*32,reg))
    a+=['add rdx,768','lea rax,[r10*8]','sub rax,r10','add rsi,rax','sub r8d,8','jnz .Louter_'+name,
        'vzeroupper','pop r15','pop r14','pop r12','ret','.size '+name+', .-'+name]
a+=['.section .rodata','.p2align 5','.Lshift:','.long 1,4,3,6,5,2,7,0','.section .note.GNU-stack,"",@progbits']
(p/'fixed.S').write_text('\n'.join(a)+'\n')

