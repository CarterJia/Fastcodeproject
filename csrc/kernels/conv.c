#include "conv.h"

#include <immintrin.h>
#include <limits.h>
#include <stddef.h>

/* AVX-512F is isolated to these helpers, so ordinary make needs no ISA flags.
 * The public entry point rejects unsupported CPUs before executing SIMD code. */
#define AVX512 __attribute__((target("avx512f"), noinline))

/* Interior 4-output-channel x 6-vector microkernel, horizontal stride 1.
 * Each accumulator is 16 FP32 outputs. The complete ci*kh*kw reduction
 * stays in registers. Horizontal bounds are established by the caller.
 * Vertical padding rows contribute zero and are skipped.
 */
static AVX512 void tile_4x96_s1(
    const float *x, const float *weight, const float *bias, float *y,
    int64_t ci, int64_t hi, int64_t wi, int64_t ho, int64_t wo,
    int64_t kh, int64_t kw, int64_t sh, int64_t ph,
    int64_t oc, int64_t oy, int64_t ix, int64_t ox)
{
    const int64_t filter_size = ci * kh * kw;
    const float *w0 = weight + oc * filter_size;
    const float *w1 = w0 + filter_size;
    const float *w2 = w1 + filter_size;
    const float *w3 = w2 + filter_size;
    __m512 c00 = _mm512_set1_ps(bias ? bias[oc+0] : 0.0f);
    __m512 c01 = c00;
    __m512 c02 = c00;
    __m512 c03 = c00;
    __m512 c04 = c00;
    __m512 c05 = c00;
    __m512 c10 = _mm512_set1_ps(bias ? bias[oc+1] : 0.0f);
    __m512 c11 = c10;
    __m512 c12 = c10;
    __m512 c13 = c10;
    __m512 c14 = c10;
    __m512 c15 = c10;
    __m512 c20 = _mm512_set1_ps(bias ? bias[oc+2] : 0.0f);
    __m512 c21 = c20;
    __m512 c22 = c20;
    __m512 c23 = c20;
    __m512 c24 = c20;
    __m512 c25 = c20;
    __m512 c30 = _mm512_set1_ps(bias ? bias[oc+3] : 0.0f);
    __m512 c31 = c30;
    __m512 c32 = c30;
    __m512 c33 = c30;
    __m512 c34 = c30;
    __m512 c35 = c30;
    for (int64_t ic=0; ic<ci; ++ic)
        for (int64_t ky=0; ky<kh; ++ky) {
            const int64_t iy = oy*sh + ky - ph;
            if (iy < 0 || iy >= hi) continue;
            const float *row = x + (ic*hi + iy)*wi + ix;
            const int64_t base = (ic*kh + ky)*kw;
            for (int64_t kx=0; kx<kw; ++kx) {
                __m512 a0 = _mm512_loadu_ps(row + kx + 0);
                __m512 a1 = _mm512_loadu_ps(row + kx + 16);
                __m512 a2 = _mm512_loadu_ps(row + kx + 32);
                __m512 a3 = _mm512_loadu_ps(row + kx + 48);
                __m512 a4 = _mm512_loadu_ps(row + kx + 64);
                __m512 a5 = _mm512_loadu_ps(row + kx + 80);
                __m512 w;
                w = _mm512_set1_ps(w0[base+kx]);
                c00 = _mm512_fmadd_ps(a0, w, c00);
                c01 = _mm512_fmadd_ps(a1, w, c01);
                c02 = _mm512_fmadd_ps(a2, w, c02);
                c03 = _mm512_fmadd_ps(a3, w, c03);
                c04 = _mm512_fmadd_ps(a4, w, c04);
                c05 = _mm512_fmadd_ps(a5, w, c05);
                w = _mm512_set1_ps(w1[base+kx]);
                c10 = _mm512_fmadd_ps(a0, w, c10);
                c11 = _mm512_fmadd_ps(a1, w, c11);
                c12 = _mm512_fmadd_ps(a2, w, c12);
                c13 = _mm512_fmadd_ps(a3, w, c13);
                c14 = _mm512_fmadd_ps(a4, w, c14);
                c15 = _mm512_fmadd_ps(a5, w, c15);
                w = _mm512_set1_ps(w2[base+kx]);
                c20 = _mm512_fmadd_ps(a0, w, c20);
                c21 = _mm512_fmadd_ps(a1, w, c21);
                c22 = _mm512_fmadd_ps(a2, w, c22);
                c23 = _mm512_fmadd_ps(a3, w, c23);
                c24 = _mm512_fmadd_ps(a4, w, c24);
                c25 = _mm512_fmadd_ps(a5, w, c25);
                w = _mm512_set1_ps(w3[base+kx]);
                c30 = _mm512_fmadd_ps(a0, w, c30);
                c31 = _mm512_fmadd_ps(a1, w, c31);
                c32 = _mm512_fmadd_ps(a2, w, c32);
                c33 = _mm512_fmadd_ps(a3, w, c33);
                c34 = _mm512_fmadd_ps(a4, w, c34);
                c35 = _mm512_fmadd_ps(a5, w, c35);
            }
        }
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 0, c00);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 16, c01);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 32, c02);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 48, c03);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 64, c04);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 80, c05);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 0, c10);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 16, c11);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 32, c12);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 48, c13);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 64, c14);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 80, c15);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 0, c20);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 16, c21);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 32, c22);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 48, c23);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 64, c24);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 80, c25);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 0, c30);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 16, c31);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 32, c32);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 48, c33);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 64, c34);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 80, c35);
}

/* Interior 4-output-channel x 6-vector microkernel, horizontal stride 2.
 * Each accumulator is 16 FP32 outputs. The complete ci*kh*kw reduction
 * stays in registers. Horizontal bounds are established by the caller.
 * Vertical padding rows contribute zero and are skipped.
 */
static AVX512 void tile_4x96_s2(
    const float *x, const float *weight, const float *bias, float *y,
    int64_t ci, int64_t hi, int64_t wi, int64_t ho, int64_t wo,
    int64_t kh, int64_t kw, int64_t sh, int64_t ph,
    int64_t oc, int64_t oy, int64_t ix, int64_t ox)
{
    const int64_t filter_size = ci * kh * kw;
    const float *w0 = weight + oc * filter_size;
    const float *w1 = w0 + filter_size;
    const float *w2 = w1 + filter_size;
    const float *w3 = w2 + filter_size;
    __m512 c00 = _mm512_set1_ps(bias ? bias[oc+0] : 0.0f);
    __m512 c01 = c00;
    __m512 c02 = c00;
    __m512 c03 = c00;
    __m512 c04 = c00;
    __m512 c05 = c00;
    __m512 c10 = _mm512_set1_ps(bias ? bias[oc+1] : 0.0f);
    __m512 c11 = c10;
    __m512 c12 = c10;
    __m512 c13 = c10;
    __m512 c14 = c10;
    __m512 c15 = c10;
    __m512 c20 = _mm512_set1_ps(bias ? bias[oc+2] : 0.0f);
    __m512 c21 = c20;
    __m512 c22 = c20;
    __m512 c23 = c20;
    __m512 c24 = c20;
    __m512 c25 = c20;
    __m512 c30 = _mm512_set1_ps(bias ? bias[oc+3] : 0.0f);
    __m512 c31 = c30;
    __m512 c32 = c30;
    __m512 c33 = c30;
    __m512 c34 = c30;
    __m512 c35 = c30;
    const __m512i offsets = _mm512_setr_epi32(0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30);
    for (int64_t ic=0; ic<ci; ++ic)
        for (int64_t ky=0; ky<kh; ++ky) {
            const int64_t iy = oy*sh + ky - ph;
            if (iy < 0 || iy >= hi) continue;
            const float *row = x + (ic*hi + iy)*wi + ix;
            const int64_t base = (ic*kh + ky)*kw;
            for (int64_t kx=0; kx<kw; ++kx) {
                __m512 a0 = _mm512_i32gather_ps(offsets, row + kx + 0, 4);
                __m512 a1 = _mm512_i32gather_ps(offsets, row + kx + 32, 4);
                __m512 a2 = _mm512_i32gather_ps(offsets, row + kx + 64, 4);
                __m512 a3 = _mm512_i32gather_ps(offsets, row + kx + 96, 4);
                __m512 a4 = _mm512_i32gather_ps(offsets, row + kx + 128, 4);
                __m512 a5 = _mm512_i32gather_ps(offsets, row + kx + 160, 4);
                __m512 w;
                w = _mm512_set1_ps(w0[base+kx]);
                c00 = _mm512_fmadd_ps(a0, w, c00);
                c01 = _mm512_fmadd_ps(a1, w, c01);
                c02 = _mm512_fmadd_ps(a2, w, c02);
                c03 = _mm512_fmadd_ps(a3, w, c03);
                c04 = _mm512_fmadd_ps(a4, w, c04);
                c05 = _mm512_fmadd_ps(a5, w, c05);
                w = _mm512_set1_ps(w1[base+kx]);
                c10 = _mm512_fmadd_ps(a0, w, c10);
                c11 = _mm512_fmadd_ps(a1, w, c11);
                c12 = _mm512_fmadd_ps(a2, w, c12);
                c13 = _mm512_fmadd_ps(a3, w, c13);
                c14 = _mm512_fmadd_ps(a4, w, c14);
                c15 = _mm512_fmadd_ps(a5, w, c15);
                w = _mm512_set1_ps(w2[base+kx]);
                c20 = _mm512_fmadd_ps(a0, w, c20);
                c21 = _mm512_fmadd_ps(a1, w, c21);
                c22 = _mm512_fmadd_ps(a2, w, c22);
                c23 = _mm512_fmadd_ps(a3, w, c23);
                c24 = _mm512_fmadd_ps(a4, w, c24);
                c25 = _mm512_fmadd_ps(a5, w, c25);
                w = _mm512_set1_ps(w3[base+kx]);
                c30 = _mm512_fmadd_ps(a0, w, c30);
                c31 = _mm512_fmadd_ps(a1, w, c31);
                c32 = _mm512_fmadd_ps(a2, w, c32);
                c33 = _mm512_fmadd_ps(a3, w, c33);
                c34 = _mm512_fmadd_ps(a4, w, c34);
                c35 = _mm512_fmadd_ps(a5, w, c35);
            }
        }
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 0, c00);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 16, c01);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 32, c02);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 48, c03);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 64, c04);
    _mm512_storeu_ps(y + ((oc+0)*ho + oy)*wo + ox + 80, c05);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 0, c10);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 16, c11);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 32, c12);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 48, c13);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 64, c14);
    _mm512_storeu_ps(y + ((oc+1)*ho + oy)*wo + ox + 80, c15);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 0, c20);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 16, c21);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 32, c22);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 48, c23);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 64, c24);
    _mm512_storeu_ps(y + ((oc+2)*ho + oy)*wo + ox + 80, c25);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 0, c30);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 16, c31);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 32, c32);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 48, c33);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 64, c34);
    _mm512_storeu_ps(y + ((oc+3)*ho + oy)*wo + ox + 80, c35);
}

/* Boundary/remainder path: up to four channels x sixteen output positions.
 * Gather indices are relative to a valid row base. Masked-off lanes never
 * read padding or cross the allocation boundary. No padded copy is needed. */
static AVX512 void tile_4x16(
    const float *x, const float *weight, const float *bias, float *y,
    int64_t ci, int64_t hi, int64_t wi, int64_t co, int64_t ho, int64_t wo,
    int64_t kh, int64_t kw, int64_t sh, int64_t sw, int64_t ph, int64_t pw,
    int64_t oc, int64_t oy, int64_t ox)
{
    const int count = (int)(wo-ox < 16 ? wo-ox : 16);
    const __mmask16 output_mask = (__mmask16)((1u << count)-1u);
    const int channels = (int)(co-oc < 4 ? co-oc : 4);
    /* Explicit names avoid an addressable array of accumulators on the stack. */
    __m512 c0 = _mm512_set1_ps(bias ? bias[oc] : 0.0f);
    __m512 c1 = _mm512_set1_ps(bias && channels>1 ? bias[oc+1] : 0.0f);
    __m512 c2 = _mm512_set1_ps(bias && channels>2 ? bias[oc+2] : 0.0f);
    __m512 c3 = _mm512_set1_ps(bias && channels>3 ? bias[oc+3] : 0.0f);
    const __m512i lanes = _mm512_setr_epi32(0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15);
    const __m512i step = _mm512_mullo_epi32(lanes, _mm512_set1_epi32((int)sw));
    for (int64_t ic=0; ic<ci; ++ic)
        for (int64_t ky=0; ky<kh; ++ky) {
            const int64_t iy=oy*sh+ky-ph;
            if (iy<0 || iy>=hi) continue;
            const float *row=x+(ic*hi+iy)*wi;
            for (int64_t kx=0; kx<kw; ++kx) {
                const int64_t start=ox*sw+kx-pw;
                __m512i index=_mm512_add_epi32(step,_mm512_set1_epi32((int)start));
                __mmask16 mask=output_mask &
                    _mm512_cmp_epi32_mask(index,_mm512_setzero_si512(),_MM_CMPINT_GE) &
                    _mm512_cmp_epi32_mask(index,_mm512_set1_epi32((int)wi),_MM_CMPINT_LT);
                __m512 a=_mm512_mask_i32gather_ps(_mm512_setzero_ps(),mask,index,row,4);
                const int64_t offset=((oc*ci+ic)*kh+ky)*kw+kx;
                const int64_t fs=ci*kh*kw;
                c0=_mm512_fmadd_ps(a,_mm512_set1_ps(weight[offset]),c0);
                if (channels>1) c1=_mm512_fmadd_ps(a,_mm512_set1_ps(weight[offset+fs]),c1);
                if (channels>2) c2=_mm512_fmadd_ps(a,_mm512_set1_ps(weight[offset+2*fs]),c2);
                if (channels>3) c3=_mm512_fmadd_ps(a,_mm512_set1_ps(weight[offset+3*fs]),c3);
            }
        }
    float *dst=y+(oc*ho+oy)*wo+ox;
    _mm512_mask_storeu_ps(dst,output_mask,c0);
    if (channels>1) _mm512_mask_storeu_ps(dst+ho*wo,output_mask,c1);
    if (channels>2) _mm512_mask_storeu_ps(dst+2*ho*wo,output_mask,c2);
    if (channels>3) _mm512_mask_storeu_ps(dst+3*ho*wo,output_mask,c3);
}

/* Full-operation wrapper: schedule register tiles; no activation or packing. */
int conv2d_f32(const float *x, const float *weight, const float *bias,
               float *y, int64_t n, int64_t ci, int64_t hi, int64_t wi,
               int64_t co, int64_t kh, int64_t kw,
               int64_t sh, int64_t sw, int64_t ph, int64_t pw)
{
    if (!x || !weight || !y || n<=0 || ci<=0 || hi<=0 || wi<=0 || co<=0 ||
        kh<=0 || kw<=0 || sh<=0 || sw<=0 || ph<0 || pw<0)
        return 1;
    /* Bound dimensions/products for pointer arithmetic and 32-bit gather
     * indices. All model/test shapes are far below these limits. */
    const int64_t dims[] = {n,ci,hi,wi,co,kh,kw,sh,sw,ph,pw};
    for (unsigned i=0; i<sizeof(dims)/sizeof(dims[0]); ++i)
        if (dims[i]>1000000) return 1;
    const int64_t nh=hi+2*ph-kh, nw=wi+2*pw-kw;
    if (nh<0 || nw<0) return 1;
    const int64_t ho=nh/sh+1, wo=nw/sw+1;
    const int64_t shapes[3][4]={{n,ci,hi,wi},{co,ci,kh,kw},{n,co,ho,wo}};
    for (int a=0; a<3; ++a) {
        size_t elements=1;
        for (int b=0; b<4; ++b) {
            if ((size_t)shapes[a][b] > (size_t)PTRDIFF_MAX/sizeof(float)/elements)
                return 1;
            elements *= (size_t)shapes[a][b];
        }
    }
    if (!__builtin_cpu_supports("avx512f")) return 2;
    for (int64_t batch=0; batch<n; ++batch) {
        const float *input=x+batch*ci*hi*wi;
        float *output=y+batch*co*ho*wo;
        for (int64_t oc=0; oc<co; oc+=4)
            for (int64_t oy=0; oy<ho; ++oy)
                for (int64_t ox=0; ox<wo;) {
                    const int64_t ix=ox*sw-pw;
                    if (oc+4<=co && ox+96<=wo && ix>=0 &&
                        ix+95*sw+kw<=wi && (sw==1 || sw==2)) {
                        if (sw==1)
                            tile_4x96_s1(input,weight,bias,output,ci,hi,wi,ho,wo,
                                        kh,kw,sh,ph,oc,oy,ix,ox);
                        else
                            tile_4x96_s2(input,weight,bias,output,ci,hi,wi,ho,wo,
                                        kh,kw,sh,ph,oc,oy,ix,ox);
                        ox+=96;
                    } else {
                        tile_4x16(input,weight,bias,output,ci,hi,wi,co,ho,wo,
                                  kh,kw,sh,sw,ph,pw,oc,oy,ox);
                        ox+=16;
                    }
                }
    }
    return 0;
}

/*
 * TODO: Kernel and memory-hierarchy design recap (replaces the old line-27 notes).
 * A microkernel computes a register-sized output tile, not necessarily a whole
 * layer. This one uses O=4 output channels and V=6 vectors of 16 spatial
 * positions: 24 accumulator registers + 6 input vectors + 1 broadcast weight
 * = 31 conceptual ZMM registers. Stride-2 gather offsets also need a register.
 * Compiler allocation must be checked in assembly; occupancy alone is not
 * performance. The same weight is reused across all six spatial vectors;
 * every input vector is reused across the four output channels.
 *
 * Initialize with bias once, accumulate all ci*kh*kw contributions inside
 * the call, then store completed outputs. Registers need not survive calls.
 * The conv2d_f32 wrapper repeatedly calls tiles across batch/channels/space.
 * Only blocking the reduction across calls would require reloading partial
 * sums (and adding bias only for the first reduction block).
 *
 * Spatial tiles count OUTPUT positions, not input elements. Rows need not
 * be divisible by 96: a smaller masked path handles remainders and padding.
 * The original input is unpadded NCHW; weights are OIHW, not CIOHW.
 * There is no SiLU/residual fusion. BN is folded before inference.
 *
 * Phase 0: proposal, scope, team, reference baseline.
 * Phase 1: analyze computations, select independent outputs from hardware
 * throughput/latency and register limits, design and implement the microkernel.
 * Phase 2: finish/measure the kernel, inspect assembly and explain departures
 * from peak; DESIGN memory movement to supply the kernel.
 * Phase 3: IMPLEMENT memory movement and cross-kernel optimizations, initial
 * parallelization, and final report/presentation.
 *
 * Memory movement (lectures 6-8) means cache-aware call order, spatial/channel
 * blocking, and optional packed layouts. Reuse input across filters and
 * weights across spatial tiles before eviction. Account for input halos,
 * output partial sums, cache lines/sets/ways, and packing cost. Cache-oblivious
 * recursion is an option, not a requirement. Register tiles and cache tiles
 * are different levels. Start with direct access, then measure alternate
 * loop orders/block sizes/packing; do not assume filling 32 registers wins.
 * On the Silver 4208, one 512-bit FMA/cycle has the same nominal FP32 FLOPs
 * per cycle as two 256-bit FMAs. Compare elapsed time, including data movement.
 */


/*
 * conv2d_f32 parameters (all tensor elements are FP32 / C float):
 *   x      Input tensor [n, ci, hi, wi], contiguous NCHW.
 *   weight Filter weights [co, ci, kh, kw], contiguous OIHW.
 *          There are co filters; each spans all ci input channels and
 *          contains ci * kh * kw weights.
 *   bias   One value per output channel [co]; NULL means no bias.
 *   y      Caller-allocated output [n, co, ho, wo], contiguous NCHW.
 *   n      Batch size (number of images).
 *   ci     Number of input channels.
 *   hi, wi Input height (y dimension) and width (x dimension).
 *   co     Number of output channels, equal to the number of filters.
 *   kh, kw Filter height and width; independent of channel counts.
 *   sh, sw Vertical and horizontal stride.
 *   ph, pw Zero padding on each top/bottom and left/right side.
 *
 * Output dimensions: ho = (hi + 2*ph - kh)/sh + 1,
 *                    wo = (wi + 2*pw - kw)/sw + 1 (integer division).
 * Width is contiguous in NCHW; weights use output/input channel, row, column.
 * Dense convolution only (groups=1, dilation=1). Inputs and output must
 * not overlap. Computes convolution + bias only, with no SiLU or residual.
 * Returns 0 on success, nonzero on failure.
 *
 * First YOLO convolution: ci=3, co=16, kh=kw=3, sh=sw=2, ph=pw=1.
 * Thus 16 filters, each with 3*3*3=27 weights; other layers differ.
 */



// scalar correctness baseline
// int conv2d_f32(const float *x, const float *weight, const float *bias,
//                float *y, int64_t n, int64_t ci, int64_t hi, int64_t wi,
//                int64_t co, int64_t kh, int64_t kw,
//                int64_t sh, int64_t sw, int64_t ph, int64_t pw) {
//     int64_t ho = (hi+2*ph-kh)/sh+1, wo = (wi+2*pw-kw)/sw+1;
//     for (int64_t b=0; b<n; ++b)
//     for (int64_t o=0; o<co; ++o)
//     for (int64_t h=0; h<ho; ++h)
//     for (int64_t w=0; w<wo; ++w) {
//         float acc = bias ? bias[o] : 0.0f;
//         for (int64_t c=0; c<ci; ++c)
//         for (int64_t u=0; u<kh; ++u)
//         for (int64_t v=0; v<kw; ++v) {
//             int64_t ih=h*sh+u-ph, iw=w*sw+v-pw;
//             if (ih>=0 && ih<hi && iw>=0 && iw<wi)
//                 acc += x[((b*ci+c)*hi+ih)*wi+iw] * weight[((o*ci+c)*kh+u)*kw+v];
//         }
//         y[((b*co+o)*ho+h)*wo+w] = acc;
//     }
//     return 0;
// }

