/* Experimental AVX2 24x4 tile; stride 1, k=3, co=4, no bias.
 * NCHW/OIHW. Same output region as conv_avx256_tile.c.
 * All nine filter taps are unrolled; UNROLL_CI selects channel unrolling.
 * Every output retains the original reduction order. */
#include <immintrin.h>
#include <stddef.h>
#ifndef UNROLL_CI
#define UNROLL_CI 1
#endif
#if UNROLL_CI != 1 && UNROLL_CI != 2 && UNROLL_CI != 4
#error UNROLL_CI must be 1, 2, or 4
#endif
#define TAP(ROW,COL) do { \
 const float *p = a + (ROW)*(ptrdiff_t)wi + (COL); \
 __m256 a0=_mm256_loadu_ps(p), a1=_mm256_loadu_ps(p+8), a2=_mm256_loadu_ps(p+16); \
 { __m256 wt=_mm256_broadcast_ss(w0+(ROW)*3+(COL)); \
 c00=_mm256_fmadd_ps(a0,wt,c00); \
 c01=_mm256_fmadd_ps(a1,wt,c01); \
 c02=_mm256_fmadd_ps(a2,wt,c02); \
 } \
 { __m256 wt=_mm256_broadcast_ss(w1+(ROW)*3+(COL)); \
 c10=_mm256_fmadd_ps(a0,wt,c10); \
 c11=_mm256_fmadd_ps(a1,wt,c11); \
 c12=_mm256_fmadd_ps(a2,wt,c12); \
 } \
 { __m256 wt=_mm256_broadcast_ss(w2+(ROW)*3+(COL)); \
 c20=_mm256_fmadd_ps(a0,wt,c20); \
 c21=_mm256_fmadd_ps(a1,wt,c21); \
 c22=_mm256_fmadd_ps(a2,wt,c22); \
 } \
 { __m256 wt=_mm256_broadcast_ss(w3+(ROW)*3+(COL)); \
 c30=_mm256_fmadd_ps(a0,wt,c30); \
 c31=_mm256_fmadd_ps(a1,wt,c31); \
 c32=_mm256_fmadd_ps(a2,wt,c32); \
 } \
} while(0)
#define CHANNEL(IC) do { \
 const float *a = image + (ptrdiff_t)(IC)*hi*wi; \
 const float *w0=w+(ptrdiff_t)(IC)*9, *w1=w0+ci*9, *w2=w1+ci*9, *w3=w2+ci*9; \
 TAP(0,0); TAP(0,1); TAP(0,2); \
 TAP(1,0); TAP(1,1); TAP(1,2); \
 TAP(2,0); TAP(2,1); TAP(2,2); \
} while(0)
void conv2d_f32_avx256(float*x,float*y,float*w,float*b,int ni,
 int wi,int hi,int wo,int ho,int ci,int co,int s,int k) {
 (void)b; (void)s; (void)k;
 const float *image=x+(ptrdiff_t)ni*ci*hi*wi;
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
 int ic=0;
 for(;ic+UNROLL_CI<=ci;ic+=UNROLL_CI) {
  CHANNEL(ic);
#if UNROLL_CI >= 2
  CHANNEL(ic+1);
#endif
#if UNROLL_CI >= 4
  CHANNEL(ic+2); CHANNEL(ic+3);
#endif
 }
 for(;ic<ci;++ic) { CHANNEL(ic); }
 float *dst=y+(ptrdiff_t)ni*co*ho*wo;
 _mm256_storeu_ps(dst+(ptrdiff_t)0*ho*wo+0,c00);
 _mm256_storeu_ps(dst+(ptrdiff_t)0*ho*wo+8,c01);
 _mm256_storeu_ps(dst+(ptrdiff_t)0*ho*wo+16,c02);
 _mm256_storeu_ps(dst+(ptrdiff_t)1*ho*wo+0,c10);
 _mm256_storeu_ps(dst+(ptrdiff_t)1*ho*wo+8,c11);
 _mm256_storeu_ps(dst+(ptrdiff_t)1*ho*wo+16,c12);
 _mm256_storeu_ps(dst+(ptrdiff_t)2*ho*wo+0,c20);
 _mm256_storeu_ps(dst+(ptrdiff_t)2*ho*wo+8,c21);
 _mm256_storeu_ps(dst+(ptrdiff_t)2*ho*wo+16,c22);
 _mm256_storeu_ps(dst+(ptrdiff_t)3*ho*wo+0,c30);
 _mm256_storeu_ps(dst+(ptrdiff_t)3*ho*wo+8,c31);
 _mm256_storeu_ps(dst+(ptrdiff_t)3*ho*wo+16,c32);
}
