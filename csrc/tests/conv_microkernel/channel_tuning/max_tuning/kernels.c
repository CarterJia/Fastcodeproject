#include <immintrin.h>
#include <stddef.h>
#include "kernels.h"
__attribute__((noinline)) void t6_k3_s1_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
}}}
__attribute__((noinline)) void t6_k3_s1_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 3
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 6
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 12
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 16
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s1_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s2_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
}}}
__attribute__((noinline)) void t6_k3_s2_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 3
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 6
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 12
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 16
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k3_s2_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s1_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
}}}
__attribute__((noinline)) void t5_k3_s1_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 3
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 6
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 12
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 16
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s1_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s2_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
}}}
__attribute__((noinline)) void t5_k3_s2_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 3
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 6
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 12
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 16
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k3_s2_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<3;r++){
#pragma GCC unroll 1
for(int k=0;k<3;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*9*ci+(((size_t)r*3+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s1_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 3
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 6
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 12
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 16
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s1_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s2_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 3
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 6
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 12
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 16
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t6_k1_s2_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=6){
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
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
__m256 a5=_mm256_broadcast_ss(x+((size_t)r*wi+(t+5)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c10) : "x"(a5), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c11) : "x"(a5), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s1_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 3
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 6
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 12
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 16
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s1_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*1+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s2_u1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop3(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 3
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop6(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 6
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop12(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 12
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop16(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 16
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop_ordered1(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 1
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop_ordered2(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 2
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop_ordered4(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 4
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
__attribute__((noinline)) void t5_k1_s2_taploop_ordered8(const float*x,const float*w,float*y,int ci,int co,int wi){
#pragma GCC unroll 1
for(int o=0;o<co;o+=16){
#pragma GCC unroll 1
for(int t=0;t<30;t+=5){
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
#pragma GCC unroll 1
for(int r=0;r<1;r++){
#pragma GCC unroll 1
for(int k=0;k<1;k++){
#pragma GCC unroll 8
for(int c=0;c<ci;c++){
const float*q=w+(size_t)o*1*ci+(((size_t)r*1+k)*ci+c)*16;
__m256 w0=_mm256_loadu_ps(q),w1=_mm256_loadu_ps(q+8);
__m256 a0=_mm256_broadcast_ss(x+((size_t)r*wi+(t+0)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c0) : "x"(a0), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c1) : "x"(a0), "x"(w1) : "memory");
__m256 a1=_mm256_broadcast_ss(x+((size_t)r*wi+(t+1)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c2) : "x"(a1), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c3) : "x"(a1), "x"(w1) : "memory");
__m256 a2=_mm256_broadcast_ss(x+((size_t)r*wi+(t+2)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c4) : "x"(a2), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c5) : "x"(a2), "x"(w1) : "memory");
__m256 a3=_mm256_broadcast_ss(x+((size_t)r*wi+(t+3)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c6) : "x"(a3), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c7) : "x"(a3), "x"(w1) : "memory");
__m256 a4=_mm256_broadcast_ss(x+((size_t)r*wi+(t+4)*2+k)*ci+c);
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c8) : "x"(a4), "x"(w0) : "memory");
asm volatile("vfmadd231ps %2, %1, %0" : "+x"(c9) : "x"(a4), "x"(w1) : "memory");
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
}}}
struct variant variants[]={
{"t6_k3_s1_u1",t6_k3_s1_u1,6,3,1,1},
{"t6_k3_s1_ordered2",t6_k3_s1_ordered2,6,3,1,2},
{"t6_k3_s1_taploop1",t6_k3_s1_taploop1,6,3,1,1},
{"t6_k3_s1_taploop2",t6_k3_s1_taploop2,6,3,1,2},
{"t6_k3_s1_taploop3",t6_k3_s1_taploop3,6,3,1,3},
{"t6_k3_s1_taploop4",t6_k3_s1_taploop4,6,3,1,4},
{"t6_k3_s1_taploop6",t6_k3_s1_taploop6,6,3,1,6},
{"t6_k3_s1_taploop8",t6_k3_s1_taploop8,6,3,1,8},
{"t6_k3_s1_taploop12",t6_k3_s1_taploop12,6,3,1,12},
{"t6_k3_s1_taploop16",t6_k3_s1_taploop16,6,3,1,16},
{"t6_k3_s1_taploop_ordered1",t6_k3_s1_taploop_ordered1,6,3,1,1},
{"t6_k3_s1_taploop_ordered2",t6_k3_s1_taploop_ordered2,6,3,1,2},
{"t6_k3_s1_taploop_ordered4",t6_k3_s1_taploop_ordered4,6,3,1,4},
{"t6_k3_s1_taploop_ordered8",t6_k3_s1_taploop_ordered8,6,3,1,8},
{"t6_k3_s2_u1",t6_k3_s2_u1,6,3,2,1},
{"t6_k3_s2_ordered2",t6_k3_s2_ordered2,6,3,2,2},
{"t6_k3_s2_taploop1",t6_k3_s2_taploop1,6,3,2,1},
{"t6_k3_s2_taploop2",t6_k3_s2_taploop2,6,3,2,2},
{"t6_k3_s2_taploop3",t6_k3_s2_taploop3,6,3,2,3},
{"t6_k3_s2_taploop4",t6_k3_s2_taploop4,6,3,2,4},
{"t6_k3_s2_taploop6",t6_k3_s2_taploop6,6,3,2,6},
{"t6_k3_s2_taploop8",t6_k3_s2_taploop8,6,3,2,8},
{"t6_k3_s2_taploop12",t6_k3_s2_taploop12,6,3,2,12},
{"t6_k3_s2_taploop16",t6_k3_s2_taploop16,6,3,2,16},
{"t6_k3_s2_taploop_ordered1",t6_k3_s2_taploop_ordered1,6,3,2,1},
{"t6_k3_s2_taploop_ordered2",t6_k3_s2_taploop_ordered2,6,3,2,2},
{"t6_k3_s2_taploop_ordered4",t6_k3_s2_taploop_ordered4,6,3,2,4},
{"t6_k3_s2_taploop_ordered8",t6_k3_s2_taploop_ordered8,6,3,2,8},
{"t5_k3_s1_u1",t5_k3_s1_u1,5,3,1,1},
{"t5_k3_s1_ordered2",t5_k3_s1_ordered2,5,3,1,2},
{"t5_k3_s1_taploop1",t5_k3_s1_taploop1,5,3,1,1},
{"t5_k3_s1_taploop2",t5_k3_s1_taploop2,5,3,1,2},
{"t5_k3_s1_taploop3",t5_k3_s1_taploop3,5,3,1,3},
{"t5_k3_s1_taploop4",t5_k3_s1_taploop4,5,3,1,4},
{"t5_k3_s1_taploop6",t5_k3_s1_taploop6,5,3,1,6},
{"t5_k3_s1_taploop8",t5_k3_s1_taploop8,5,3,1,8},
{"t5_k3_s1_taploop12",t5_k3_s1_taploop12,5,3,1,12},
{"t5_k3_s1_taploop16",t5_k3_s1_taploop16,5,3,1,16},
{"t5_k3_s1_taploop_ordered1",t5_k3_s1_taploop_ordered1,5,3,1,1},
{"t5_k3_s1_taploop_ordered2",t5_k3_s1_taploop_ordered2,5,3,1,2},
{"t5_k3_s1_taploop_ordered4",t5_k3_s1_taploop_ordered4,5,3,1,4},
{"t5_k3_s1_taploop_ordered8",t5_k3_s1_taploop_ordered8,5,3,1,8},
{"t5_k3_s2_u1",t5_k3_s2_u1,5,3,2,1},
{"t5_k3_s2_ordered2",t5_k3_s2_ordered2,5,3,2,2},
{"t5_k3_s2_taploop1",t5_k3_s2_taploop1,5,3,2,1},
{"t5_k3_s2_taploop2",t5_k3_s2_taploop2,5,3,2,2},
{"t5_k3_s2_taploop3",t5_k3_s2_taploop3,5,3,2,3},
{"t5_k3_s2_taploop4",t5_k3_s2_taploop4,5,3,2,4},
{"t5_k3_s2_taploop6",t5_k3_s2_taploop6,5,3,2,6},
{"t5_k3_s2_taploop8",t5_k3_s2_taploop8,5,3,2,8},
{"t5_k3_s2_taploop12",t5_k3_s2_taploop12,5,3,2,12},
{"t5_k3_s2_taploop16",t5_k3_s2_taploop16,5,3,2,16},
{"t5_k3_s2_taploop_ordered1",t5_k3_s2_taploop_ordered1,5,3,2,1},
{"t5_k3_s2_taploop_ordered2",t5_k3_s2_taploop_ordered2,5,3,2,2},
{"t5_k3_s2_taploop_ordered4",t5_k3_s2_taploop_ordered4,5,3,2,4},
{"t5_k3_s2_taploop_ordered8",t5_k3_s2_taploop_ordered8,5,3,2,8},
{"t6_k1_s1_u1",t6_k1_s1_u1,6,1,1,1},
{"t6_k1_s1_ordered2",t6_k1_s1_ordered2,6,1,1,2},
{"t6_k1_s1_taploop1",t6_k1_s1_taploop1,6,1,1,1},
{"t6_k1_s1_taploop2",t6_k1_s1_taploop2,6,1,1,2},
{"t6_k1_s1_taploop3",t6_k1_s1_taploop3,6,1,1,3},
{"t6_k1_s1_taploop4",t6_k1_s1_taploop4,6,1,1,4},
{"t6_k1_s1_taploop6",t6_k1_s1_taploop6,6,1,1,6},
{"t6_k1_s1_taploop8",t6_k1_s1_taploop8,6,1,1,8},
{"t6_k1_s1_taploop12",t6_k1_s1_taploop12,6,1,1,12},
{"t6_k1_s1_taploop16",t6_k1_s1_taploop16,6,1,1,16},
{"t6_k1_s1_taploop_ordered1",t6_k1_s1_taploop_ordered1,6,1,1,1},
{"t6_k1_s1_taploop_ordered2",t6_k1_s1_taploop_ordered2,6,1,1,2},
{"t6_k1_s1_taploop_ordered4",t6_k1_s1_taploop_ordered4,6,1,1,4},
{"t6_k1_s1_taploop_ordered8",t6_k1_s1_taploop_ordered8,6,1,1,8},
{"t6_k1_s2_u1",t6_k1_s2_u1,6,1,2,1},
{"t6_k1_s2_ordered2",t6_k1_s2_ordered2,6,1,2,2},
{"t6_k1_s2_taploop1",t6_k1_s2_taploop1,6,1,2,1},
{"t6_k1_s2_taploop2",t6_k1_s2_taploop2,6,1,2,2},
{"t6_k1_s2_taploop3",t6_k1_s2_taploop3,6,1,2,3},
{"t6_k1_s2_taploop4",t6_k1_s2_taploop4,6,1,2,4},
{"t6_k1_s2_taploop6",t6_k1_s2_taploop6,6,1,2,6},
{"t6_k1_s2_taploop8",t6_k1_s2_taploop8,6,1,2,8},
{"t6_k1_s2_taploop12",t6_k1_s2_taploop12,6,1,2,12},
{"t6_k1_s2_taploop16",t6_k1_s2_taploop16,6,1,2,16},
{"t6_k1_s2_taploop_ordered1",t6_k1_s2_taploop_ordered1,6,1,2,1},
{"t6_k1_s2_taploop_ordered2",t6_k1_s2_taploop_ordered2,6,1,2,2},
{"t6_k1_s2_taploop_ordered4",t6_k1_s2_taploop_ordered4,6,1,2,4},
{"t6_k1_s2_taploop_ordered8",t6_k1_s2_taploop_ordered8,6,1,2,8},
{"t5_k1_s1_u1",t5_k1_s1_u1,5,1,1,1},
{"t5_k1_s1_ordered2",t5_k1_s1_ordered2,5,1,1,2},
{"t5_k1_s1_taploop1",t5_k1_s1_taploop1,5,1,1,1},
{"t5_k1_s1_taploop2",t5_k1_s1_taploop2,5,1,1,2},
{"t5_k1_s1_taploop3",t5_k1_s1_taploop3,5,1,1,3},
{"t5_k1_s1_taploop4",t5_k1_s1_taploop4,5,1,1,4},
{"t5_k1_s1_taploop6",t5_k1_s1_taploop6,5,1,1,6},
{"t5_k1_s1_taploop8",t5_k1_s1_taploop8,5,1,1,8},
{"t5_k1_s1_taploop12",t5_k1_s1_taploop12,5,1,1,12},
{"t5_k1_s1_taploop16",t5_k1_s1_taploop16,5,1,1,16},
{"t5_k1_s1_taploop_ordered1",t5_k1_s1_taploop_ordered1,5,1,1,1},
{"t5_k1_s1_taploop_ordered2",t5_k1_s1_taploop_ordered2,5,1,1,2},
{"t5_k1_s1_taploop_ordered4",t5_k1_s1_taploop_ordered4,5,1,1,4},
{"t5_k1_s1_taploop_ordered8",t5_k1_s1_taploop_ordered8,5,1,1,8},
{"t5_k1_s2_u1",t5_k1_s2_u1,5,1,2,1},
{"t5_k1_s2_ordered2",t5_k1_s2_ordered2,5,1,2,2},
{"t5_k1_s2_taploop1",t5_k1_s2_taploop1,5,1,2,1},
{"t5_k1_s2_taploop2",t5_k1_s2_taploop2,5,1,2,2},
{"t5_k1_s2_taploop3",t5_k1_s2_taploop3,5,1,2,3},
{"t5_k1_s2_taploop4",t5_k1_s2_taploop4,5,1,2,4},
{"t5_k1_s2_taploop6",t5_k1_s2_taploop6,5,1,2,6},
{"t5_k1_s2_taploop8",t5_k1_s2_taploop8,5,1,2,8},
{"t5_k1_s2_taploop12",t5_k1_s2_taploop12,5,1,2,12},
{"t5_k1_s2_taploop16",t5_k1_s2_taploop16,5,1,2,16},
{"t5_k1_s2_taploop_ordered1",t5_k1_s2_taploop_ordered1,5,1,2,1},
{"t5_k1_s2_taploop_ordered2",t5_k1_s2_taploop_ordered2,5,1,2,2},
{"t5_k1_s2_taploop_ordered4",t5_k1_s2_taploop_ordered4,5,1,2,4},
{"t5_k1_s2_taploop_ordered8",t5_k1_s2_taploop_ordered8,5,1,2,8},
};
const int nvariants=112;
