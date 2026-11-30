#include "conv1x1.h"
#include <immintrin.h>
#include <string.h>

size_t conv1x1_packed_count(conv1x1_shape s) {
    return (size_t)s.n * (((size_t)s.h*s.w+23)/24) * s.ci * 24;
}
void conv1x1_pack(const float *restrict x, float *restrict p, conv1x1_shape s) {
    const size_t spatial=(size_t)s.h*s.w, panels=(spatial+23)/24;
    for (int n=0;n<s.n;++n) for (size_t t=0;t<panels;++t) {
        size_t valid=spatial-t*24;
        if (valid>24) valid=24;
        for (int c=0;c<s.ci;++c) {
            float *dst=p+(((size_t)n*panels+t)*s.ci+c)*24;
            const float *src=x+((size_t)n*s.ci+c)*spatial+t*24;
            memcpy(dst,src,valid*sizeof(float));
            for (size_t j=valid;j<24;++j) dst[j]=0;
        }
    }
}

/* One whole-Cin reduction, 12 accumulators + 3 inputs + 1 live weight.
 * Separate function prevents the driver from eliminating repeated calls.
 * P is [Cin][24]; W is the start of four consecutive OIHW filters.
 * Output channel stride is spatial for normal tiles, 24 for tail scratch. */
__attribute__((noinline))
static void tile4x24(const float *restrict p, const float *restrict w,
                     float *restrict y, size_t ci, size_t out_stride) {
    __m256 a0=_mm256_setzero_ps(), a1=_mm256_setzero_ps(), a2=_mm256_setzero_ps();
    __m256 b0=_mm256_setzero_ps(), b1=_mm256_setzero_ps(), b2=_mm256_setzero_ps();
    __m256 c0=_mm256_setzero_ps(), c1=_mm256_setzero_ps(), c2=_mm256_setzero_ps();
    __m256 d0=_mm256_setzero_ps(), d1=_mm256_setzero_ps(), d2=_mm256_setzero_ps();
    for (size_t k=0;k<ci;++k) {
        __m256 x0=_mm256_loadu_ps(p), x1=_mm256_loadu_ps(p+8), x2=_mm256_loadu_ps(p+16);
        __m256 wt=_mm256_broadcast_ss(w+k);
        a0=_mm256_fmadd_ps(x0,wt,a0); a1=_mm256_fmadd_ps(x1,wt,a1); a2=_mm256_fmadd_ps(x2,wt,a2);
        wt=_mm256_broadcast_ss(w+ci+k);
        b0=_mm256_fmadd_ps(x0,wt,b0); b1=_mm256_fmadd_ps(x1,wt,b1); b2=_mm256_fmadd_ps(x2,wt,b2);
        wt=_mm256_broadcast_ss(w+2*ci+k);
        c0=_mm256_fmadd_ps(x0,wt,c0); c1=_mm256_fmadd_ps(x1,wt,c1); c2=_mm256_fmadd_ps(x2,wt,c2);
        wt=_mm256_broadcast_ss(w+3*ci+k);
        d0=_mm256_fmadd_ps(x0,wt,d0); d1=_mm256_fmadd_ps(x1,wt,d1); d2=_mm256_fmadd_ps(x2,wt,d2);
        p+=24;
    }
    _mm256_storeu_ps(y,a0); _mm256_storeu_ps(y+8,a1); _mm256_storeu_ps(y+16,a2);
    y+=out_stride;
    _mm256_storeu_ps(y,b0); _mm256_storeu_ps(y+8,b1); _mm256_storeu_ps(y+16,b2);
    y+=out_stride;
    _mm256_storeu_ps(y,c0); _mm256_storeu_ps(y+8,c1); _mm256_storeu_ps(y+16,c2);
    y+=out_stride;
    _mm256_storeu_ps(y,d0); _mm256_storeu_ps(y+8,d1); _mm256_storeu_ps(y+16,d2);
}

static void tail_channel(const float *restrict p, const float *restrict w,
                          float *restrict y, size_t ci, size_t valid) {
    __m256 a=_mm256_setzero_ps(), b=_mm256_setzero_ps(), c=_mm256_setzero_ps();
    for (size_t k=0;k<ci;++k,p+=24) {
        __m256 wt=_mm256_broadcast_ss(w+k);
        a=_mm256_fmadd_ps(_mm256_loadu_ps(p),wt,a);
        b=_mm256_fmadd_ps(_mm256_loadu_ps(p+8),wt,b);
        c=_mm256_fmadd_ps(_mm256_loadu_ps(p+16),wt,c);
    }
    float temp[24];
    _mm256_storeu_ps(temp,a); _mm256_storeu_ps(temp+8,b); _mm256_storeu_ps(temp+16,c);
    memcpy(y,temp,valid*sizeof(float));
}

void conv1x1_compute(const float *restrict p, const float *restrict w,
                     float *restrict y, conv1x1_shape s) {
    const size_t spatial=(size_t)s.h*s.w, panels=(spatial+23)/24;
    for (int n=0;n<s.n;++n) for (size_t t=0;t<panels;++t) {
        const float *panel=p+((size_t)n*panels+t)*s.ci*24;
        size_t valid=spatial-24*t;
        if (valid>24) valid=24;
        int o=0;
        for (;o+3<s.co;o+=4) {
            float *dst=y+((size_t)n*s.co+o)*spatial+24*t;
            if (valid==24) tile4x24(panel,w+(size_t)o*s.ci,dst,(size_t)s.ci,spatial);
            else {
                float temp[96];
                tile4x24(panel,w+(size_t)o*s.ci,temp,(size_t)s.ci,24);
                for (int r=0;r<4;++r) memcpy(dst+(size_t)r*spatial,temp+r*24,valid*sizeof(float));
            }
        }
        for (;o<s.co;++o)
            tail_channel(panel,w+(size_t)o*s.ci,y+((size_t)n*s.co+o)*spatial+24*t,
                         (size_t)s.ci,valid);
    }
}
