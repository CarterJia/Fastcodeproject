#include <immintrin.h>
#include <stddef.h>
static __attribute__((noinline)) void micro(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int ow,int t,int o,int lo,int end) {
__m256 a00=lo ? _mm256_loadu_ps(y+(size_t)(o+0)*ow+t*24+0) : _mm256_setzero_ps();
__m256 a01=lo ? _mm256_loadu_ps(y+(size_t)(o+0)*ow+t*24+8) : _mm256_setzero_ps();
__m256 a02=lo ? _mm256_loadu_ps(y+(size_t)(o+0)*ow+t*24+16) : _mm256_setzero_ps();
__m256 a10=lo ? _mm256_loadu_ps(y+(size_t)(o+1)*ow+t*24+0) : _mm256_setzero_ps();
__m256 a11=lo ? _mm256_loadu_ps(y+(size_t)(o+1)*ow+t*24+8) : _mm256_setzero_ps();
__m256 a12=lo ? _mm256_loadu_ps(y+(size_t)(o+1)*ow+t*24+16) : _mm256_setzero_ps();
__m256 a20=lo ? _mm256_loadu_ps(y+(size_t)(o+2)*ow+t*24+0) : _mm256_setzero_ps();
__m256 a21=lo ? _mm256_loadu_ps(y+(size_t)(o+2)*ow+t*24+8) : _mm256_setzero_ps();
__m256 a22=lo ? _mm256_loadu_ps(y+(size_t)(o+2)*ow+t*24+16) : _mm256_setzero_ps();
__m256 a30=lo ? _mm256_loadu_ps(y+(size_t)(o+3)*ow+t*24+0) : _mm256_setzero_ps();
__m256 a31=lo ? _mm256_loadu_ps(y+(size_t)(o+3)*ow+t*24+8) : _mm256_setzero_ps();
__m256 a32=lo ? _mm256_loadu_ps(y+(size_t)(o+3)*ow+t*24+16) : _mm256_setzero_ps();
for(int c=lo;c<end;c++){
#pragma GCC unroll 3
for(int r=0;r<3;r++){
#pragma GCC unroll 3
for(int k=0;k<3;k++){
__m256 x0=_mm256_loadu_ps(x+((size_t)c*hi+r)*wi+t*24+k+0);
__m256 x1=_mm256_loadu_ps(x+((size_t)c*hi+r)*wi+t*24+k+8);
__m256 x2=_mm256_loadu_ps(x+((size_t)c*hi+r)*wi+t*24+k+16);
__m256 w0=_mm256_broadcast_ss(w+((size_t)(o+0)*ci+c)*9+r*3+k);
a00=_mm256_fmadd_ps(x0,w0,a00);
a01=_mm256_fmadd_ps(x1,w0,a01);
a02=_mm256_fmadd_ps(x2,w0,a02);
__m256 w1=_mm256_broadcast_ss(w+((size_t)(o+1)*ci+c)*9+r*3+k);
a10=_mm256_fmadd_ps(x0,w1,a10);
a11=_mm256_fmadd_ps(x1,w1,a11);
a12=_mm256_fmadd_ps(x2,w1,a12);
__m256 w2=_mm256_broadcast_ss(w+((size_t)(o+2)*ci+c)*9+r*3+k);
a20=_mm256_fmadd_ps(x0,w2,a20);
a21=_mm256_fmadd_ps(x1,w2,a21);
a22=_mm256_fmadd_ps(x2,w2,a22);
__m256 w3=_mm256_broadcast_ss(w+((size_t)(o+3)*ci+c)*9+r*3+k);
a30=_mm256_fmadd_ps(x0,w3,a30);
a31=_mm256_fmadd_ps(x1,w3,a31);
a32=_mm256_fmadd_ps(x2,w3,a32);
}}}
_mm256_storeu_ps(y+(size_t)(o+0)*ow+t*24+0,a00);
_mm256_storeu_ps(y+(size_t)(o+0)*ow+t*24+8,a01);
_mm256_storeu_ps(y+(size_t)(o+0)*ow+t*24+16,a02);
_mm256_storeu_ps(y+(size_t)(o+1)*ow+t*24+0,a10);
_mm256_storeu_ps(y+(size_t)(o+1)*ow+t*24+8,a11);
_mm256_storeu_ps(y+(size_t)(o+1)*ow+t*24+16,a12);
_mm256_storeu_ps(y+(size_t)(o+2)*ow+t*24+0,a20);
_mm256_storeu_ps(y+(size_t)(o+2)*ow+t*24+8,a21);
_mm256_storeu_ps(y+(size_t)(o+2)*ow+t*24+16,a22);
_mm256_storeu_ps(y+(size_t)(o+3)*ow+t*24+0,a30);
_mm256_storeu_ps(y+(size_t)(o+3)*ow+t*24+8,a31);
_mm256_storeu_ps(y+(size_t)(o+3)*ow+t*24+16,a32);
}
static int mn(int a,int b){return a<b?a:b;}
void run(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int nt,int mode,int bc,int bo,int bt){
int ow=nt*24;
if(mode==0){for(int t=0;t<nt;t++)for(int o=0;o<co;o+=4)micro(x,w,y,ci,co,hi,wi,ow,t,o,0,ci);return;}
if(mode==1){
for(int tt=0;tt<nt;tt+=bt){
for(int oo=0;oo<co;oo+=bo){
for(int cc=0;cc<ci;cc+=bc){
for(int t=tt;t<mn(tt+bt,nt);t++)for(int o=oo;o<mn(oo+bo,co);o+=4)micro(x,w,y,ci,co,hi,wi,ow,t,o,cc,mn(cc+bc,ci));
}}}}
if(mode==2){
for(int tt=0;tt<nt;tt+=bt){
for(int cc=0;cc<ci;cc+=bc){
for(int oo=0;oo<co;oo+=bo){
for(int t=tt;t<mn(tt+bt,nt);t++)for(int o=oo;o<mn(oo+bo,co);o+=4)micro(x,w,y,ci,co,hi,wi,ow,t,o,cc,mn(cc+bc,ci));
}}}}
if(mode==3){
for(int oo=0;oo<co;oo+=bo){
for(int cc=0;cc<ci;cc+=bc){
for(int tt=0;tt<nt;tt+=bt){
for(int t=tt;t<mn(tt+bt,nt);t++)for(int o=oo;o<mn(oo+bo,co);o+=4)micro(x,w,y,ci,co,hi,wi,ow,t,o,cc,mn(cc+bc,ci));
}}}}
if(mode==4){
for(int cc=0;cc<ci;cc+=bc){
for(int tt=0;tt<nt;tt+=bt){
for(int oo=0;oo<co;oo+=bo){
for(int t=tt;t<mn(tt+bt,nt);t++)for(int o=oo;o<mn(oo+bo,co);o+=4)micro(x,w,y,ci,co,hi,wi,ow,t,o,cc,mn(cc+bc,ci));
}}}}
}