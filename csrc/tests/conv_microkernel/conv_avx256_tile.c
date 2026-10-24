/* Experimental stride-1, 3x3 convolution tile: row 0, columns 0..23,
 * exactly four output channels, selected image ni. Requires k=3, co=4.
 * 12 accumulators + 3 input vectors + 1 live broadcast = 16 YMM registers.
 * Reduce all input channels and filter rows; explicitly unroll filter columns.
 * Broadcast each channel weight, FMA into three position vectors, then store
 * once after the full reduction. Input/output layout is NCHW, weights OIHW.
 */
#include <immintrin.h>
void conv2d_f32_avx256(float*x,float*y,float*w,float*b,int ni,int wi,int hi,int wo,int ho,int ci,int co,int s,int k){
(void)b;(void)s;(void)co;
__m256 c00=_mm256_setzero_ps();
__m256 c01=_mm256_setzero_ps();
__m256 c02=_mm256_setzero_ps();
__m256 c10=_mm256_setzero_ps();
__m256 c11=_mm256_setzero_ps();
__m256 c12=_mm256_setzero_ps();
__m256 c20=_mm256_setzero_ps();
__m256 c21=_mm256_setzero_ps();
__m256 c22=_mm256_setzero_ps();
__m256 c30=_mm256_setzero_ps();
__m256 c31=_mm256_setzero_ps();
__m256 c32=_mm256_setzero_ps();
for(int ic=0;ic<ci;++ic) for(int ky=0;ky<k;++ky) {
const float *a=x+ni*ci*hi*wi+ic*hi*wi+ky*wi;
const float *w0=w+(0*ci+ic)*k*k+ky*k;
const float *w1=w+(1*ci+ic)*k*k+ky*k;
const float *w2=w+(2*ci+ic)*k*k+ky*k;
const float *w3=w+(3*ci+ic)*k*k+ky*k;
{
__m256 a0=_mm256_loadu_ps(a+0+0);
__m256 a1=_mm256_loadu_ps(a+0+8);
__m256 a2=_mm256_loadu_ps(a+0+16);
__m256 b0=_mm256_broadcast_ss(w0+0);
c00=_mm256_fmadd_ps(a0,b0,c00);
c01=_mm256_fmadd_ps(a1,b0,c01);
c02=_mm256_fmadd_ps(a2,b0,c02);
__m256 b1=_mm256_broadcast_ss(w1+0);
c10=_mm256_fmadd_ps(a0,b1,c10);
c11=_mm256_fmadd_ps(a1,b1,c11);
c12=_mm256_fmadd_ps(a2,b1,c12);
__m256 b2=_mm256_broadcast_ss(w2+0);
c20=_mm256_fmadd_ps(a0,b2,c20);
c21=_mm256_fmadd_ps(a1,b2,c21);
c22=_mm256_fmadd_ps(a2,b2,c22);
__m256 b3=_mm256_broadcast_ss(w3+0);
c30=_mm256_fmadd_ps(a0,b3,c30);
c31=_mm256_fmadd_ps(a1,b3,c31);
c32=_mm256_fmadd_ps(a2,b3,c32);
}
{
__m256 a0=_mm256_loadu_ps(a+1+0);
__m256 a1=_mm256_loadu_ps(a+1+8);
__m256 a2=_mm256_loadu_ps(a+1+16);
__m256 b0=_mm256_broadcast_ss(w0+1);
c00=_mm256_fmadd_ps(a0,b0,c00);
c01=_mm256_fmadd_ps(a1,b0,c01);
c02=_mm256_fmadd_ps(a2,b0,c02);
__m256 b1=_mm256_broadcast_ss(w1+1);
c10=_mm256_fmadd_ps(a0,b1,c10);
c11=_mm256_fmadd_ps(a1,b1,c11);
c12=_mm256_fmadd_ps(a2,b1,c12);
__m256 b2=_mm256_broadcast_ss(w2+1);
c20=_mm256_fmadd_ps(a0,b2,c20);
c21=_mm256_fmadd_ps(a1,b2,c21);
c22=_mm256_fmadd_ps(a2,b2,c22);
__m256 b3=_mm256_broadcast_ss(w3+1);
c30=_mm256_fmadd_ps(a0,b3,c30);
c31=_mm256_fmadd_ps(a1,b3,c31);
c32=_mm256_fmadd_ps(a2,b3,c32);
}
{
__m256 a0=_mm256_loadu_ps(a+2+0);
__m256 a1=_mm256_loadu_ps(a+2+8);
__m256 a2=_mm256_loadu_ps(a+2+16);
__m256 b0=_mm256_broadcast_ss(w0+2);
c00=_mm256_fmadd_ps(a0,b0,c00);
c01=_mm256_fmadd_ps(a1,b0,c01);
c02=_mm256_fmadd_ps(a2,b0,c02);
__m256 b1=_mm256_broadcast_ss(w1+2);
c10=_mm256_fmadd_ps(a0,b1,c10);
c11=_mm256_fmadd_ps(a1,b1,c11);
c12=_mm256_fmadd_ps(a2,b1,c12);
__m256 b2=_mm256_broadcast_ss(w2+2);
c20=_mm256_fmadd_ps(a0,b2,c20);
c21=_mm256_fmadd_ps(a1,b2,c21);
c22=_mm256_fmadd_ps(a2,b2,c22);
__m256 b3=_mm256_broadcast_ss(w3+2);
c30=_mm256_fmadd_ps(a0,b3,c30);
c31=_mm256_fmadd_ps(a1,b3,c31);
c32=_mm256_fmadd_ps(a2,b3,c32);
}
}
_mm256_storeu_ps(y+ni*co*ho*wo+0*ho*wo+0,c00);
_mm256_storeu_ps(y+ni*co*ho*wo+0*ho*wo+8,c01);
_mm256_storeu_ps(y+ni*co*ho*wo+0*ho*wo+16,c02);
_mm256_storeu_ps(y+ni*co*ho*wo+1*ho*wo+0,c10);
_mm256_storeu_ps(y+ni*co*ho*wo+1*ho*wo+8,c11);
_mm256_storeu_ps(y+ni*co*ho*wo+1*ho*wo+16,c12);
_mm256_storeu_ps(y+ni*co*ho*wo+2*ho*wo+0,c20);
_mm256_storeu_ps(y+ni*co*ho*wo+2*ho*wo+8,c21);
_mm256_storeu_ps(y+ni*co*ho*wo+2*ho*wo+16,c22);
_mm256_storeu_ps(y+ni*co*ho*wo+3*ho*wo+0,c30);
_mm256_storeu_ps(y+ni*co*ho*wo+3*ho*wo+8,c31);
_mm256_storeu_ps(y+ni*co*ho*wo+3*ho*wo+16,c32);
}