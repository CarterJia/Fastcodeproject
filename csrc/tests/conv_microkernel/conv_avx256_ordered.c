/* Ordering experiments: 1 reverse channels/lanes; 2 paired channels;
 * 3 input-vector-major. Same per-output reduction order and 24x4 tile.
 * Some schedules require extra live temporaries: inspect generated spills. */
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
#ifndef ORDER
#define ORDER 1
#endif

#if ORDER == 1
#define TAP(ROW,COL) do { \
 const float *p=a+(ROW)*(ptrdiff_t)wi+(COL); \
 __m256 a0=_mm256_loadu_ps(p),a1=_mm256_loadu_ps(p+8),a2=_mm256_loadu_ps(p+16); \
 { __m256 t3=_mm256_broadcast_ss(w3+(ROW)*3+(COL)); \
 c32=_mm256_fmadd_ps(a2,t3,c32); \
 c31=_mm256_fmadd_ps(a1,t3,c31); \
 c30=_mm256_fmadd_ps(a0,t3,c30); \
 } \
 { __m256 t2=_mm256_broadcast_ss(w2+(ROW)*3+(COL)); \
 c22=_mm256_fmadd_ps(a2,t2,c22); \
 c21=_mm256_fmadd_ps(a1,t2,c21); \
 c20=_mm256_fmadd_ps(a0,t2,c20); \
 } \
 { __m256 t1=_mm256_broadcast_ss(w1+(ROW)*3+(COL)); \
 c12=_mm256_fmadd_ps(a2,t1,c12); \
 c11=_mm256_fmadd_ps(a1,t1,c11); \
 c10=_mm256_fmadd_ps(a0,t1,c10); \
 } \
 { __m256 t0=_mm256_broadcast_ss(w0+(ROW)*3+(COL)); \
 c02=_mm256_fmadd_ps(a2,t0,c02); \
 c01=_mm256_fmadd_ps(a1,t0,c01); \
 c00=_mm256_fmadd_ps(a0,t0,c00); \
 } \
} while(0)
#elif ORDER == 2
#define TAP(ROW,COL) do { \
 const float *p=a+(ROW)*(ptrdiff_t)wi+(COL); \
 __m256 a0=_mm256_loadu_ps(p),a1=_mm256_loadu_ps(p+8),a2=_mm256_loadu_ps(p+16); \
 { __m256 t0=_mm256_broadcast_ss(w0+(ROW)*3+(COL)),t1=_mm256_broadcast_ss(w1+(ROW)*3+(COL)); \
 c00=_mm256_fmadd_ps(a0,t0,c00); \
 c10=_mm256_fmadd_ps(a0,t1,c10); \
 c01=_mm256_fmadd_ps(a1,t0,c01); \
 c11=_mm256_fmadd_ps(a1,t1,c11); \
 c02=_mm256_fmadd_ps(a2,t0,c02); \
 c12=_mm256_fmadd_ps(a2,t1,c12); \
 } \
 { __m256 t2=_mm256_broadcast_ss(w2+(ROW)*3+(COL)),t3=_mm256_broadcast_ss(w3+(ROW)*3+(COL)); \
 c20=_mm256_fmadd_ps(a0,t2,c20); \
 c30=_mm256_fmadd_ps(a0,t3,c30); \
 c21=_mm256_fmadd_ps(a1,t2,c21); \
 c31=_mm256_fmadd_ps(a1,t3,c31); \
 c22=_mm256_fmadd_ps(a2,t2,c22); \
 c32=_mm256_fmadd_ps(a2,t3,c32); \
 } \
} while(0)
#elif ORDER == 3
#define TAP(ROW,COL) do { \
 const float *p=a+(ROW)*(ptrdiff_t)wi+(COL); \
 __m256 t0=_mm256_broadcast_ss(w0+(ROW)*3+(COL)); \
 __m256 t1=_mm256_broadcast_ss(w1+(ROW)*3+(COL)); \
 __m256 t2=_mm256_broadcast_ss(w2+(ROW)*3+(COL)); \
 __m256 t3=_mm256_broadcast_ss(w3+(ROW)*3+(COL)); \
 { __m256 a0=_mm256_loadu_ps(p+0); \
 c00=_mm256_fmadd_ps(a0,t0,c00); \
 c10=_mm256_fmadd_ps(a0,t1,c10); \
 c20=_mm256_fmadd_ps(a0,t2,c20); \
 c30=_mm256_fmadd_ps(a0,t3,c30); \
 } \
 { __m256 a1=_mm256_loadu_ps(p+8); \
 c01=_mm256_fmadd_ps(a1,t0,c01); \
 c11=_mm256_fmadd_ps(a1,t1,c11); \
 c21=_mm256_fmadd_ps(a1,t2,c21); \
 c31=_mm256_fmadd_ps(a1,t3,c31); \
 } \
 { __m256 a2=_mm256_loadu_ps(p+16); \
 c02=_mm256_fmadd_ps(a2,t0,c02); \
 c12=_mm256_fmadd_ps(a2,t1,c12); \
 c22=_mm256_fmadd_ps(a2,t2,c22); \
 c32=_mm256_fmadd_ps(a2,t3,c32); \
 } \
} while(0)
#else
#error ORDER must be 1, 2, or 3
#endif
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
