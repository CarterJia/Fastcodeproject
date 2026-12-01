#include <immintrin.h>
#include <stddef.h>
#include "kernels.h"
__attribute__((noinline)) void spatial_s1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=4){
__m256 c0=_mm256_setzero_ps();
__m256 c1=_mm256_setzero_ps();
__m256 c2=_mm256_setzero_ps();
__m256 c3=_mm256_setzero_ps();
__m256 c4=_mm256_setzero_ps();
__m256 c5=_mm256_setzero_ps();
__m256 c6=_mm256_setzero_ps();
__m256 c7=_mm256_setzero_ps();
__m256 c8=_mm256_setzero_ps();
__m256 c9=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
const float *q=x+((size_t)c*hi+r)*wi+k;
__m256 a0=_mm256_loadu_ps(q+0);
__m256 a1=_mm256_loadu_ps(q+8);
__m256 a2=_mm256_loadu_ps(q+16);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+k);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a1,w0,c1);
c2=_mm256_fmadd_ps(a2,w0,c2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+k);
c3=_mm256_fmadd_ps(a0,w1,c3);
c4=_mm256_fmadd_ps(a1,w1,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+k);
c6=_mm256_fmadd_ps(a0,w2,c6);
c7=_mm256_fmadd_ps(a1,w2,c7);
c8=_mm256_fmadd_ps(a2,w2,c8);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+k);
c9=_mm256_fmadd_ps(a0,w3,c9);
c10=_mm256_fmadd_ps(a1,w3,c10);
c11=_mm256_fmadd_ps(a2,w3,c11);
}}}
_mm256_storeu_ps(y+(o+0)*24+0,c0);
_mm256_storeu_ps(y+(o+0)*24+8,c1);
_mm256_storeu_ps(y+(o+0)*24+16,c2);
_mm256_storeu_ps(y+(o+1)*24+0,c3);
_mm256_storeu_ps(y+(o+1)*24+8,c4);
_mm256_storeu_ps(y+(o+1)*24+16,c5);
_mm256_storeu_ps(y+(o+2)*24+0,c6);
_mm256_storeu_ps(y+(o+2)*24+8,c7);
_mm256_storeu_ps(y+(o+2)*24+16,c8);
_mm256_storeu_ps(y+(o+3)*24+0,c9);
_mm256_storeu_ps(y+(o+3)*24+8,c10);
_mm256_storeu_ps(y+(o+3)*24+16,c11);
}}

__attribute__((noinline)) void spatial_s2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=4){
__m256 c0=_mm256_setzero_ps();
__m256 c1=_mm256_setzero_ps();
__m256 c2=_mm256_setzero_ps();
__m256 c3=_mm256_setzero_ps();
__m256 c4=_mm256_setzero_ps();
__m256 c5=_mm256_setzero_ps();
__m256 c6=_mm256_setzero_ps();
__m256 c7=_mm256_setzero_ps();
__m256 c8=_mm256_setzero_ps();
__m256 c9=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
const float *q=x+((size_t)c*hi+r)*wi+k;
__m256 l0=_mm256_loadu_ps(q+0),h0=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_shuffle_ps(l0,h0,0x88)),0xd8));
__m256 l1=_mm256_loadu_ps(q+16),h1=_mm256_loadu_ps(q+24);
__m256 a1=_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_shuffle_ps(l1,h1,0x88)),0xd8));
__m256 l2=_mm256_loadu_ps(q+32),h2=_mm256_maskload_ps(q+40,_mm256_setr_epi32(-1,-1,-1,-1,-1,-1,-1,0));
__m256 a2=_mm256_castpd_ps(_mm256_permute4x64_pd(_mm256_castps_pd(_mm256_shuffle_ps(l2,h2,0x88)),0xd8));
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+k);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a1,w0,c1);
c2=_mm256_fmadd_ps(a2,w0,c2);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+k);
c3=_mm256_fmadd_ps(a0,w1,c3);
c4=_mm256_fmadd_ps(a1,w1,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+k);
c6=_mm256_fmadd_ps(a0,w2,c6);
c7=_mm256_fmadd_ps(a1,w2,c7);
c8=_mm256_fmadd_ps(a2,w2,c8);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+k);
c9=_mm256_fmadd_ps(a0,w3,c9);
c10=_mm256_fmadd_ps(a1,w3,c10);
c11=_mm256_fmadd_ps(a2,w3,c11);
}}}
_mm256_storeu_ps(y+(o+0)*24+0,c0);
_mm256_storeu_ps(y+(o+0)*24+8,c1);
_mm256_storeu_ps(y+(o+0)*24+16,c2);
_mm256_storeu_ps(y+(o+1)*24+0,c3);
_mm256_storeu_ps(y+(o+1)*24+8,c4);
_mm256_storeu_ps(y+(o+1)*24+16,c5);
_mm256_storeu_ps(y+(o+2)*24+0,c6);
_mm256_storeu_ps(y+(o+2)*24+8,c7);
_mm256_storeu_ps(y+(o+2)*24+16,c8);
_mm256_storeu_ps(y+(o+3)*24+0,c9);
_mm256_storeu_ps(y+(o+3)*24+8,c10);
_mm256_storeu_ps(y+(o+3)*24+16,c11);
}}

__attribute__((noinline)) void hwio_s1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=_mm256_setzero_ps();
__m256 c1=_mm256_setzero_ps();
__m256 c2=_mm256_setzero_ps();
__m256 c3=_mm256_setzero_ps();
__m256 c4=_mm256_setzero_ps();
__m256 c5=_mm256_setzero_ps();
__m256 c6=_mm256_setzero_ps();
__m256 c7=_mm256_setzero_ps();
__m256 c8=_mm256_setzero_ps();
__m256 c9=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(((size_t)r*3+k)*ci+c)*co+o;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}}}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}
__attribute__((noinline)) void hwio_s2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=_mm256_setzero_ps();
__m256 c1=_mm256_setzero_ps();
__m256 c2=_mm256_setzero_ps();
__m256 c3=_mm256_setzero_ps();
__m256 c4=_mm256_setzero_ps();
__m256 c5=_mm256_setzero_ps();
__m256 c6=_mm256_setzero_ps();
__m256 c7=_mm256_setzero_ps();
__m256 c8=_mm256_setzero_ps();
__m256 c9=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(((size_t)r*3+k)*ci+c)*co+o;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}}}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}
__attribute__((noinline)) void compact_s1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=_mm256_setzero_ps();
__m256 c1=_mm256_setzero_ps();
__m256 c2=_mm256_setzero_ps();
__m256 c3=_mm256_setzero_ps();
__m256 c4=_mm256_setzero_ps();
__m256 c5=_mm256_setzero_ps();
__m256 c6=_mm256_setzero_ps();
__m256 c7=_mm256_setzero_ps();
__m256 c8=_mm256_setzero_ps();
__m256 c9=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}}}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}
__attribute__((noinline)) void compact_s2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=_mm256_setzero_ps();
__m256 c1=_mm256_setzero_ps();
__m256 c2=_mm256_setzero_ps();
__m256 c3=_mm256_setzero_ps();
__m256 c4=_mm256_setzero_ps();
__m256 c5=_mm256_setzero_ps();
__m256 c6=_mm256_setzero_ps();
__m256 c7=_mm256_setzero_ps();
__m256 c8=_mm256_setzero_ps();
__m256 c9=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}}}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}
__attribute__((noinline)) void compact_b32_s1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
for(int cb=0;cb<ci;cb+=32){
int end=cb+32<ci?cb+32:ci;
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+0);
__m256 c1=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+8);
__m256 c2=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+0);
__m256 c3=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+8);
__m256 c4=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+0);
__m256 c5=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+8);
__m256 c6=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+0);
__m256 c7=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+8);
__m256 c8=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+0);
__m256 c9=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+8);
__m256 c10=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+0);
__m256 c11=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+8);
#pragma GCC unroll 1
for(int c=cb;c<end;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}}
}}
__attribute__((noinline)) void compact_b32_s2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
for(int cb=0;cb<ci;cb+=32){
int end=cb+32<ci?cb+32:ci;
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+0);
__m256 c1=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+8);
__m256 c2=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+0);
__m256 c3=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+8);
__m256 c4=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+0);
__m256 c5=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+8);
__m256 c6=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+0);
__m256 c7=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+8);
__m256 c8=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+0);
__m256 c9=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+8);
__m256 c10=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+0);
__m256 c11=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+8);
#pragma GCC unroll 1
for(int c=cb;c<end;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}}
}}
__attribute__((noinline)) void compact_b128_s1(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
for(int cb=0;cb<ci;cb+=128){
int end=cb+128<ci?cb+128:ci;
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+0);
__m256 c1=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+8);
__m256 c2=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+0);
__m256 c3=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+8);
__m256 c4=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+0);
__m256 c5=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+8);
__m256 c6=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+0);
__m256 c7=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+8);
__m256 c8=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+0);
__m256 c9=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+8);
__m256 c10=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+0);
__m256 c11=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+8);
#pragma GCC unroll 1
for(int c=cb;c<end;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}}
}}
__attribute__((noinline)) void compact_b128_s2(const float*x,const float*w,float*y,int ci,int co,int hi,int wi){
(void)hi;
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
for(int cb=0;cb<ci;cb+=128){
int end=cb+128<ci?cb+128:ci;
#pragma GCC unroll 1
for(int t=0;t<24;t+=6){
__m256 c0=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+0);
__m256 c1=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+0)*co+o+8);
__m256 c2=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+0);
__m256 c3=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+1)*co+o+8);
__m256 c4=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+0);
__m256 c5=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+2)*co+o+8);
__m256 c6=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+0);
__m256 c7=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+3)*co+o+8);
__m256 c8=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+0);
__m256 c9=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+4)*co+o+8);
__m256 c10=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+0);
__m256 c11=(r==0&&k==0&&cb==0)?_mm256_setzero_ps():_mm256_loadu_ps(y+(t+5)*co+o+8);
#pragma GCC unroll 1
for(int c=cb;c<end;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
c0=_mm256_fmadd_ps(a0,w0,c0);
c1=_mm256_fmadd_ps(a0,w1,c1);
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
c2=_mm256_fmadd_ps(a1,w0,c2);
c3=_mm256_fmadd_ps(a1,w1,c3);
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
c4=_mm256_fmadd_ps(a2,w0,c4);
c5=_mm256_fmadd_ps(a2,w1,c5);
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
c6=_mm256_fmadd_ps(a3,w0,c6);
c7=_mm256_fmadd_ps(a3,w1,c7);
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
c8=_mm256_fmadd_ps(a4,w0,c8);
c9=_mm256_fmadd_ps(a4,w1,c9);
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
c10=_mm256_fmadd_ps(a5,w0,c10);
c11=_mm256_fmadd_ps(a5,w1,c11);
}
_mm256_storeu_ps(y+(t+0)*co+o+0,c0);
_mm256_storeu_ps(y+(t+0)*co+o+8,c1);
_mm256_storeu_ps(y+(t+1)*co+o+0,c2);
_mm256_storeu_ps(y+(t+1)*co+o+8,c3);
_mm256_storeu_ps(y+(t+2)*co+o+0,c4);
_mm256_storeu_ps(y+(t+2)*co+o+8,c5);
_mm256_storeu_ps(y+(t+3)*co+o+0,c6);
_mm256_storeu_ps(y+(t+3)*co+o+8,c7);
_mm256_storeu_ps(y+(t+4)*co+o+0,c8);
_mm256_storeu_ps(y+(t+4)*co+o+8,c9);
_mm256_storeu_ps(y+(t+5)*co+o+0,c10);
_mm256_storeu_ps(y+(t+5)*co+o+8,c11);
}
}}}
}}
struct variant variants[]={
{"spatial_s1",spatial_s1,1,0,0},
{"spatial_s2",spatial_s2,2,0,0},
{"hwio_s1",hwio_s1,1,1,1},
{"hwio_s2",hwio_s2,2,1,1},
{"compact_s1",compact_s1,1,2,1},
{"compact_s2",compact_s2,2,2,1},
{"compact_b32_s1",compact_b32_s1,1,2,1},
{"compact_b32_s2",compact_b32_s2,2,2,1},
{"compact_b128_s1",compact_b128_s1,1,2,1},
{"compact_b128_s2",compact_b128_s2,2,2,1},
};
const int nvariants=10;
