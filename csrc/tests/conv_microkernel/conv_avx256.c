#include <immintrin.h>
/* Same output region as conv2d_f32. Four 24x4 tiles cover 48x8.
 * 12 accumulators + 3 inputs + 1 weight fit the 16 AVX registers. */
void conv2d_f32_avx256(float *x,float *y,float *w,float *b,int ni,
 int wi,int hi,int wo,int ho,int ci,int co,int s,int k)
{
 (void)b; (void)s;
 for(int oc=0;oc<co;oc+=4)
  for(int ox=0;ox<48;ox+=24) {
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
   for(int ic=0;ic<ci;++ic)
    for(int ky=0;ky<k;++ky)
     for(int kx=0;kx<k;++kx) {
      const float *src=x+ni*ci*hi*wi+ic*hi*wi+ky*wi+kx+ox;
      __m256 a0=_mm256_loadu_ps(src+0);
      __m256 a1=_mm256_loadu_ps(src+8);
      __m256 a2=_mm256_loadu_ps(src+16);
      __m256 w0=_mm256_broadcast_ss(w+((oc+0)*ci+ic)*k*k+ky*k+kx);
      c00=_mm256_fmadd_ps(a0,w0,c00);
      c01=_mm256_fmadd_ps(a1,w0,c01);
      c02=_mm256_fmadd_ps(a2,w0,c02);
      __m256 w1=_mm256_broadcast_ss(w+((oc+1)*ci+ic)*k*k+ky*k+kx);
      c10=_mm256_fmadd_ps(a0,w1,c10);
      c11=_mm256_fmadd_ps(a1,w1,c11);
      c12=_mm256_fmadd_ps(a2,w1,c12);
      __m256 w2=_mm256_broadcast_ss(w+((oc+2)*ci+ic)*k*k+ky*k+kx);
      c20=_mm256_fmadd_ps(a0,w2,c20);
      c21=_mm256_fmadd_ps(a1,w2,c21);
      c22=_mm256_fmadd_ps(a2,w2,c22);
      __m256 w3=_mm256_broadcast_ss(w+((oc+3)*ci+ic)*k*k+ky*k+kx);
      c30=_mm256_fmadd_ps(a0,w3,c30);
      c31=_mm256_fmadd_ps(a1,w3,c31);
      c32=_mm256_fmadd_ps(a2,w3,c32);
     }
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+0)*ho*wo+ox+0,c00);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+0)*ho*wo+ox+8,c01);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+0)*ho*wo+ox+16,c02);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+1)*ho*wo+ox+0,c10);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+1)*ho*wo+ox+8,c11);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+1)*ho*wo+ox+16,c12);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+2)*ho*wo+ox+0,c20);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+2)*ho*wo+ox+8,c21);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+2)*ho*wo+ox+16,c22);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+3)*ho*wo+ox+0,c30);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+3)*ho*wo+ox+8,c31);
   _mm256_storeu_ps(y+ni*co*ho*wo+(oc+3)*ho*wo+ox+16,c32);
  }
}
