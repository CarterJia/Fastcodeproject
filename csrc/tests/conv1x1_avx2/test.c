#define _POSIX_C_SOURCE 200809L
#include "kernels.h"
#include <limits.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct buffer { float *allocation, *data; size_t n, prefix, total; };
static const float sentinel = 12345.25f;
static uint32_t seed = 0x87123a5u;
static unsigned cases_checked;

static void fail(const char *message) {
    fprintf(stderr, "FAIL: %s\n", message); exit(1);
}
static struct buffer buffer(size_t n, size_t offset) {
    struct buffer b;
    b.n = n; b.prefix = 16 + offset; b.total = b.prefix + n + 16;
    void *p = NULL;
    if (posix_memalign(&p, 64, b.total * sizeof(float))) fail("allocation");
    b.allocation = p; b.data = b.allocation + b.prefix;
    for (size_t i = 0; i < b.total; ++i) b.allocation[i] = sentinel;
    return b;
}
static void guards(struct buffer b) {
    for (size_t i = 0; i < b.prefix; ++i)
        if (b.allocation[i] != sentinel) fail("prefix guard overwritten");
    for (size_t i = b.prefix + b.n; i < b.total; ++i)
        if (b.allocation[i] != sentinel) fail("suffix guard overwritten");
}
static float random_value(void) {
    seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5;
    return ((int)(seed % 2001) - 1000) / 997.0f;
}
static uint64_t hash(const struct buffer *b) {
    uint64_t v = UINT64_C(14695981039346656037);
    const unsigned char *p = (const unsigned char *)b->allocation;
    for (size_t i = 0; i < b->total*sizeof(float); ++i)
        v = (v ^ p[i]) * UINT64_C(1099511628211);
    return v;
}

static void check_case(int n, int ci, int co, int h, int w, int pattern, size_t offset) {
    size_t s = (size_t)h*w, nx = (size_t)n*ci*s, nw = (size_t)ci*co, ny = (size_t)n*co*s;
    struct buffer x = buffer(nx, offset), wt = buffer(nw, offset), y = buffer(ny, offset);
    for (size_t i = 0; i < nx; ++i)
        x.data[i] = pattern == 1 ? 0.0f : pattern == 2 ? 1.0f : random_value();
    for (size_t i = 0; i < nw; ++i)
        wt.data[i] = pattern == 2 ? 1.0f : random_value() / sqrtf((float)ci);
    uint64_t hx = hash(&x), hw = hash(&wt);
    double *ref = malloc(ny*sizeof(*ref));
    if (!ref) fail("reference allocation");
    /* Independent scalar mathematical reference, FP64 accumulation. */
    for (int b = 0; b < n; ++b)
        for (int oc = 0; oc < co; ++oc)
            for (size_t p = 0; p < s; ++p) {
                double sum = 0;
                for (int ic = 0; ic < ci; ++ic)
                    sum += (double)x.data[((size_t)b*ci+ic)*s+p] * wt.data[(size_t)oc*ci+ic];
                ref[((size_t)b*co+oc)*s+p] = sum;
            }
    conv1x1_fn functions[] = {conv1x1_5x16, conv1x1_6x16};
    for (unsigned variant = 0; variant < 2; ++variant) {
        for (unsigned repeat = 0; repeat < 2; ++repeat) {
            for (size_t i = 0; i < ny; ++i) y.data[i] = repeat ? -777.0f : NAN;
            if (functions[variant](x.data, wt.data, y.data, n,ci,co,h,w)) fail("valid case rejected");
            double worst = 0;
            for (size_t i = 0; i < ny; ++i) {
                double error = fabs((double)y.data[i] - ref[i]);
                if (!isfinite(y.data[i]) || error > 1e-4 + 1e-4*fabs(ref[i])) {
                    fprintf(stderr, "variant=%ux16 shape=%d,%d,%d,%d,%d index=%zu got=%.9g ref=%.17g\n",
                            variant+5,n,ci,co,h,w,i,y.data[i],ref[i]);
                    fail("numerical mismatch");
                }
                if (error > worst) worst = error;
            }
            (void)worst;
            guards(x); guards(wt); guards(y);
            if (hash(&x) != hx || hash(&wt) != hw) fail("input/weight modified");
        }
    }
    free(x.allocation); free(wt.allocation); free(y.allocation); free(ref);
    ++cases_checked;
}

static void invalid_cases(void) {
    conv1x1_fn functions[] = {conv1x1_5x16, conv1x1_6x16};
    for (unsigned v = 0; v < 2; ++v) {
        float x = 1, w = 2, y = sentinel;
        const int bad[][5] = {{0,1,1,1,1},{1,0,1,1,1},{1,1,0,1,1},
            {1,1,1,0,1},{1,1,1,1,-1},{INT_MAX,INT_MAX,INT_MAX,INT_MAX,INT_MAX}};
        for (size_t i = 0; i < sizeof(bad)/sizeof(bad[0]); ++i) {
            if (!functions[v](&x,&w,&y,bad[i][0],bad[i][1],bad[i][2],bad[i][3],bad[i][4]))
                fail("invalid dimensions accepted");
            if (y != sentinel) fail("invalid call changed output");
        }
        if (!functions[v](NULL,&w,&y,1,1,1,1,1) ||
            !functions[v](&x,NULL,&y,1,1,1,1,1) ||
            !functions[v](&x,&w,NULL,1,1,1,1,1)) fail("null pointer accepted");
        if (y != sentinel) fail("null-pointer call changed output");
    }
}

/* Independent checks for the new memory layout and its full-tile consumers. */
static void packed_tile_checks(void) {
    typedef void (*tile_fn)(const float *, const float *, float *, size_t, size_t);
    typedef void (*pack_fn)(const float *, float *, size_t);
    const tile_fn baseline[] = {conv1x1_tile_5x16, conv1x1_tile_6x16};
    const tile_fn packed[] = {conv1x1_tile_5x16_packed, conv1x1_tile_6x16_packed};
    const pack_fn pack[] = {conv1x1_pack_weights_5, conv1x1_pack_weights_6};
    const size_t channels[] = {1,3,7,16,32,48,64,96,128,192,256,384};
    const size_t strides[] = {16,17,33};
    unsigned count = 0;
    for (unsigned v = 0; v < 2; ++v)
        for (size_t k = 0; k < sizeof(channels)/sizeof(channels[0]); ++k)
            for (size_t t = 0; t < sizeof(strides)/sizeof(strides[0]); ++t)
                for (size_t off = 0; off < 2; ++off) {
                    size_t mr = v+5, ci = channels[k], stride = strides[t];
                    struct buffer x = buffer(ci*stride,off), w = buffer(mr*ci,off);
                    struct buffer pw = buffer(mr*ci,off), y = buffer(mr*stride,off);
                    struct buffer yb = buffer(mr*stride,off);
                    for (size_t i = 0; i < x.n; ++i) x.data[i] = random_value();
                    uint64_t hx = hash(&x);
                    for (unsigned repeat = 0; repeat < 2; ++repeat) {
                        /* Changed weights require genuinely fresh packing each time. */
                        for (size_t i = 0; i < w.n; ++i)
                            w.data[i] = random_value()/sqrtf((float)ci);
                        uint64_t hw = hash(&w);
                        for (size_t i = 0; i < pw.n; ++i) pw.data[i] = NAN;
                        pack[v](w.data,pw.data,ci);
                        for (size_t ic = 0; ic < ci; ++ic)
                            for (size_t oc = 0; oc < mr; ++oc)
                                if (pw.data[ic*mr+oc] != w.data[oc*ci+ic])
                                    fail("packed weight index mismatch");
                        uint64_t hp = hash(&pw);
                        for (size_t i = 0; i < y.n; ++i) {
                            y.data[i] = sentinel;
                            yb.data[i] = sentinel;
                        }
                        for (size_t oc = 0; oc < mr; ++oc)
                            for (size_t p = 0; p < 16; ++p) {
                                y.data[oc*stride+p] = repeat ? -777.0f : NAN;
                                yb.data[oc*stride+p] = repeat ? -777.0f : NAN;
                            }
                        baseline[v](x.data,w.data,yb.data,ci,stride);
                        packed[v](x.data,pw.data,y.data,ci,stride);
                        for (size_t oc = 0; oc < mr; ++oc) {
                            for (size_t p = 0; p < 16; ++p) {
                                double ref = 0;
                                for (size_t ic = 0; ic < ci; ++ic)
                                    ref += (double)x.data[ic*stride+p]*w.data[oc*ci+ic];
                                float got = y.data[oc*stride+p], base = yb.data[oc*stride+p];
                                if (!isfinite(got) || !isfinite(base) ||
                                    fabs((double)got-ref)>1e-4+1e-4*fabs(ref) ||
                                    fabs((double)base-ref)>1e-4+1e-4*fabs(ref))
                                    fail("packed/baseline tile numerical mismatch");
                            }
                            for (size_t p = 16; p < stride; ++p)
                                if (y.data[oc*stride+p] != sentinel || yb.data[oc*stride+p] != sentinel)
                                    fail("tile changed output outside 16 positions");
                        }
                        guards(x); guards(w); guards(pw); guards(y); guards(yb);
                        if (hash(&x)!=hx || hash(&w)!=hw || hash(&pw)!=hp)
                            fail("tile changed input or weights");
                    }
                    free(x.allocation); free(w.allocation); free(pw.allocation);
                    free(y.allocation); free(yb.allocation);
                    ++count;
                }
    printf("PASS: %u tile cases; baseline/packed, exact packing map, double reference, changed weights, overwrite, guards, stride gaps and input immutability\n",count);
}

/* Compact input, unchanged NCHW output, independent of weight layout. */
static void input_packed_checks(void) {
    typedef void (*tile_fn)(const float *, const float *, float *, size_t, size_t);
    typedef void (*pack_fn)(const float *, float *, size_t);
    const tile_fn tiles[2][2] = {
        {conv1x1_tile_5x16_input_packed,conv1x1_tile_5x16_both_packed},
        {conv1x1_tile_6x16_input_packed,conv1x1_tile_6x16_both_packed}
    };
    const pack_fn pack_weights[] = {conv1x1_pack_weights_5,conv1x1_pack_weights_6};
    const size_t channels[] = {1,3,7,32,128,384};
    const size_t strides[] = {16,33,400};
    unsigned count=0;
    for (size_t v=0;v<2;++v)
        for (size_t k=0;k<sizeof(channels)/sizeof(channels[0]);++k)
            for (size_t t=0;t<sizeof(strides)/sizeof(strides[0]);++t)
                for (size_t off=0;off<2;++off) {
                    size_t mr=v+5, ci=channels[k], stride=strides[t];
                    struct buffer x=buffer(ci*stride,off), px=buffer(ci*16,off);
                    struct buffer w=buffer(mr*ci,off), pw=buffer(mr*ci,off);
                    struct buffer y=buffer(mr*stride,off);
                    /* First tile and last valid tile, including nonzero offsets. */
                    for (size_t start=0;;start=stride-16) {
                        for (unsigned repeat=0;repeat<2;++repeat) {
                            for (size_t i=0;i<x.n;++i) x.data[i]=random_value();
                            for (size_t i=0;i<w.n;++i) w.data[i]=random_value()/sqrtf((float)ci);
                            uint64_t hx=hash(&x), hw=hash(&w);
                            for (size_t i=0;i<px.n;++i) px.data[i]=NAN;
                            conv1x1_pack_input_16(x.data+start,px.data,ci,stride);
                            for (size_t ic=0;ic<ci;++ic)
                                for (size_t p=0;p<16;++p)
                                    if (px.data[ic*16+p]!=x.data[ic*stride+start+p])
                                        fail("input packing index mismatch");
                            pack_weights[v](w.data,pw.data,ci);
                            uint64_t hp=hash(&px), hwp=hash(&pw);
                            for (size_t method=0;method<2;++method) {
                                for (size_t i=0;i<y.n;++i) y.data[i]=sentinel;
                                for (size_t oc=0;oc<mr;++oc)
                                    for (size_t p=0;p<16;++p)
                                        y.data[oc*stride+start+p]=repeat ? -777.0f : NAN;
                                tiles[v][method](px.data,method ? pw.data : w.data,
                                                 y.data+start,ci,stride);
                                for (size_t oc=0;oc<mr;++oc)
                                    for (size_t p=0;p<stride;++p) {
                                        float got=y.data[oc*stride+p];
                                        if (p<start || p>=start+16) {
                                            if (got!=sentinel) fail("input-packed tile changed output gaps");
                                        } else {
                                            double ref=0;
                                            for (size_t ic=0;ic<ci;++ic)
                                                ref+=(double)x.data[ic*stride+p]*w.data[oc*ci+ic];
                                            if (!isfinite(got) || fabs((double)got-ref)>1e-4+1e-4*fabs(ref))
                                                fail("input-packed numerical mismatch");
                                        }
                                    }
                                guards(x); guards(px); guards(w); guards(pw); guards(y);
                                if (hash(&x)!=hx || hash(&w)!=hw || hash(&px)!=hp || hash(&pw)!=hwp)
                                    fail("input-packed tile changed source/panels");
                            }
                        }
                        ++count;
                        if (start==stride-16) break;
                    }
                    free(x.allocation); free(px.allocation); free(w.allocation);
                    free(pw.allocation); free(y.allocation);
                }
    printf("PASS: %u input-panel tile positions; exact input map, both weight layouts, double reference, changed inputs, overwrite, guards and unchanged output gaps\n",count);
}

static void vanilla_10x8_checks(void) {
    typedef void (*tile_fn)(const float *, const float *, float *, size_t, size_t);
    const tile_fn tiles[]={conv1x1_tile_10x8,conv1x1_tile_10x8_input_packed,conv1x1_tile_10x8_both_packed};
    const size_t channels[]={1,3,7,16,32,48,64,80,96,128,192,256,384,512};
    const size_t strides[]={8,9,16,33,400};
    unsigned count=0;
    for (size_t k=0;k<sizeof(channels)/sizeof(channels[0]);++k)
        for (size_t t=0;t<sizeof(strides)/sizeof(strides[0]);++t)
            for (size_t off=0;off<2;++off) {
                size_t ci=channels[k], stride=strides[t];
                struct buffer x=buffer(ci*stride,off), w=buffer(10*ci,off), y=buffer(10*stride,off);
                struct buffer px=buffer(ci*8,off), pw=buffer(ci*10,off);
                int pattern=(int)((k+t)%3);
                for (size_t i=0;i<x.n;++i)
                    x.data[i]=pattern==1 ? 0.0f : pattern==2 ? 1.0f : random_value();
                for (size_t i=0;i<w.n;++i)
                    w.data[i]=pattern==2 ? 1.0f : random_value()/sqrtf((float)ci);
                uint64_t hx=hash(&x), hw=hash(&w);
                conv1x1_pack_weights_10(w.data,pw.data,ci);
                for (size_t ic=0;ic<ci;++ic)
                    for (size_t oc=0;oc<10;++oc)
                        if (pw.data[ic*10+oc]!=w.data[oc*ci+ic])
                            fail("10x8 weight packing map mismatch");
                uint64_t hwpacked=hash(&pw);
                for (size_t start=0;;start=stride-8) {
                    for (unsigned repeat=0;repeat<2;++repeat) {
                        for (size_t i=0;i<px.n;++i) px.data[i]=NAN;
                        conv1x1_pack_input_8(x.data+start,px.data,ci,stride);
                        for (size_t ic=0;ic<ci;++ic)
                            for (size_t p=0;p<8;++p)
                                if (px.data[ic*8+p]!=x.data[ic*stride+start+p])
                                    fail("10x8 input packing map mismatch");
                        uint64_t hp=hash(&px);
                        for (size_t method=0;method<3;++method) {
                            for (size_t i=0;i<y.n;++i) y.data[i]=sentinel;
                            for (size_t oc=0;oc<10;++oc)
                                for (size_t p=0;p<8;++p)
                                    y.data[oc*stride+start+p]=repeat ? -777.0f : NAN;
                            tiles[method](method ? px.data : x.data+start,method==2 ? pw.data : w.data,y.data+start,ci,stride);
                            for (size_t oc=0;oc<10;++oc)
                                for (size_t p=0;p<stride;++p) {
                                    float got=y.data[oc*stride+p];
                                    if (p<start || p>=start+8) {
                                        if (got!=sentinel) fail("10x8 changed output gaps");
                                    } else {
                                        double ref=0;
                                        for (size_t ic=0;ic<ci;++ic)
                                            ref+=(double)x.data[ic*stride+p]*w.data[oc*ci+ic];
                                        if (!isfinite(got) || fabs((double)got-ref)>1e-4+1e-4*fabs(ref))
                                            fail("10x8 numerical mismatch");
                                    }
                                }
                            guards(x); guards(w); guards(y); guards(px); guards(pw);
                            if (hash(&x)!=hx || hash(&w)!=hw || hash(&px)!=hp || hash(&pw)!=hwpacked)
                                fail("10x8 changed input/weights/panel");
                        }
                    }
                    ++count;
                    if (start==stride-8) break;
                }
                free(x.allocation); free(w.allocation); free(y.allocation); free(px.allocation); free(pw.allocation);
            }
    printf("PASS: %u 10x8 tile positions, vanilla/input-packed/both-packed; exact input/weight maps, double reference, random/zero/ones, offsets, overwrite, guards, stride gaps and immutability\n",count);
}


/* Exact-sized channel buffers catch a fourth-channel/24-position overrun. */
static void tile_4x24_checks(void) {
    const size_t channels[]={1,3,7,16,32,48,64,80,96,128,192,256,384,512};
    const size_t strides[]={24,25,33,400};
    unsigned count=0;
    for (size_t k=0;k<sizeof(channels)/sizeof(channels[0]);++k)
        for (size_t t=0;t<sizeof(strides)/sizeof(strides[0]);++t)
            for (size_t off=0;off<2;++off) {
                size_t ci=channels[k], stride=strides[t];
                struct buffer x=buffer(ci*stride,off), w=buffer(4*ci,off), y=buffer(4*stride,off);
                struct buffer px=buffer(ci*24,off), pw=buffer(ci*4,off);
                for (unsigned pattern=0;pattern<3;++pattern) {
                    for (size_t i=0;i<x.n;++i)
                        x.data[i]=pattern==1 ? 0.0f : pattern==2 ? 1.0f : random_value();
                    for (size_t i=0;i<w.n;++i)
                        w.data[i]=pattern==2 ? 1.0f : random_value()/sqrtf((float)ci);
                    uint64_t hx=hash(&x), hw=hash(&w);
                    conv1x1_pack_weights_4(w.data,pw.data,ci);
                    for (size_t ic=0;ic<ci;++ic)
                        for (size_t oc=0;oc<4;++oc)
                            if (pw.data[ic*4+oc]!=w.data[oc*ci+ic]) fail("4x24 weight packing map");
                    uint64_t hpw=hash(&pw);
                    for (size_t start=0;;start=stride-24) {
                        for (size_t i=0;i<px.n;++i) px.data[i]=NAN;
                        conv1x1_pack_input_24(x.data+start,px.data,ci,stride);
                        for (size_t ic=0;ic<ci;++ic)
                            for (size_t p=0;p<24;++p)
                                if (px.data[ic*24+p]!=x.data[ic*stride+start+p]) fail("4x24 input packing map");
                        uint64_t hpx=hash(&px);
                        for (unsigned method=0;method<2;++method)
                        for (unsigned repeat=0;repeat<2;++repeat) {
                            for (size_t i=0;i<y.n;++i) y.data[i]=sentinel;
                            for (size_t oc=0;oc<4;++oc)
                                for (size_t p=0;p<24;++p)
                                    y.data[oc*stride+start+p]=repeat ? -777.0f : NAN;
                            if (method) conv1x1_tile_4x24_both_packed(px.data,pw.data,y.data+start,ci,stride);
                            else conv1x1_tile_4x24(x.data+start,w.data,y.data+start,ci,stride);
                            for (size_t oc=0;oc<4;++oc)
                                for (size_t p=0;p<stride;++p) {
                                    float got=y.data[oc*stride+p];
                                    if (p<start || p>=start+24) {
                                        if (got!=sentinel) fail("4x24 changed output gaps");
                                    } else {
                                        double ref=0;
                                        for (size_t ic=0;ic<ci;++ic)
                                            ref+=(double)x.data[ic*stride+p]*w.data[oc*ci+ic];
                                        if (!isfinite(got) || fabs((double)got-ref)>1e-4+1e-4*fabs(ref))
                                            fail("4x24 numerical mismatch");
                                    }
                                }
                            guards(x); guards(w); guards(y);
                            guards(px); guards(pw);
                            if (hash(&x)!=hx || hash(&w)!=hw || hash(&px)!=hpx || hash(&pw)!=hpw)
                                fail("4x24 changed input/weights/panels");
                        }
                        ++count;
                        if (start==stride-24) break;
                    }
                }
                free(x.allocation); free(w.allocation); free(y.allocation); free(px.allocation); free(pw.allocation);
            }
    printf("PASS: %u 4x24 vanilla/both-packed tile positions; exact packing maps, double reference, random/zero/ones, offsets, overwrite, guards, stride gaps and immutability\n",count);
}

int main(int argc, char **argv) {
    if (argc > 2) { fprintf(stderr, "Usage: %s [workloads.tsv|--tiles]\n", argv[0]); return 2; }
    __builtin_cpu_init();
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) {
        fprintf(stderr, "SKIP: requires AVX2/FMA\n"); return 77;
    }
    packed_tile_checks();
    input_packed_checks();
    vanilla_10x8_checks();
    tile_4x24_checks();
    if (argc == 2 && !strcmp(argv[1],"--tiles")) return 0;
    invalid_cases();
    const int channels[] = {1,4,5,6,7,10,11,12,13,15,18};
    const int spaces[] = {1,7,8,15,16,17,31,32,33};
    const int cin[] = {1,3,7,16,32,48,64,96,128,192,256,384};
    for (unsigned a = 0; a < sizeof(channels)/sizeof(channels[0]); ++a)
        for (unsigned b = 0; b < sizeof(spaces)/sizeof(spaces[0]); ++b) {
            check_case(1+(int)((a+b)%2),cin[(a+b)%12],channels[a],1,spaces[b],0,(a+b)%2);
        }
    check_case(2,7,12,3,11,0,1); /* Rectangular, batched, channel and spatial tails. */
    check_case(1,384,18,2,16,1,0); /* Zero input. */
    check_case(1,48,10,1,17,2,1); /* Exact known output=48; reset and spatial tail. */
    if (argc == 2) {
        FILE *f = fopen(argv[1], "r");
        if (!f) { perror(argv[1]); return 1; }
        char name[64]; int n,ci,co,h,w,rc;
        while ((rc=fscanf(f,"%63s %d %d %d %d %d",name,&n,&ci,&co,&h,&w)) == 6) {
            if (n<1 || ci<1 || co<1 || h<1 || w<1) fail("invalid workload");
            printf("Checking %s (%d,%d,%d,%d,%d)\n",name,n,ci,co,h,w); fflush(stdout);
            check_case(n,ci,co,h,w,0,0);
        }
        if (rc != EOF || ferror(f)) fail("malformed workload file");
        fclose(f);
    }
    printf("PASS: %u shapes, both variants, two calls per variant; double reference atol=rtol=1e-4; guards/input immutability/invalid calls\n",cases_checked);
    return 0;
}
