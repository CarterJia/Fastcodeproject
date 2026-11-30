#include "layer.h"
#include "kernels.h"
#include <immintrin.h>
#include <stdint.h>
#include <math.h>
#include <string.h>

static int valid(size_t ci, size_t co, size_t spatial, int mr) {
    const size_t limit=SIZE_MAX/sizeof(float);
    if (!ci || !co || !spatial || (mr!=4 && mr!=5 && mr!=6 && mr!=10)) return 0;
    if (co>limit-(size_t)mr || ci>limit/24 || ci>limit/(co+(size_t)mr)) return 0;
    return ci<=limit/spatial && co<=limit/spatial;
}

int conv1x1_layer_pack(const float *w, float *pw, size_t ci, size_t co, int mr) {
    if (!w || !pw || !valid(ci,co,1,mr)) return 1;
    size_t m=(size_t)mr;
    for (size_t ob=0; ob<co; ob+=m)
        for (size_t ic=0; ic<ci; ++ic)
            for (size_t r=0; r<m; ++r)
                pw[(ob/m)*ci*m+ic*m+r]=ob+r<co ? w[(ob+r)*ci+ic] : 0.0f;
    return 0;
}

static __attribute__((noinline)) void chunk5(const float *x, const float *w, float *y,
        size_t k, size_t stride, int add) {
    __m256 c0a=add ? _mm256_loadu_ps(y+0*stride+0) : _mm256_setzero_ps();
    __m256 c0b=add ? _mm256_loadu_ps(y+0*stride+8) : _mm256_setzero_ps();
    __m256 c1a=add ? _mm256_loadu_ps(y+1*stride+0) : _mm256_setzero_ps();
    __m256 c1b=add ? _mm256_loadu_ps(y+1*stride+8) : _mm256_setzero_ps();
    __m256 c2a=add ? _mm256_loadu_ps(y+2*stride+0) : _mm256_setzero_ps();
    __m256 c2b=add ? _mm256_loadu_ps(y+2*stride+8) : _mm256_setzero_ps();
    __m256 c3a=add ? _mm256_loadu_ps(y+3*stride+0) : _mm256_setzero_ps();
    __m256 c3b=add ? _mm256_loadu_ps(y+3*stride+8) : _mm256_setzero_ps();
    __m256 c4a=add ? _mm256_loadu_ps(y+4*stride+0) : _mm256_setzero_ps();
    __m256 c4b=add ? _mm256_loadu_ps(y+4*stride+8) : _mm256_setzero_ps();
    for (size_t ic=0; ic<k; ++ic, w+=5) {
        __m256 a=_mm256_loadu_ps(x+ic*16);
        __m256 b=_mm256_loadu_ps(x+ic*16+8);
        __m256 v;
        v=_mm256_broadcast_ss(w+0);
        c0a=_mm256_fmadd_ps(a,v,c0a);
        c0b=_mm256_fmadd_ps(b,v,c0b);
        v=_mm256_broadcast_ss(w+1);
        c1a=_mm256_fmadd_ps(a,v,c1a);
        c1b=_mm256_fmadd_ps(b,v,c1b);
        v=_mm256_broadcast_ss(w+2);
        c2a=_mm256_fmadd_ps(a,v,c2a);
        c2b=_mm256_fmadd_ps(b,v,c2b);
        v=_mm256_broadcast_ss(w+3);
        c3a=_mm256_fmadd_ps(a,v,c3a);
        c3b=_mm256_fmadd_ps(b,v,c3b);
        v=_mm256_broadcast_ss(w+4);
        c4a=_mm256_fmadd_ps(a,v,c4a);
        c4b=_mm256_fmadd_ps(b,v,c4b);
    }
    _mm256_storeu_ps(y+0*stride+0,c0a);
    _mm256_storeu_ps(y+0*stride+8,c0b);
    _mm256_storeu_ps(y+1*stride+0,c1a);
    _mm256_storeu_ps(y+1*stride+8,c1b);
    _mm256_storeu_ps(y+2*stride+0,c2a);
    _mm256_storeu_ps(y+2*stride+8,c2b);
    _mm256_storeu_ps(y+3*stride+0,c3a);
    _mm256_storeu_ps(y+3*stride+8,c3b);
    _mm256_storeu_ps(y+4*stride+0,c4a);
    _mm256_storeu_ps(y+4*stride+8,c4b);
}

static __attribute__((noinline)) void chunk6(const float *x, const float *w, float *y,
        size_t k, size_t stride, int add) {
    __m256 c0a=add ? _mm256_loadu_ps(y+0*stride+0) : _mm256_setzero_ps();
    __m256 c0b=add ? _mm256_loadu_ps(y+0*stride+8) : _mm256_setzero_ps();
    __m256 c1a=add ? _mm256_loadu_ps(y+1*stride+0) : _mm256_setzero_ps();
    __m256 c1b=add ? _mm256_loadu_ps(y+1*stride+8) : _mm256_setzero_ps();
    __m256 c2a=add ? _mm256_loadu_ps(y+2*stride+0) : _mm256_setzero_ps();
    __m256 c2b=add ? _mm256_loadu_ps(y+2*stride+8) : _mm256_setzero_ps();
    __m256 c3a=add ? _mm256_loadu_ps(y+3*stride+0) : _mm256_setzero_ps();
    __m256 c3b=add ? _mm256_loadu_ps(y+3*stride+8) : _mm256_setzero_ps();
    __m256 c4a=add ? _mm256_loadu_ps(y+4*stride+0) : _mm256_setzero_ps();
    __m256 c4b=add ? _mm256_loadu_ps(y+4*stride+8) : _mm256_setzero_ps();
    __m256 c5a=add ? _mm256_loadu_ps(y+5*stride+0) : _mm256_setzero_ps();
    __m256 c5b=add ? _mm256_loadu_ps(y+5*stride+8) : _mm256_setzero_ps();
    for (size_t ic=0; ic<k; ++ic, w+=6) {
        __m256 a=_mm256_loadu_ps(x+ic*16);
        __m256 b=_mm256_loadu_ps(x+ic*16+8);
        __m256 v;
        v=_mm256_broadcast_ss(w+0);
        c0a=_mm256_fmadd_ps(a,v,c0a);
        c0b=_mm256_fmadd_ps(b,v,c0b);
        v=_mm256_broadcast_ss(w+1);
        c1a=_mm256_fmadd_ps(a,v,c1a);
        c1b=_mm256_fmadd_ps(b,v,c1b);
        v=_mm256_broadcast_ss(w+2);
        c2a=_mm256_fmadd_ps(a,v,c2a);
        c2b=_mm256_fmadd_ps(b,v,c2b);
        v=_mm256_broadcast_ss(w+3);
        c3a=_mm256_fmadd_ps(a,v,c3a);
        c3b=_mm256_fmadd_ps(b,v,c3b);
        v=_mm256_broadcast_ss(w+4);
        c4a=_mm256_fmadd_ps(a,v,c4a);
        c4b=_mm256_fmadd_ps(b,v,c4b);
        v=_mm256_broadcast_ss(w+5);
        c5a=_mm256_fmadd_ps(a,v,c5a);
        c5b=_mm256_fmadd_ps(b,v,c5b);
    }
    _mm256_storeu_ps(y+0*stride+0,c0a);
    _mm256_storeu_ps(y+0*stride+8,c0b);
    _mm256_storeu_ps(y+1*stride+0,c1a);
    _mm256_storeu_ps(y+1*stride+8,c1b);
    _mm256_storeu_ps(y+2*stride+0,c2a);
    _mm256_storeu_ps(y+2*stride+8,c2b);
    _mm256_storeu_ps(y+3*stride+0,c3a);
    _mm256_storeu_ps(y+3*stride+8,c3b);
    _mm256_storeu_ps(y+4*stride+0,c4a);
    _mm256_storeu_ps(y+4*stride+8,c4b);
    _mm256_storeu_ps(y+5*stride+0,c5a);
    _mm256_storeu_ps(y+5*stride+8,c5b);
}

/* Full-Cin 4x24/10x8 traversal. One input panel is reused across Cout.
 * Zero-padded weight rows and a bounded output tile handle either tail. */
static int forward_fixed(const float *x, const float *pw, float *y, float *scratch,
                         size_t ci, size_t co, size_t spatial, int mr) {
    size_t m=(size_t)mr, width=mr==4 ? 24 : 8;
    for (size_t p=0; p<spatial; p+=width) {
        size_t count=spatial-p<width ? spatial-p : width;
        if (count==width) {
            if (mr==4) conv1x1_pack_input_24(x+p,scratch,ci,spatial);
            else conv1x1_pack_input_8(x+p,scratch,ci,spatial);
        } else {
            for (size_t ic=0; ic<ci; ++ic) {
                memcpy(scratch+ic*width,x+ic*spatial+p,count*sizeof(float));
                memset(scratch+ic*width+count,0,(width-count)*sizeof(float));
            }
        }
        for (size_t ob=0; ob<co; ob+=m) {
            const float *w=pw+(ob/m)*ci*m;
            size_t rows=co-ob<m ? co-ob : m;
            float tile[4*24]; /* Max of 4*24 and 10*8. */
            int full=count==width && rows==m;
            float *out=full ? y+ob*spatial+p : tile;
            size_t pitch=full ? spatial : width;
            if (mr==4) conv1x1_tile_4x24_both_packed(scratch,w,out,ci,pitch);
            else conv1x1_tile_10x8_both_packed(scratch,w,out,ci,pitch);
            if (!full)
                for (size_t r=0; r<rows; ++r)
                    memcpy(y+(ob+r)*spatial+p,tile+r*width,count*sizeof(float));
        }
    }
    return 0;
}

int conv1x1_layer_packed(const float *x, const float *pw, float *y, float *scratch,
                         size_t ci, size_t co, size_t spatial, int mr, size_t kc) {
    if (!x || !pw || !y || !scratch || !valid(ci,co,spatial,mr)) return 1;
    if (mr==4 || mr==10) {
        if (kc && kc<ci) return 1; /* New fixed tiles reduce all Cin. */
        return forward_fixed(x,pw,y,scratch,ci,co,spatial,mr);
    }
    if (!kc || kc>ci) kc=ci;
    size_t m=(size_t)mr;
    for (size_t p=0; p<spatial; p+=16) {
        size_t nr=spatial-p<16 ? spatial-p : 16;
        for (size_t kb=0; kb<ci; kb+=kc) {
            size_t k=ci-kb<kc ? ci-kb : kc;
            for (size_t ic=0; ic<k; ++ic) {
                float *dest=scratch+ic*16;
                if (nr==16) {
                    _mm256_storeu_ps(dest,_mm256_loadu_ps(x+(kb+ic)*spatial+p));
                    _mm256_storeu_ps(dest+8,_mm256_loadu_ps(x+(kb+ic)*spatial+p+8));
                } else {
                    memcpy(dest,x+(kb+ic)*spatial+p,nr*sizeof(float));
                    memset(dest+nr,0,(16-nr)*sizeof(float));
                }
            }
            for (size_t ob=0; ob<co; ob+=m) {
                const float *w=pw+(ob/m)*ci*m+kb*m;
                float *out=y+ob*spatial+p;
                if (nr==16 && co-ob>=m) {
                    if (mr==5) chunk5(scratch,w,out,k,spatial,kb!=0);
                    else chunk6(scratch,w,out,k,spatial,kb!=0);
                } else {
                    /* Temporary full tile prevents tail reads/writes outside y. */
                    float tile[6*16];
                    size_t rows=co-ob<m ? co-ob : m;
                    memset(tile,0,sizeof(tile));
                    if (kb)
                        for (size_t r=0; r<rows; ++r)
                            memcpy(tile+r*16,out+r*spatial,nr*sizeof(float));
                    if (mr==5) chunk5(scratch,w,tile,k,16,kb!=0);
                    else chunk6(scratch,w,tile,k,16,kb!=0);
                    for (size_t r=0; r<rows; ++r)
                        memcpy(out+r*spatial,tile+r*16,nr*sizeof(float));
                }
            }
        }
    }
    return 0;
}

static void input_panel_compute(const float *scratch, const float *w, float *y,
                                size_t ci, size_t co, size_t spatial, int mr,
                                size_t p, size_t count, size_t width) {
    size_t m=(size_t)mr;
        size_t ob=0;
        for (; co-ob>=m; ob+=m) {
            float tile[96];
            float *out=count==width ? y+ob*spatial+p : tile;
            size_t pitch=count==width ? spatial : width;
            if (mr==4) conv1x1_tile_4x24_input_packed(scratch,w+ob*ci,out,ci,pitch);
            else if (mr==5) conv1x1_tile_5x16_input_packed(scratch,w+ob*ci,out,ci,pitch);
            else if (mr==6) conv1x1_tile_6x16_input_packed(scratch,w+ob*ci,out,ci,pitch);
            else conv1x1_tile_10x8_input_packed(scratch,w+ob*ci,out,ci,pitch);
            if (count!=width)
                for (size_t r=0; r<m; ++r)
                    memcpy(y+(ob+r)*spatial+p,tile+r*width,count*sizeof(float));
        }
        /* Single-output-channel vector tails; original weights are never copied. */
        for (; ob<co; ++ob) {
            __m256 acc[3];
            for (size_t v=0; v<width/8; ++v) acc[v]=_mm256_setzero_ps();
            for (size_t ic=0; ic<ci; ++ic) {
                __m256 weight=_mm256_broadcast_ss(w+ob*ci+ic);
                for (size_t v=0; v<width/8; ++v)
                    acc[v]=_mm256_fmadd_ps(_mm256_loadu_ps(scratch+ic*width+v*8),weight,acc[v]);
            }
            float tile[24];
            float *out=count==width ? y+ob*spatial+p : tile;
            for (size_t v=0; v<width/8; ++v) _mm256_storeu_ps(out+v*8,acc[v]);
            if (count!=width) memcpy(y+ob*spatial+p,tile,count*sizeof(float));
        }
}

int conv1x1_layer_input_packed(const float *x, const float *w, float *y, float *scratch,
                              size_t ci, size_t co, size_t spatial, int mr) {
    if (!x || !w || !y || !scratch || !valid(ci,co,spatial,mr)) return 1;
    size_t width=mr==4 ? 24 : mr==10 ? 8 : 16;
    for (size_t p=0; p<spatial; p+=width) {
        size_t count=spatial-p<width ? spatial-p : width;
        /* Pack each input position once; reuse the panel across all Cout. */
        if (count==width) {
            if (mr==4) conv1x1_pack_input_24(x+p,scratch,ci,spatial);
            else if (mr==10) conv1x1_pack_input_8(x+p,scratch,ci,spatial);
            else conv1x1_pack_input_16(x+p,scratch,ci,spatial);
        } else {
            for (size_t ic=0; ic<ci; ++ic) {
                memcpy(scratch+ic*width,x+ic*spatial+p,count*sizeof(float));
                memset(scratch+ic*width+count,0,(width-count)*sizeof(float));
            }
        }
        input_panel_compute(scratch,w,y,ci,co,spatial,mr,p,count,width);
    }
    return 0;
}


int conv1x1_layer_weight_packed(const float *x, const float *pw, float *y,
                               size_t ci, size_t co, size_t spatial, int mr) {
    if (!x || !pw || !y || !valid(ci,co,spatial,mr)) return 1;
    size_t m=(size_t)mr, width=mr==4 ? 24 : mr==10 ? 8 : 16;
    /* Keep spatial tile -> output group ordering, matching both-packed reuse. */
    for (size_t p=0; p<spatial; p+=width) {
        size_t count=spatial-p<width ? spatial-p : width;
        for (size_t ob=0; ob<co; ob+=m) {
            const float *panel=pw+(ob/m)*ci*m;
            size_t rows=co-ob<m ? co-ob : m;
            if (rows==m && count==width) {
                float *out=y+ob*spatial+p;
                if (mr==4) conv1x1_tile_4x24_packed(x+p,panel,out,ci,spatial);
                else if (mr==5) conv1x1_tile_5x16_packed(x+p,panel,out,ci,spatial);
                else if (mr==6) conv1x1_tile_6x16_packed(x+p,panel,out,ci,spatial);
                else conv1x1_tile_10x8_packed(x+p,panel,out,ci,spatial);
            } else {
                /* No input packing, including tails; no nonexistent rows read. */
                for (size_t r=0; r<rows; ++r)
                    for (size_t q=p; q<p+count; ++q) {
                        float acc=0.0f;
                        for (size_t ic=0; ic<ci; ++ic)
                            acc=fmaf(x[ic*spatial+q],panel[ic*m+r],acc);
                        y[(ob+r)*spatial+q]=acc;
                    }
            }
        }
    }
    return 0;
}

/* Full input packing can be prepared once for compute-only experiments. */
int conv1x1_layer_pack_input_full(const float *x, float *packed,
                                 size_t ci, size_t spatial, int mr) {
    if (!x || !packed || !valid(ci,1,spatial,mr)) return 1;
    size_t width=mr==4 ? 24 : mr==10 ? 8 : 16;
    size_t panels=spatial/width+(spatial%width!=0);
    size_t panel_size=ci*width;
    if (panels>(SIZE_MAX/sizeof(float))/panel_size) return 1;
    for (size_t t=0; t<panels; ++t) {
        size_t p=t*width, count=spatial-p<width ? spatial-p : width;
        float *dest=packed+t*panel_size;
        if (count==width) {
            if (mr==4) conv1x1_pack_input_24(x+p,dest,ci,spatial);
            else if (mr==10) conv1x1_pack_input_8(x+p,dest,ci,spatial);
            else conv1x1_pack_input_16(x+p,dest,ci,spatial);
        } else {
            for (size_t ic=0; ic<ci; ++ic) {
                memcpy(dest+ic*width,x+ic*spatial+p,count*sizeof(float));
                memset(dest+ic*width+count,0,(width-count)*sizeof(float));
            }
        }
    }
    return 0;
}

int conv1x1_layer_compute_input_full(const float *packed, const float *w, float *y,
                                    size_t ci, size_t co, size_t spatial, int mr) {
    if (!packed || !w || !y || !valid(ci,co,spatial,mr)) return 1;
    size_t width=mr==4 ? 24 : mr==10 ? 8 : 16;
    size_t panels=spatial/width+(spatial%width!=0);
    size_t panel_size=ci*width;
    if (panels>(SIZE_MAX/sizeof(float))/panel_size) return 1;
    for (size_t t=0; t<panels; ++t) {
        size_t p=t*width, count=spatial-p<width ? spatial-p : width;
        input_panel_compute(packed+t*panel_size,w,y,ci,co,spatial,mr,p,count,width);
    }
    return 0;
}

int conv1x1_layer_input_full_packed(const float *x, const float *w, float *y,
                                   float *packed, size_t ci, size_t co,
                                   size_t spatial, int mr) {
    if (!x || !w || !y || !packed || !valid(ci,co,spatial,mr)) return 1;
    if (conv1x1_layer_pack_input_full(x,packed,ci,spatial,mr)) return 1;
    return conv1x1_layer_compute_input_full(packed,w,y,ci,co,spatial,mr);
}

/* Both operands fully prepared; no packing inside this compute entry point. */
int conv1x1_layer_compute_both_full(const float *px, const float *pw, float *y,
                                   size_t ci, size_t co, size_t spatial, int mr) {
    if (!px || !pw || !y || !valid(ci,co,spatial,mr)) return 1;
    size_t m=(size_t)mr, width=mr==4 ? 24 : mr==10 ? 8 : 16;
    size_t panels=spatial/width+(spatial%width!=0), panel_size=ci*width;
    if (panels>(SIZE_MAX/sizeof(float))/panel_size) return 1;
    for (size_t t=0; t<panels; ++t) {
        size_t p=t*width, count=spatial-p<width ? spatial-p : width;
        for (size_t ob=0; ob<co; ob+=m) {
            size_t rows=co-ob<m ? co-ob : m;
            const float *w=pw+(ob/m)*ci*m, *x=px+t*panel_size;
            float tile[96];
            int full=count==width && rows==m;
            float *out=full ? y+ob*spatial+p : tile;
            size_t pitch=full ? spatial : width;
            if (mr==4) conv1x1_tile_4x24_both_packed(x,w,out,ci,pitch);
            else if (mr==5) conv1x1_tile_5x16_both_packed(x,w,out,ci,pitch);
            else if (mr==6) conv1x1_tile_6x16_both_packed(x,w,out,ci,pitch);
            else conv1x1_tile_10x8_both_packed(x,w,out,ci,pitch);
            if (!full)
                for (size_t r=0; r<rows; ++r)
                    memcpy(y+(ob+r)*spatial+p,tile+r*width,count*sizeof(float));
        }
    }
    return 0;
}

int conv1x1_layer_both_full(const float *x, const float *w, float *px,
                           float *pw, float *y, size_t ci, size_t co,
                           size_t spatial, int mr) {
    if (!x || !w || !px || !pw || !y || !valid(ci,co,spatial,mr)) return 1;
    if (conv1x1_layer_pack(w,pw,ci,co,mr)) return 1;
    if (conv1x1_layer_pack_input_full(x,px,ci,spatial,mr)) return 1;
    return conv1x1_layer_compute_both_full(px,pw,y,ci,co,spatial,mr);
}
