#include <immintrin.h>
#include <stddef.h>
#include "kernels.h"
__attribute__((target("avx2,fma"),noinline))
void s1_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 x1=_mm256_loadu_ps(row+8);
__m256 x2=_mm256_loadu_ps(row+16);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 x1=_mm256_loadu_ps(row+9);
__m256 x2=_mm256_loadu_ps(row+17);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 x1=_mm256_loadu_ps(row+10);
__m256 x2=_mm256_loadu_ps(row+18);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma"),noinline))
void select_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma"),noinline))
void swizzle_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma"),noinline))
void reuse_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
e=_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
d=_mm256_permutevar8x32_ps(d,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
e=_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
d=_mm256_permutevar8x32_ps(d,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
e=_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
d=_mm256_permutevar8x32_ps(d,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma"),noinline))
void reuse_swizzle_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma"),noinline))
void gather_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_i32gather_ps(row+0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 x1=_mm256_i32gather_ps(row+16,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 x2=_mm256_i32gather_ps(row+32,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 x0=_mm256_i32gather_ps(row+1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 x1=_mm256_i32gather_ps(row+17,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 x2=_mm256_i32gather_ps(row+33,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 x0=_mm256_i32gather_ps(row+2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 x1=_mm256_i32gather_ps(row+18,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 x2=_mm256_i32gather_ps(row+34,_mm256_setr_epi32(0,2,4,6,8,10,12,14),4);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void vlperm_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void vlreuse_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void zperm_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m512 l0=_mm512_loadu_ps(row+0);
__m256 x0=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 x1=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l1));
__m512 l2=_mm512_loadu_ps(row+32);
__m256 x2=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m512 l0=_mm512_loadu_ps(row+1);
__m256 x0=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l0));
__m512 l1=_mm512_loadu_ps(row+17);
__m256 x1=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l1));
__m512 l2=_mm512_loadu_ps(row+33);
__m256 x2=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m512 l0=_mm512_loadu_ps(row+2);
__m256 x0=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l0));
__m512 l1=_mm512_loadu_ps(row+18);
__m256 x1=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l1));
__m512 l2=(wi==49 ? _mm512_maskz_loadu_ps(0x7fff,row+34) : _mm512_loadu_ps(row+34));
__m256 x2=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void zreuse_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m512 l=_mm512_loadu_ps(row+0);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
}
{
__m512 l=_mm512_loadu_ps(row+32);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void compress_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m512 l0=_mm512_loadu_ps(row+0);
__m256 x0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 x1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1));
__m512 l2=_mm512_loadu_ps(row+32);
__m256 x2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m512 l0=_mm512_loadu_ps(row+1);
__m256 x0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0));
__m512 l1=_mm512_loadu_ps(row+17);
__m256 x1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1));
__m512 l2=_mm512_loadu_ps(row+33);
__m256 x2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
{
__m512 l0=_mm512_loadu_ps(row+2);
__m256 x0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0));
__m512 l1=_mm512_loadu_ps(row+18);
__m256 x1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1));
__m512 l2=(wi==49 ? _mm512_maskz_loadu_ps(0x7fff,row+34) : _mm512_loadu_ps(row+34));
__m256 x2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void creuse_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m512 l=_mm512_loadu_ps(row+0);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
}
{
__m512 l=_mm512_loadu_ps(row+32);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void s1_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 x1=_mm256_loadu_ps(row+8);
__m256 x2=_mm256_loadu_ps(row+16);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 x1=_mm256_loadu_ps(row+9);
__m256 x2=_mm256_loadu_ps(row+17);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 x1=_mm256_loadu_ps(row+10);
__m256 x2=_mm256_loadu_ps(row+18);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void swizzle_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void reuse_swizzle_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a4_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_1);
a5_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_1);
a6_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_1);
a7_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
a4_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_1);
a5_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_1);
a6_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_1);
a7_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
a4_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_1);
a5_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_1);
a6_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_1);
a7_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_1);
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a4_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_2);
a5_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_2);
a6_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_2);
a7_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
a4_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_2);
a5_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_2);
a6_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_2);
a7_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
a4_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_2);
a5_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_2);
a6_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_2);
a7_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void vlperm_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void vlreuse_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a4_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_1);
a5_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_1);
a6_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_1);
a7_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
a4_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_1);
a5_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_1);
a6_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_1);
a7_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
a4_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_1);
a5_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_1);
a6_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_1);
a7_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_1);
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a4_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_2);
a5_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_2);
a6_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_2);
a7_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
a4_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_2);
a5_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_2);
a6_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_2);
a7_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
a4_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_2);
a5_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_2);
a6_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_2);
a7_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void zreuse_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m512 l=_mm512_loadu_ps(row+0);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a4_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_1);
a5_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_1);
a6_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_1);
a7_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
a4_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_1);
a5_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_1);
a6_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_1);
a7_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
a4_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_1);
a5_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_1);
a6_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_1);
a7_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_1);
}
{
__m512 l=_mm512_loadu_ps(row+32);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a4_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_2);
a5_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_2);
a6_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_2);
a7_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
a4_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_2);
a5_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_2);
a6_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_2);
a7_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
a4_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_2);
a5_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_2);
a6_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_2);
a7_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void creuse_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m512 l=_mm512_loadu_ps(row+0);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
a0_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_1);
a1_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_1);
a2_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_1);
a3_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_1);
a4_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_1);
a5_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_1);
a6_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_1);
a7_1=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_1);
a0_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_1);
a1_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_1);
a2_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_1);
a3_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_1);
a4_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_1);
a5_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_1);
a6_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_1);
a7_1=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_1);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
a0_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_1);
a1_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_1);
a2_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_1);
a3_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_1);
a4_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_1);
a5_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_1);
a6_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_1);
a7_1=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_1);
}
{
__m512 l=_mm512_loadu_ps(row+32);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
a0_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_2);
a1_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_2);
a2_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_2);
a3_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_2);
a4_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_2);
a5_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_2);
a6_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_2);
a7_2=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_2);
a0_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_2);
a1_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_2);
a2_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_2);
a3_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_2);
a4_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_2);
a5_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_2);
a6_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_2);
a7_2=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_2);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
a0_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_2);
a1_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_2);
a2_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_2);
a3_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_2);
a4_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_2);
a5_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_2);
a6_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_2);
a7_2=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void s1_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0);
a8_0=_mm256_fmadd_ps(x0,w8,a8_0);
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0);
a9_0=_mm256_fmadd_ps(x0,w9,a9_0);
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0);
a10_0=_mm256_fmadd_ps(x0,w10,a10_0);
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0);
a11_0=_mm256_fmadd_ps(x0,w11,a11_0);
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0);
a12_0=_mm256_fmadd_ps(x0,w12,a12_0);
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0);
a13_0=_mm256_fmadd_ps(x0,w13,a13_0);
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0);
a14_0=_mm256_fmadd_ps(x0,w14,a14_0);
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0);
a15_0=_mm256_fmadd_ps(x0,w15,a15_0);
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1);
a8_0=_mm256_fmadd_ps(x0,w8,a8_0);
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1);
a9_0=_mm256_fmadd_ps(x0,w9,a9_0);
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1);
a10_0=_mm256_fmadd_ps(x0,w10,a10_0);
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1);
a11_0=_mm256_fmadd_ps(x0,w11,a11_0);
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1);
a12_0=_mm256_fmadd_ps(x0,w12,a12_0);
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1);
a13_0=_mm256_fmadd_ps(x0,w13,a13_0);
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1);
a14_0=_mm256_fmadd_ps(x0,w14,a14_0);
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1);
a15_0=_mm256_fmadd_ps(x0,w15,a15_0);
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2);
a8_0=_mm256_fmadd_ps(x0,w8,a8_0);
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2);
a9_0=_mm256_fmadd_ps(x0,w9,a9_0);
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2);
a10_0=_mm256_fmadd_ps(x0,w10,a10_0);
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2);
a11_0=_mm256_fmadd_ps(x0,w11,a11_0);
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2);
a12_0=_mm256_fmadd_ps(x0,w12,a12_0);
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2);
a13_0=_mm256_fmadd_ps(x0,w13,a13_0);
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2);
a14_0=_mm256_fmadd_ps(x0,w14,a14_0);
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2);
a15_0=_mm256_fmadd_ps(x0,w15,a15_0);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,a8_0);
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,a9_0);
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,a10_0);
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,a11_0);
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,a12_0);
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,a13_0);
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,a14_0);
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,a15_0);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void vlreuse_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a8_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0),a8_0);
a9_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0),a9_0);
a10_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0),a10_0);
a11_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0),a11_0);
a12_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0),a12_0);
a13_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0),a13_0);
a14_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0),a14_0);
a15_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0),a15_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
a8_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1),a8_0);
a9_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1),a9_0);
a10_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1),a10_0);
a11_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1),a11_0);
a12_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1),a12_0);
a13_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1),a13_0);
a14_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1),a14_0);
a15_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1),a15_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
a8_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2),a8_0);
a9_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2),a9_0);
a10_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2),a10_0);
a11_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2),a11_0);
a12_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2),a12_0);
a13_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2),a13_0);
a14_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2),a14_0);
a15_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2),a15_0);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,a8_0);
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,a9_0);
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,a10_0);
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,a11_0);
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,a12_0);
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,a13_0);
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,a14_0);
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,a15_0);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void reuse_swizzle_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a8_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0),a8_0);
a9_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0),a9_0);
a10_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0),a10_0);
a11_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0),a11_0);
a12_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0),a12_0);
a13_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0),a13_0);
a14_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0),a14_0);
a15_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0),a15_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
a8_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1),a8_0);
a9_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1),a9_0);
a10_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1),a10_0);
a11_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1),a11_0);
a12_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1),a12_0);
a13_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1),a13_0);
a14_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1),a14_0);
a15_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1),a15_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
a8_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2),a8_0);
a9_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2),a9_0);
a10_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2),a10_0);
a11_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2),a11_0);
a12_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2),a12_0);
a13_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2),a13_0);
a14_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2),a14_0);
a15_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2),a15_0);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,_mm256_permutevar8x32_ps(a8_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,_mm256_permutevar8x32_ps(a9_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,_mm256_permutevar8x32_ps(a10_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,_mm256_permutevar8x32_ps(a11_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,_mm256_permutevar8x32_ps(a12_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,_mm256_permutevar8x32_ps(a13_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,_mm256_permutevar8x32_ps(a14_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,_mm256_permutevar8x32_ps(a15_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void zreuse_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m512 l=_mm512_loadu_ps(row+0);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
a0_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0),a0_0);
a1_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0),a1_0);
a2_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0),a2_0);
a3_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0),a3_0);
a4_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0),a4_0);
a5_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0),a5_0);
a6_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0),a6_0);
a7_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0),a7_0);
a8_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0),a8_0);
a9_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0),a9_0);
a10_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0),a10_0);
a11_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0),a11_0);
a12_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0),a12_0);
a13_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0),a13_0);
a14_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0),a14_0);
a15_0=_mm256_fmadd_ps(e,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0),a15_0);
a0_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1),a0_0);
a1_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1),a1_0);
a2_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1),a2_0);
a3_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1),a3_0);
a4_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1),a4_0);
a5_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1),a5_0);
a6_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1),a6_0);
a7_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1),a7_0);
a8_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1),a8_0);
a9_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1),a9_0);
a10_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1),a10_0);
a11_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1),a11_0);
a12_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1),a12_0);
a13_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1),a13_0);
a14_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1),a14_0);
a15_0=_mm256_fmadd_ps(d,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1),a15_0);
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
a0_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2),a0_0);
a1_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2),a1_0);
a2_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2),a2_0);
a3_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2),a3_0);
a4_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2),a4_0);
a5_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2),a5_0);
a6_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2),a6_0);
a7_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2),a7_0);
a8_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2),a8_0);
a9_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2),a9_0);
a10_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2),a10_0);
a11_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2),a11_0);
a12_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2),a12_0);
a13_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2),a13_0);
a14_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2),a14_0);
a15_0=_mm256_fmadd_ps(next,_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2),a15_0);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,a8_0);
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,a9_0);
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,a10_0);
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,a11_0);
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,a12_0);
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,a13_0);
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,a14_0);
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,a15_0);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_select_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_swizzle_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_vlperm_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_zperm_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m512 l0=_mm512_loadu_ps(row+0);
__m256 x0=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 x1=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l1));
__m512 l2=_mm512_loadu_ps(row+32);
__m256 x2=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m512 l0=_mm512_loadu_ps(row+1);
__m256 x0=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l0));
__m512 l1=_mm512_loadu_ps(row+17);
__m256 x1=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l1));
__m512 l2=_mm512_loadu_ps(row+33);
__m256 x2=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m512 l0=_mm512_loadu_ps(row+2);
__m256 x0=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l0));
__m512 l1=_mm512_loadu_ps(row+18);
__m256 x1=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l1));
__m512 l2=(wi==49 ? _mm512_maskz_loadu_ps(0x7fff,row+34) : _mm512_loadu_ps(row+34));
__m256 x2=_mm512_castps512_ps256(_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,0,0,0,0,0,0,0,0),l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_compress_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m512 l0=_mm512_loadu_ps(row+0);
__m256 x0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 x1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1));
__m512 l2=_mm512_loadu_ps(row+32);
__m256 x2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m512 l0=_mm512_loadu_ps(row+1);
__m256 x0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0));
__m512 l1=_mm512_loadu_ps(row+17);
__m256 x1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1));
__m512 l2=_mm512_loadu_ps(row+33);
__m256 x2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m512 l0=_mm512_loadu_ps(row+2);
__m256 x0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0));
__m512 l1=_mm512_loadu_ps(row+18);
__m256 x1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1));
__m512 l2=(wi==49 ? _mm512_maskz_loadu_ps(0x7fff,row+34) : _mm512_loadu_ps(row+34));
__m256 x2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_vlreuse_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_zreuse_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m512 l=_mm512_loadu_ps(row+0);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m512 l=_mm512_loadu_ps(row+32);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_reuse_swizzle_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m256 l=_mm256_loadu_ps(row+32),h=_mm256_loadu_ps(row+40);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_creuse_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m512 l=_mm512_loadu_ps(row+0);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m512 l=_mm512_loadu_ps(row+32);
__m256 e=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l));
__m256 d=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l));
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma"),noinline))
void asm_select_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma"),noinline))
void asm_swizzle_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_s1_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 x1=_mm256_loadu_ps(row+8);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 x1=_mm256_loadu_ps(row+9);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 x1=_mm256_loadu_ps(row+10);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_swizzle_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=(wi==33 ? _mm256_maskload_ps(row+26,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+26));
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_vlperm_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+18),h1=(wi==33 ? _mm256_maskload_ps(row+26,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+26));
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_zreuse_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m512 l=_mm512_loadu_ps(row+0);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m512 l=_mm512_loadu_ps(row+16);
__m512 split=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l);
__m256 e=_mm512_castps512_ps256(split),d=_mm512_extractf32x8_ps(split,1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_vlreuse_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_permutex2var_ps(l,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h);
__m256 d=_mm256_permutex2var_ps(l,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_reuse_swizzle_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l=_mm256_loadu_ps(row+0),h=_mm256_loadu_ps(row+8);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
{
__m256 l=_mm256_loadu_ps(row+16),h=_mm256_loadu_ps(row+24);
__m256 e=_mm256_shuffle_ps(l,h,0x88),d=_mm256_shuffle_ps(l,h,0xdd);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1)) : "memory");
__m256 next=_mm256_blend_ps(_mm256_permutevar8x32_ps(e,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2)) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(next), "v"(_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2)) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_s1_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,a8_0);
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,a9_0);
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,a10_0);
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,a11_0);
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,a12_0);
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,a13_0);
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,a14_0);
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,a15_0);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_swizzle_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=(wi==17 ? _mm256_maskload_ps(row+10,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+10));
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,_mm256_permutevar8x32_ps(a8_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,_mm256_permutevar8x32_ps(a9_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,_mm256_permutevar8x32_ps(a10_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,_mm256_permutevar8x32_ps(a11_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,_mm256_permutevar8x32_ps(a12_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,_mm256_permutevar8x32_ps(a13_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,_mm256_permutevar8x32_ps(a14_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,_mm256_permutevar8x32_ps(a15_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_vlperm_o16_v1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=16){
__m256 a0_0=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a8_0=_mm256_setzero_ps();
__m256 a9_0=_mm256_setzero_ps();
__m256 a10_0=_mm256_setzero_ps();
__m256 a11_0=_mm256_setzero_ps();
__m256 a12_0=_mm256_setzero_ps();
__m256 a13_0=_mm256_setzero_ps();
__m256 a14_0=_mm256_setzero_ps();
__m256 a15_0=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=(wi==17 ? _mm256_maskload_ps(row+10,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+10));
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
__m256 w8=_mm256_broadcast_ss(w+((size_t)(o+8)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a8_0) : "v"(x0), "v"(w8) : "memory");
__m256 w9=_mm256_broadcast_ss(w+((size_t)(o+9)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a9_0) : "v"(x0), "v"(w9) : "memory");
__m256 w10=_mm256_broadcast_ss(w+((size_t)(o+10)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a10_0) : "v"(x0), "v"(w10) : "memory");
__m256 w11=_mm256_broadcast_ss(w+((size_t)(o+11)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a11_0) : "v"(x0), "v"(w11) : "memory");
__m256 w12=_mm256_broadcast_ss(w+((size_t)(o+12)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a12_0) : "v"(x0), "v"(w12) : "memory");
__m256 w13=_mm256_broadcast_ss(w+((size_t)(o+13)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a13_0) : "v"(x0), "v"(w13) : "memory");
__m256 w14=_mm256_broadcast_ss(w+((size_t)(o+14)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a14_0) : "v"(x0), "v"(w14) : "memory");
__m256 w15=_mm256_broadcast_ss(w+((size_t)(o+15)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a15_0) : "v"(x0), "v"(w15) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*8+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+1)*8+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+2)*8+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+3)*8+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+4)*8+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+5)*8+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+6)*8+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+7)*8+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+8)*8+0,a8_0);
_mm256_storeu_ps(y+(size_t)(o+9)*8+0,a9_0);
_mm256_storeu_ps(y+(size_t)(o+10)*8+0,a10_0);
_mm256_storeu_ps(y+(size_t)(o+11)*8+0,a11_0);
_mm256_storeu_ps(y+(size_t)(o+12)*8+0,a12_0);
_mm256_storeu_ps(y+(size_t)(o+13)*8+0,a13_0);
_mm256_storeu_ps(y+(size_t)(o+14)*8+0,a14_0);
_mm256_storeu_ps(y+(size_t)(o+15)*8+0,a15_0);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_vl_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 d0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 d1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 e2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 d2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h2);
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_z_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m512 l0=_mm512_loadu_ps(row+0);
__m512 split0=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l0);
__m256 e0=_mm512_castps512_ps256(split0),d0=_mm512_extractf32x8_ps(split0,1);
__m512 l1=_mm512_loadu_ps(row+16);
__m512 split1=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l1);
__m256 e1=_mm512_castps512_ps256(split1),d1=_mm512_extractf32x8_ps(split1,1);
__m512 l2=_mm512_loadu_ps(row+32);
__m512 split2=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l2);
__m256 e2=_mm512_castps512_ps256(split2),d2=_mm512_extractf32x8_ps(split2,1);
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_compress_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m512 l0=_mm512_loadu_ps(row+0);
__m256 e0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0)),d0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 e1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1)),d1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l1));
__m512 l2=_mm512_loadu_ps(row+32);
__m256 e2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2)),d2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l2));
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_vl_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
__m256 e0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 d0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 d1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 e2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 d2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h2);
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_z_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
__m512 l0=_mm512_loadu_ps(row+0);
__m512 split0=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l0);
__m256 e0=_mm512_castps512_ps256(split0),d0=_mm512_extractf32x8_ps(split0,1);
__m512 l1=_mm512_loadu_ps(row+16);
__m512 split1=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l1);
__m256 e1=_mm512_castps512_ps256(split1),d1=_mm512_extractf32x8_ps(split1,1);
__m512 l2=_mm512_loadu_ps(row+32);
__m512 split2=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l2);
__m256 e2=_mm512_castps512_ps256(split2),d2=_mm512_extractf32x8_ps(split2,1);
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_compress_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
__m512 l0=_mm512_loadu_ps(row+0);
__m256 e0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0)),d0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 e1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1)),d1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l1));
__m512 l2=_mm512_loadu_ps(row+32);
__m256 e2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l2)),d2=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l2));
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_shuffle_ps(l0,h0,0x88),d0=_mm256_shuffle_ps(l0,h0,0xdd);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_shuffle_ps(l1,h1,0x88),d1=_mm256_shuffle_ps(l1,h1,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_vl_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 d0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 d1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h1);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_z_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m512 l0=_mm512_loadu_ps(row+0);
__m512 split0=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l0);
__m256 e0=_mm512_castps512_ps256(split0),d0=_mm512_extractf32x8_ps(split0,1);
__m512 l1=_mm512_loadu_ps(row+16);
__m512 split1=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l1);
__m256 e1=_mm512_castps512_ps256(split1),d1=_mm512_extractf32x8_ps(split1,1);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_compress_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m512 l0=_mm512_loadu_ps(row+0);
__m256 e0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l0)),d0=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l0));
__m512 l1=_mm512_loadu_ps(row+16);
__m256 e1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0x5555,l1)),d1=_mm512_castps512_ps256(_mm512_maskz_compress_ps(0xaaaa,l1));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,a7_1);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_s1_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 x1=_mm256_loadu_ps(row+8);
__m256 x2=_mm256_loadu_ps(row+16);
__m256 x3=_mm256_loadu_ps(row+24);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 x1=_mm256_loadu_ps(row+9);
__m256 x2=_mm256_loadu_ps(row+17);
__m256 x3=_mm256_loadu_ps(row+25);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 x1=_mm256_loadu_ps(row+10);
__m256 x2=_mm256_loadu_ps(row+18);
__m256 x3=_mm256_loadu_ps(row+26);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,a0_3);
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,a1_3);
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,a2_3);
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,a3_3);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_swizzle_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 x3=_mm256_shuffle_ps(l3,h3,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 l3=_mm256_loadu_ps(row+49),h3=_mm256_loadu_ps(row+57);
__m256 x3=_mm256_shuffle_ps(l3,h3,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=_mm256_loadu_ps(row+42);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 l3=_mm256_loadu_ps(row+50),h3=(wi==65 ? _mm256_maskload_ps(row+58,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+58));
__m256 x3=_mm256_shuffle_ps(l3,h3,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,_mm256_permutevar8x32_ps(a0_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,_mm256_permutevar8x32_ps(a1_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,_mm256_permutevar8x32_ps(a2_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,_mm256_permutevar8x32_ps(a3_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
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
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 e3=_mm256_shuffle_ps(l3,h3,0x88),d3=_mm256_shuffle_ps(l3,h3,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(d3), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
e3=_mm256_blend_ps(_mm256_permutevar8x32_ps(e3,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+64),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,_mm256_permutevar8x32_ps(a0_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,_mm256_permutevar8x32_ps(a1_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,_mm256_permutevar8x32_ps(a2_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,_mm256_permutevar8x32_ps(a3_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_vlperm_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 x3=_mm256_permutex2var_ps(l3,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h3);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 l3=_mm256_loadu_ps(row+49),h3=_mm256_loadu_ps(row+57);
__m256 x3=_mm256_permutex2var_ps(l3,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h3);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 l2=_mm256_loadu_ps(row+34),h2=_mm256_loadu_ps(row+42);
__m256 x2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 l3=_mm256_loadu_ps(row+50),h3=(wi==65 ? _mm256_maskload_ps(row+58,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+58));
__m256 x3=_mm256_permutex2var_ps(l3,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h3);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,a0_3);
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,a1_3);
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,a2_3);
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,a3_3);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_vl_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h0);
__m256 d0=_mm256_permutex2var_ps(l0,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h0);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h1);
__m256 d1=_mm256_permutex2var_ps(l1,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h1);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 e2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h2);
__m256 d2=_mm256_permutex2var_ps(l2,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h2);
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 e3=_mm256_permutex2var_ps(l3,_mm256_setr_epi32(0,2,4,6,8,10,12,14),h3);
__m256 d3=_mm256_permutex2var_ps(l3,_mm256_setr_epi32(1,3,5,7,9,11,13,15),h3);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(d3), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
e3=_mm256_blend_ps(_mm256_permutevar8x32_ps(e3,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+64),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,a0_3);
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,a1_3);
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,a2_3);
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,a3_3);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_z_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m512 l0=_mm512_loadu_ps(row+0);
__m512 split0=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l0);
__m256 e0=_mm512_castps512_ps256(split0),d0=_mm512_extractf32x8_ps(split0,1);
__m512 l1=_mm512_loadu_ps(row+16);
__m512 split1=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l1);
__m256 e1=_mm512_castps512_ps256(split1),d1=_mm512_extractf32x8_ps(split1,1);
__m512 l2=_mm512_loadu_ps(row+32);
__m512 split2=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l2);
__m256 e2=_mm512_castps512_ps256(split2),d2=_mm512_extractf32x8_ps(split2,1);
__m512 l3=_mm512_loadu_ps(row+48);
__m512 split3=_mm512_permutexvar_ps(_mm512_setr_epi32(0,2,4,6,8,10,12,14,1,3,5,7,9,11,13,15),l3);
__m256 e3=_mm512_castps512_ps256(split3),d3=_mm512_extractf32x8_ps(split3,1);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(d3), "v"(weight) : "memory");
}
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+48),0x80);
e3=_mm256_blend_ps(_mm256_permutevar8x32_ps(e3,_mm256_setr_epi32(1,2,3,4,5,6,7,0)),_mm256_broadcast_ss(row+64),0x80);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,a0_3);
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,a1_3);
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,a2_3);
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,a3_3);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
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
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 e3=_mm256_shuffle_ps(l3,h3,0x88),d3=_mm256_shuffle_ps(l3,h3,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(d3), "v"(weight) : "memory");
}
e0=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+16));
e1=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+32));
e2=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+48));
e3=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e3,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+64));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,_mm256_permutevar8x32_ps(a0_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,_mm256_permutevar8x32_ps(a1_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,_mm256_permutevar8x32_ps(a2_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,_mm256_permutevar8x32_ps(a3_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_s1_o4_v5(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a0_4=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a1_4=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a2_4=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
__m256 a3_4=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 x1=_mm256_loadu_ps(row+8);
__m256 x2=_mm256_loadu_ps(row+16);
__m256 x3=_mm256_loadu_ps(row+24);
__m256 x4=_mm256_loadu_ps(row+32);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(x4), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(x4), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(x4), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(x4), "v"(w3) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 x1=_mm256_loadu_ps(row+9);
__m256 x2=_mm256_loadu_ps(row+17);
__m256 x3=_mm256_loadu_ps(row+25);
__m256 x4=_mm256_loadu_ps(row+33);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(x4), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(x4), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(x4), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(x4), "v"(w3) : "memory");
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 x1=_mm256_loadu_ps(row+10);
__m256 x2=_mm256_loadu_ps(row+18);
__m256 x3=_mm256_loadu_ps(row+26);
__m256 x4=_mm256_loadu_ps(row+34);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(x4), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(x4), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(x4), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(x4), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*40+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*40+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*40+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+0)*40+24,a0_3);
_mm256_storeu_ps(y+(size_t)(o+0)*40+32,a0_4);
_mm256_storeu_ps(y+(size_t)(o+1)*40+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*40+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*40+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+1)*40+24,a1_3);
_mm256_storeu_ps(y+(size_t)(o+1)*40+32,a1_4);
_mm256_storeu_ps(y+(size_t)(o+2)*40+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*40+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*40+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+2)*40+24,a2_3);
_mm256_storeu_ps(y+(size_t)(o+2)*40+32,a2_4);
_mm256_storeu_ps(y+(size_t)(o+3)*40+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*40+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*40+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+3)*40+24,a3_3);
_mm256_storeu_ps(y+(size_t)(o+3)*40+32,a3_4);
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_swizzle_o4_v5(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a0_4=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a1_4=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a2_4=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
__m256 a3_4=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 x3=_mm256_shuffle_ps(l3,h3,0x88);
__m256 l4=_mm256_loadu_ps(row+64),h4=_mm256_loadu_ps(row+72);
__m256 x4=_mm256_shuffle_ps(l4,h4,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(x4), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(x4), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(x4), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(x4), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 l3=_mm256_loadu_ps(row+49),h3=_mm256_loadu_ps(row+57);
__m256 x3=_mm256_shuffle_ps(l3,h3,0x88);
__m256 l4=_mm256_loadu_ps(row+65),h4=_mm256_loadu_ps(row+73);
__m256 x4=_mm256_shuffle_ps(l4,h4,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(x4), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(x4), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(x4), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(x4), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=_mm256_loadu_ps(row+42);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 l3=_mm256_loadu_ps(row+50),h3=_mm256_loadu_ps(row+58);
__m256 x3=_mm256_shuffle_ps(l3,h3,0x88);
__m256 l4=_mm256_loadu_ps(row+66),h4=(wi==81 ? _mm256_maskload_ps(row+74,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+74));
__m256 x4=_mm256_shuffle_ps(l4,h4,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(x3), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(x4), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(x3), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(x4), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(x3), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(x4), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(x3), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(x4), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*40+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+24,_mm256_permutevar8x32_ps(a0_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+32,_mm256_permutevar8x32_ps(a0_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+24,_mm256_permutevar8x32_ps(a1_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+32,_mm256_permutevar8x32_ps(a1_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+24,_mm256_permutevar8x32_ps(a2_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+32,_mm256_permutevar8x32_ps(a2_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+24,_mm256_permutevar8x32_ps(a3_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+32,_mm256_permutevar8x32_ps(a3_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_o4_v5(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a0_4=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a1_4=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a2_4=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
__m256 a3_4=_mm256_setzero_ps();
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
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 e3=_mm256_shuffle_ps(l3,h3,0x88),d3=_mm256_shuffle_ps(l3,h3,0xdd);
__m256 l4=_mm256_loadu_ps(row+64),h4=_mm256_loadu_ps(row+72);
__m256 e4=_mm256_shuffle_ps(l4,h4,0x88),d4=_mm256_shuffle_ps(l4,h4,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(d3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(d4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(d3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(d4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(d3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(d4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(d3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(d4), "v"(weight) : "memory");
}
e0=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+16));
e1=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+32));
e2=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+48));
e3=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e3,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+64));
e4=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e4,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+80));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_4) : "v"(e4), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_4) : "v"(e4), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*40+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+24,_mm256_permutevar8x32_ps(a0_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*40+32,_mm256_permutevar8x32_ps(a0_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+24,_mm256_permutevar8x32_ps(a1_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*40+32,_mm256_permutevar8x32_ps(a1_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+24,_mm256_permutevar8x32_ps(a2_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*40+32,_mm256_permutevar8x32_ps(a2_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+24,_mm256_permutevar8x32_ps(a3_3,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*40+32,_mm256_permutevar8x32_ps(a3_4,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_o8_v2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=8){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a4_0=_mm256_setzero_ps();
__m256 a4_1=_mm256_setzero_ps();
__m256 a5_0=_mm256_setzero_ps();
__m256 a5_1=_mm256_setzero_ps();
__m256 a6_0=_mm256_setzero_ps();
__m256 a6_1=_mm256_setzero_ps();
__m256 a7_0=_mm256_setzero_ps();
__m256 a7_1=_mm256_setzero_ps();
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 e0=_mm256_shuffle_ps(l0,h0,0x88),d0=_mm256_shuffle_ps(l0,h0,0xdd);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 e1=_mm256_shuffle_ps(l1,h1,0x88),d1=_mm256_shuffle_ps(l1,h1,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(d1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(d1), "v"(weight) : "memory");
}
e0=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+16));
e1=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+32));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(e1), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(e1), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*16+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*16+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*16+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*16+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*16+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*16+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*16+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*16+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*16+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_imm_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
void asm_all_swizzle_imm_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
e0=_mm256_blend_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+16),0x80);
e1=_mm256_blend_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+32),0x80);
e2=_mm256_blend_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),_mm256_broadcast_ss(row+48),0x80);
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
void asm_swizzle_imm_o8_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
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
__attribute__((target("avx2,fma"),noinline))
void asm_select_imm_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
x0=_mm256_permutevar8x32_ps(x0,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
x1=_mm256_permutevar8x32_ps(x1,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
x2=_mm256_permutevar8x32_ps(x2,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
}}
__attribute__((target("avx2,fma"),noinline))
void asm_swizzle_imm_o4_v3(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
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
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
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
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
void asm_all_swizzle_mask_imm_o4_v4(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
for(int o=0;o<co;o+=4){
__m256 a0_0=_mm256_setzero_ps();
__m256 a0_1=_mm256_setzero_ps();
__m256 a0_2=_mm256_setzero_ps();
__m256 a0_3=_mm256_setzero_ps();
__m256 a1_0=_mm256_setzero_ps();
__m256 a1_1=_mm256_setzero_ps();
__m256 a1_2=_mm256_setzero_ps();
__m256 a1_3=_mm256_setzero_ps();
__m256 a2_0=_mm256_setzero_ps();
__m256 a2_1=_mm256_setzero_ps();
__m256 a2_2=_mm256_setzero_ps();
__m256 a2_3=_mm256_setzero_ps();
__m256 a3_0=_mm256_setzero_ps();
__m256 a3_1=_mm256_setzero_ps();
__m256 a3_2=_mm256_setzero_ps();
__m256 a3_3=_mm256_setzero_ps();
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
__m256 l3=_mm256_loadu_ps(row+48),h3=_mm256_loadu_ps(row+56);
__m256 e3=_mm256_shuffle_ps(l3,h3,0x88),d3=_mm256_shuffle_ps(l3,h3,0xdd);
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(d3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(d0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(d1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(d2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(d3), "v"(weight) : "memory");
}
e0=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e0,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+16));
e1=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e1,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+32));
e2=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e2,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+48));
e3=_mm256_mask_broadcastss_ps(_mm256_permutevar8x32_ps(e3,_mm256_setr_epi32(1,4,3,6,5,2,7,0)),0x80,_mm_load_ss(row+64));
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_3) : "v"(e3), "v"(weight) : "memory");
}
{__m256 weight=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(e0), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(e1), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(e2), "v"(weight) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_3) : "v"(e3), "v"(weight) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*32+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+0)*32+24,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a0_3),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+1)*32+24,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a1_3),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+2)*32+24,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a2_3),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+0,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_0),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+8,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_1),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+16,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_2),0xd8)));
_mm256_storeu_ps(y+(size_t)(o+3)*32+24,_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(a3_3),0xd8)));
}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
static void s1_o8_v3_blocked_helper(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int c0,int c1){
for(int o=0;o<co;o+=8){
__m256 a0_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+0)*24+0) : _mm256_setzero_ps();
__m256 a0_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+0)*24+8) : _mm256_setzero_ps();
__m256 a0_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+0)*24+16) : _mm256_setzero_ps();
__m256 a1_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+1)*24+0) : _mm256_setzero_ps();
__m256 a1_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+1)*24+8) : _mm256_setzero_ps();
__m256 a1_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+1)*24+16) : _mm256_setzero_ps();
__m256 a2_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+2)*24+0) : _mm256_setzero_ps();
__m256 a2_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+2)*24+8) : _mm256_setzero_ps();
__m256 a2_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+2)*24+16) : _mm256_setzero_ps();
__m256 a3_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+3)*24+0) : _mm256_setzero_ps();
__m256 a3_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+3)*24+8) : _mm256_setzero_ps();
__m256 a3_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+3)*24+16) : _mm256_setzero_ps();
__m256 a4_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+4)*24+0) : _mm256_setzero_ps();
__m256 a4_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+4)*24+8) : _mm256_setzero_ps();
__m256 a4_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+4)*24+16) : _mm256_setzero_ps();
__m256 a5_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+5)*24+0) : _mm256_setzero_ps();
__m256 a5_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+5)*24+8) : _mm256_setzero_ps();
__m256 a5_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+5)*24+16) : _mm256_setzero_ps();
__m256 a6_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+6)*24+0) : _mm256_setzero_ps();
__m256 a6_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+6)*24+8) : _mm256_setzero_ps();
__m256 a6_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+6)*24+16) : _mm256_setzero_ps();
__m256 a7_0=c0 ? _mm256_loadu_ps(y+(size_t)(o+7)*24+0) : _mm256_setzero_ps();
__m256 a7_1=c0 ? _mm256_loadu_ps(y+(size_t)(o+7)*24+8) : _mm256_setzero_ps();
__m256 a7_2=c0 ? _mm256_loadu_ps(y+(size_t)(o+7)*24+16) : _mm256_setzero_ps();
for(int c=c0;c<c1;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
const float *row=x+((size_t)c*hi+r)*wi;
{
__m256 x0=_mm256_loadu_ps(row+0);
__m256 x1=_mm256_loadu_ps(row+8);
__m256 x2=_mm256_loadu_ps(row+16);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 x0=_mm256_loadu_ps(row+1);
__m256 x1=_mm256_loadu_ps(row+9);
__m256 x2=_mm256_loadu_ps(row+17);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
{
__m256 x0=_mm256_loadu_ps(row+2);
__m256 x1=_mm256_loadu_ps(row+10);
__m256 x2=_mm256_loadu_ps(row+18);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
a0_0=_mm256_fmadd_ps(x0,w0,a0_0);
a0_1=_mm256_fmadd_ps(x1,w0,a0_1);
a0_2=_mm256_fmadd_ps(x2,w0,a0_2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
a1_0=_mm256_fmadd_ps(x0,w1,a1_0);
a1_1=_mm256_fmadd_ps(x1,w1,a1_1);
a1_2=_mm256_fmadd_ps(x2,w1,a1_2);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
a2_0=_mm256_fmadd_ps(x0,w2,a2_0);
a2_1=_mm256_fmadd_ps(x1,w2,a2_1);
a2_2=_mm256_fmadd_ps(x2,w2,a2_2);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
a3_0=_mm256_fmadd_ps(x0,w3,a3_0);
a3_1=_mm256_fmadd_ps(x1,w3,a3_1);
a3_2=_mm256_fmadd_ps(x2,w3,a3_2);
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
a4_0=_mm256_fmadd_ps(x0,w4,a4_0);
a4_1=_mm256_fmadd_ps(x1,w4,a4_1);
a4_2=_mm256_fmadd_ps(x2,w4,a4_2);
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
a5_0=_mm256_fmadd_ps(x0,w5,a5_0);
a5_1=_mm256_fmadd_ps(x1,w5,a5_1);
a5_2=_mm256_fmadd_ps(x2,w5,a5_2);
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
a6_0=_mm256_fmadd_ps(x0,w6,a6_0);
a6_1=_mm256_fmadd_ps(x1,w6,a6_1);
a6_2=_mm256_fmadd_ps(x2,w6,a6_2);
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
a7_0=_mm256_fmadd_ps(x0,w7,a7_0);
a7_1=_mm256_fmadd_ps(x1,w7,a7_1);
a7_2=_mm256_fmadd_ps(x2,w7,a7_2);
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,a0_0);
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,a0_1);
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,a0_2);
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,a1_0);
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,a1_1);
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,a1_2);
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,a2_0);
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,a2_1);
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,a2_2);
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,a3_0);
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,a3_1);
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,a3_2);
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,a4_0);
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,a4_1);
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,a4_2);
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,a5_0);
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,a5_1);
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,a5_2);
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,a6_0);
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,a6_1);
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,a6_2);
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,a7_0);
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,a7_1);
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,a7_2);
}}
void s1_o8_v3_b8(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=8){int end=c0+8;if(end>ci)end=ci;s1_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void s1_o8_v3_b16(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=16){int end=c0+16;if(end>ci)end=ci;s1_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void s1_o8_v3_b32(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=32){int end=c0+32;if(end>ci)end=ci;s1_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void s1_o8_v3_b64(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=64){int end=c0+64;if(end>ci)end=ci;s1_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void s1_o8_v3_b128(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=128){int end=c0+128;if(end>ci)end=ci;s1_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
static void asm_all_swizzle_mask_imm_o8_v3_blocked_helper(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int c0,int c1){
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
void asm_all_swizzle_mask_imm_o8_v3_b8(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=8){int end=c0+8;if(end>ci)end=ci;asm_all_swizzle_mask_imm_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_all_swizzle_mask_imm_o8_v3_b16(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=16){int end=c0+16;if(end>ci)end=ci;asm_all_swizzle_mask_imm_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_all_swizzle_mask_imm_o8_v3_b32(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=32){int end=c0+32;if(end>ci)end=ci;asm_all_swizzle_mask_imm_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_all_swizzle_mask_imm_o8_v3_b64(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=64){int end=c0+64;if(end>ci)end=ci;asm_all_swizzle_mask_imm_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_all_swizzle_mask_imm_o8_v3_b128(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=128){int end=c0+128;if(end>ci)end=ci;asm_all_swizzle_mask_imm_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
__attribute__((target("avx2,fma,avx512f,avx512vl,avx512dq"),noinline))
static void asm_swizzle_o8_v3_blocked_helper(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int c0,int c1){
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
{
__m256 l0=_mm256_loadu_ps(row+0),h0=_mm256_loadu_ps(row+8);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+16),h1=_mm256_loadu_ps(row+24);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+32),h2=_mm256_loadu_ps(row+40);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+0);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+1),h0=_mm256_loadu_ps(row+9);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+17),h1=_mm256_loadu_ps(row+25);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+33),h2=_mm256_loadu_ps(row+41);
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+1);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
{
__m256 l0=_mm256_loadu_ps(row+2),h0=_mm256_loadu_ps(row+10);
__m256 x0=_mm256_shuffle_ps(l0,h0,0x88);
__m256 l1=_mm256_loadu_ps(row+18),h1=_mm256_loadu_ps(row+26);
__m256 x1=_mm256_shuffle_ps(l1,h1,0x88);
__m256 l2=_mm256_loadu_ps(row+34),h2=(wi==49 ? _mm256_maskload_ps(row+42,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0)) : _mm256_loadu_ps(row+42));
__m256 x2=_mm256_shuffle_ps(l2,h2,0x88);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_0) : "v"(x0), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_1) : "v"(x1), "v"(w0) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a0_2) : "v"(x2), "v"(w0) : "memory");
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_0) : "v"(x0), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_1) : "v"(x1), "v"(w1) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a1_2) : "v"(x2), "v"(w1) : "memory");
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_0) : "v"(x0), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_1) : "v"(x1), "v"(w2) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a2_2) : "v"(x2), "v"(w2) : "memory");
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_0) : "v"(x0), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_1) : "v"(x1), "v"(w3) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a3_2) : "v"(x2), "v"(w3) : "memory");
__m256 w4=_mm256_broadcast_ss(w+((size_t)(o+4)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_0) : "v"(x0), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_1) : "v"(x1), "v"(w4) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a4_2) : "v"(x2), "v"(w4) : "memory");
__m256 w5=_mm256_broadcast_ss(w+((size_t)(o+5)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_0) : "v"(x0), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_1) : "v"(x1), "v"(w5) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a5_2) : "v"(x2), "v"(w5) : "memory");
__m256 w6=_mm256_broadcast_ss(w+((size_t)(o+6)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_0) : "v"(x0), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_1) : "v"(x1), "v"(w6) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a6_2) : "v"(x2), "v"(w6) : "memory");
__m256 w7=_mm256_broadcast_ss(w+((size_t)(o+7)*ci+c)*9+r*3+2);
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_0) : "v"(x0), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_1) : "v"(x1), "v"(w7) : "memory");
asm volatile("vfmadd231ps %2,%1,%0" : "+v"(a7_2) : "v"(x2), "v"(w7) : "memory");
}
}}
_mm256_storeu_ps(y+(size_t)(o+0)*24+0,_mm256_permutevar8x32_ps(a0_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+8,_mm256_permutevar8x32_ps(a0_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+0)*24+16,_mm256_permutevar8x32_ps(a0_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+0,_mm256_permutevar8x32_ps(a1_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+8,_mm256_permutevar8x32_ps(a1_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+1)*24+16,_mm256_permutevar8x32_ps(a1_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+0,_mm256_permutevar8x32_ps(a2_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+8,_mm256_permutevar8x32_ps(a2_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+2)*24+16,_mm256_permutevar8x32_ps(a2_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+0,_mm256_permutevar8x32_ps(a3_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+8,_mm256_permutevar8x32_ps(a3_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+3)*24+16,_mm256_permutevar8x32_ps(a3_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+0,_mm256_permutevar8x32_ps(a4_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+8,_mm256_permutevar8x32_ps(a4_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+4)*24+16,_mm256_permutevar8x32_ps(a4_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+0,_mm256_permutevar8x32_ps(a5_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+8,_mm256_permutevar8x32_ps(a5_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+5)*24+16,_mm256_permutevar8x32_ps(a5_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+0,_mm256_permutevar8x32_ps(a6_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+8,_mm256_permutevar8x32_ps(a6_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+6)*24+16,_mm256_permutevar8x32_ps(a6_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+0,_mm256_permutevar8x32_ps(a7_0,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+8,_mm256_permutevar8x32_ps(a7_1,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
_mm256_storeu_ps(y+(size_t)(o+7)*24+16,_mm256_permutevar8x32_ps(a7_2,_mm256_setr_epi32(0,1,4,5,2,3,6,7)));
}}
void asm_swizzle_o8_v3_b8(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=8){int end=c0+8;if(end>ci)end=ci;asm_swizzle_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_swizzle_o8_v3_b16(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=16){int end=c0+16;if(end>ci)end=ci;asm_swizzle_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_swizzle_o8_v3_b32(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=32){int end=c0+32;if(end>ci)end=ci;asm_swizzle_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_swizzle_o8_v3_b64(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=64){int end=c0+64;if(end>ci)end=ci;asm_swizzle_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
void asm_swizzle_o8_v3_b128(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){for(int c0=0;c0<ci;c0+=128){int end=c0+128;if(end>ci)end=ci;asm_swizzle_o8_v3_blocked_helper(x,w,y,ci,co,hi,wi,c0,end);}}
const struct variant variants[]={{"s1_o4_v3",s1_o4_v3,4,24,1},{"select_o4_v3",select_o4_v3,4,24,2},{"swizzle_o4_v3",swizzle_o4_v3,4,24,2},{"reuse_o4_v3",reuse_o4_v3,4,24,2},{"reuse_swizzle_o4_v3",reuse_swizzle_o4_v3,4,24,2},{"gather_o4_v3",gather_o4_v3,4,24,2},{"vlperm_o4_v3",vlperm_o4_v3,4,24,2},{"vlreuse_o4_v3",vlreuse_o4_v3,4,24,2},{"zperm_o4_v3",zperm_o4_v3,4,24,2},{"zreuse_o4_v3",zreuse_o4_v3,4,24,2},{"compress_o4_v3",compress_o4_v3,4,24,2},{"creuse_o4_v3",creuse_o4_v3,4,24,2},{"s1_o8_v3",s1_o8_v3,8,24,1},{"swizzle_o8_v3",swizzle_o8_v3,8,24,2},{"reuse_swizzle_o8_v3",reuse_swizzle_o8_v3,8,24,2},{"vlperm_o8_v3",vlperm_o8_v3,8,24,2},{"vlreuse_o8_v3",vlreuse_o8_v3,8,24,2},{"zreuse_o8_v3",zreuse_o8_v3,8,24,2},{"creuse_o8_v3",creuse_o8_v3,8,24,2},{"s1_o16_v1",s1_o16_v1,16,8,1},{"vlreuse_o16_v1",vlreuse_o16_v1,16,8,2},{"reuse_swizzle_o16_v1",reuse_swizzle_o16_v1,16,8,2},{"zreuse_o16_v1",zreuse_o16_v1,16,8,2},{"asm_select_o8_v3",asm_select_o8_v3,8,24,2},{"asm_swizzle_o8_v3",asm_swizzle_o8_v3,8,24,2},{"asm_vlperm_o8_v3",asm_vlperm_o8_v3,8,24,2},{"asm_zperm_o8_v3",asm_zperm_o8_v3,8,24,2},{"asm_compress_o8_v3",asm_compress_o8_v3,8,24,2},{"asm_vlreuse_o8_v3",asm_vlreuse_o8_v3,8,24,2},{"asm_zreuse_o8_v3",asm_zreuse_o8_v3,8,24,2},{"asm_reuse_swizzle_o8_v3",asm_reuse_swizzle_o8_v3,8,24,2},{"asm_creuse_o8_v3",asm_creuse_o8_v3,8,24,2},{"asm_select_o4_v3",asm_select_o4_v3,4,24,2},{"asm_swizzle_o4_v3",asm_swizzle_o4_v3,4,24,2},{"asm_s1_o8_v2",asm_s1_o8_v2,8,16,1},{"asm_swizzle_o8_v2",asm_swizzle_o8_v2,8,16,2},{"asm_vlperm_o8_v2",asm_vlperm_o8_v2,8,16,2},{"asm_zreuse_o8_v2",asm_zreuse_o8_v2,8,16,2},{"asm_vlreuse_o8_v2",asm_vlreuse_o8_v2,8,16,2},{"asm_reuse_swizzle_o8_v2",asm_reuse_swizzle_o8_v2,8,16,2},{"asm_s1_o16_v1",asm_s1_o16_v1,16,8,1},{"asm_swizzle_o16_v1",asm_swizzle_o16_v1,16,8,2},{"asm_vlperm_o16_v1",asm_vlperm_o16_v1,16,8,2},{"asm_all_swizzle_o4_v3",asm_all_swizzle_o4_v3,4,24,2},{"asm_all_vl_o4_v3",asm_all_vl_o4_v3,4,24,2},{"asm_all_z_o4_v3",asm_all_z_o4_v3,4,24,2},{"asm_all_compress_o4_v3",asm_all_compress_o4_v3,4,24,2},{"asm_all_swizzle_o8_v3",asm_all_swizzle_o8_v3,8,24,2},{"asm_all_vl_o8_v3",asm_all_vl_o8_v3,8,24,2},{"asm_all_z_o8_v3",asm_all_z_o8_v3,8,24,2},{"asm_all_compress_o8_v3",asm_all_compress_o8_v3,8,24,2},{"asm_all_swizzle_o8_v2",asm_all_swizzle_o8_v2,8,16,2},{"asm_all_vl_o8_v2",asm_all_vl_o8_v2,8,16,2},{"asm_all_z_o8_v2",asm_all_z_o8_v2,8,16,2},{"asm_all_compress_o8_v2",asm_all_compress_o8_v2,8,16,2},{"asm_s1_o4_v4",asm_s1_o4_v4,4,32,1},{"asm_swizzle_o4_v4",asm_swizzle_o4_v4,4,32,2},{"asm_all_swizzle_o4_v4",asm_all_swizzle_o4_v4,4,32,2},{"asm_vlperm_o4_v4",asm_vlperm_o4_v4,4,32,2},{"asm_all_vl_o4_v4",asm_all_vl_o4_v4,4,32,2},{"asm_all_z_o4_v4",asm_all_z_o4_v4,4,32,2},{"asm_all_swizzle_mask_o4_v4",asm_all_swizzle_mask_o4_v4,4,32,2},{"asm_s1_o4_v5",asm_s1_o4_v5,4,40,1},{"asm_swizzle_o4_v5",asm_swizzle_o4_v5,4,40,2},{"asm_all_swizzle_mask_o4_v5",asm_all_swizzle_mask_o4_v5,4,40,2},{"asm_all_swizzle_mask_o8_v3",asm_all_swizzle_mask_o8_v3,8,24,2},{"asm_all_swizzle_mask_o8_v2",asm_all_swizzle_mask_o8_v2,8,16,2},{"asm_all_swizzle_mask_o4_v3",asm_all_swizzle_mask_o4_v3,4,24,2},{"asm_all_swizzle_mask_imm_o8_v3",asm_all_swizzle_mask_imm_o8_v3,8,24,2},{"asm_all_swizzle_imm_o8_v3",asm_all_swizzle_imm_o8_v3,8,24,2},{"asm_swizzle_imm_o8_v3",asm_swizzle_imm_o8_v3,8,24,2},{"asm_select_imm_o4_v3",asm_select_imm_o4_v3,4,24,2},{"asm_swizzle_imm_o4_v3",asm_swizzle_imm_o4_v3,4,24,2},{"asm_all_swizzle_mask_imm_o4_v4",asm_all_swizzle_mask_imm_o4_v4,4,32,2},{"s1_o8_v3_b8",s1_o8_v3_b8,8,24,1},{"s1_o8_v3_b16",s1_o8_v3_b16,8,24,1},{"s1_o8_v3_b32",s1_o8_v3_b32,8,24,1},{"s1_o8_v3_b64",s1_o8_v3_b64,8,24,1},{"s1_o8_v3_b128",s1_o8_v3_b128,8,24,1},{"asm_all_swizzle_mask_imm_o8_v3_b8",asm_all_swizzle_mask_imm_o8_v3_b8,8,24,2},{"asm_all_swizzle_mask_imm_o8_v3_b16",asm_all_swizzle_mask_imm_o8_v3_b16,8,24,2},{"asm_all_swizzle_mask_imm_o8_v3_b32",asm_all_swizzle_mask_imm_o8_v3_b32,8,24,2},{"asm_all_swizzle_mask_imm_o8_v3_b64",asm_all_swizzle_mask_imm_o8_v3_b64,8,24,2},{"asm_all_swizzle_mask_imm_o8_v3_b128",asm_all_swizzle_mask_imm_o8_v3_b128,8,24,2},{"asm_swizzle_o8_v3_b8",asm_swizzle_o8_v3_b8,8,24,2},{"asm_swizzle_o8_v3_b16",asm_swizzle_o8_v3_b16,8,24,2},{"asm_swizzle_o8_v3_b32",asm_swizzle_o8_v3_b32,8,24,2},{"asm_swizzle_o8_v3_b64",asm_swizzle_o8_v3_b64,8,24,2},{"asm_swizzle_o8_v3_b128",asm_swizzle_o8_v3_b128,8,24,2},{"fixed_s1",fixed_s1,8,24,1},{"fixed_s2",fixed_s2,8,24,2}};
const int nvariants=sizeof(variants)/sizeof(variants[0]);
