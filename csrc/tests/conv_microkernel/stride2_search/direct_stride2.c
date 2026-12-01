/* Experimental direct stride-2 3x3 FP32 microkernel; no input packing.
 * Requires AVX-512F/VL/DQ and FMA (uses 256-bit accumulators).
 * x: ordinary NCHW patch origin, full tensor channel stride hi*wi.
 * Caller provides three valid rows and 49 valid columns from that origin.
 * w: OIHW [co][ci][3][3]. y: contiguous [co][24].
 * ci > 0, co > 0 and divisible by 8. No bias or activation.
 * stride2_direct_block16 includes all partial-sum load/store costs.
 * Extracted verbatim (apart from names) from the tested generator output.
 */
#include <immintrin.h>
#include <stddef.h>
#include "direct_stride2.h"
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void stride2_direct(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a4_2=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a5_2=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a6_2=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
__m256 a7_2=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_shuffle_ps(l0,h0,0x88),d0=_mm256_shuffle_ps(l0,h0,0xdd);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_shuffle_ps(l1,h1,0x88),d1=_mm256_shuffle_ps(l1,h1,0xdd);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 e2=_mm256_shuffle_ps(l2,h2,0x88),d2=_mm256_shuffle_ps(l2,h2,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(d2), "v"(weight) : "memory");
}
e0=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+16));
e1=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+32));
e2=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+48));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e2), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a4_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a4_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a4_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a5_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a5_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a5_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a6_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a6_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a6_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a7_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a7_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a7_2),0xd8)));
}}

__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
static void stride2_reduce_block(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int c0,int c1){
for(int o=0;o<co;o+=8){
__m256 a0_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+0)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a0_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+0)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a0_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+0)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a1_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+1)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a1_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+1)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a1_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+1)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a2_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+2)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a2_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+2)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a2_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+2)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a3_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+3)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a3_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+3)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a3_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+3)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a4_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+4)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a4_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+4)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a4_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+4)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a5_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+5)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a5_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+5)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a5_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+5)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a6_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+6)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a6_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+6)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a6_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+6)*24+16)),0xd8)) : _mm256_setzero_ps();
__m256 a7_0=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+7)*24+0)),0xd8)) : _mm256_setzero_ps();
__m256 a7_1=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+7)*24+8)),0xd8)) : _mm256_setzero_ps();
__m256 a7_2=c0 ? _mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_loadu_ps(y+(size_t)(o+7)*24+16)),0xd8)) : _mm256_setzero_ps();
for(int c=c0;c<c1;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_shuffle_ps(l0,h0,0x88),d0=_mm256_shuffle_ps(l0,h0,0xdd);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_shuffle_ps(l1,h1,0x88),d1=_mm256_shuffle_ps(l1,h1,0xdd);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 e2=_mm256_shuffle_ps(l2,h2,0x88),d2=_mm256_shuffle_ps(l2,h2,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(d2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(d2), "v"(weight) : "memory");
}
e0=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+16));
e1=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+32));
e2=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+48));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e2), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e2), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a4_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a4_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a4_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a5_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a5_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a5_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a6_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a6_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a6_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a7_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a7_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a7_2),0xd8)));
}}

void stride2_direct_block16(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=16){int end=c0+16;if(end>ci)end=ci;stride2_reduce_block(x,w,y,ci,co,hi,wi,c0,end);}}
