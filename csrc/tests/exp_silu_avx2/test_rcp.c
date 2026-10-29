#define _POSIX_C_SOURCE 200112L
#include "rcp.h"
#include <fenv.h>
#include <float.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#ifndef RCP_TEST_PORTABLE
#include <immintrin.h>
#endif

struct entry { const char *name; kernel_fn fn; int fast; };
static const struct entry entries[] = {
    {"rcp_u1",silu_rcp_u1,0}, {"rcp_u4",silu_rcp_u4,0}, {"rcp_u5",silu_rcp_u5,0},
    {"rcp_fast_u1",silu_rcp_fast_u1,1}, {"rcp_fast_u4",silu_rcp_fast_u4,1},
    {"rcp_fast_u5",silu_rcp_fast_u5,1}
};
static size_t failures, checked, strict_failures;
static double worst_abs, worst_rel, worst_norm;
static float worst_x;
static double reference(float x) {
    if (isnan(x)) return NAN;
    if (isinf(x)) return x > 0 ? INFINITY : -0.0;
    double v=x;
    if (v>=0) return v/(1+exp(-v));
    double e=exp(v); return v*e/(1+e);
}
static void fail(const char *why) {
    if (failures++<10) fprintf(stderr,"FAIL raw-RCP: %s\n",why);
}
static void check_value(float x, float y) {
    double ref=reference(x); ++checked;
    if (isnan(ref)) { if (!isnan(y)) fail("NaN"); return; }
    if (isinf(ref)) { if (!isinf(y) || !!signbit(y)!=!!signbit(ref)) fail("Inf"); return; }
    if (!isfinite(y)) { fail("unexpected nonfinite output"); return; }
    if (ref==0 && (y!=0 || !!signbit(y)!=!!signbit(ref))) fail("signed zero");
    double err=fabs(y-ref), norm=err/(1e-5+5e-4*fabs(ref));
    if (err>worst_abs) worst_abs=err;
    if (ref && err/fabs(ref)>worst_rel) worst_rel=err/fabs(ref);
    if (norm>worst_norm) { worst_norm=norm; worst_x=x; }
    if (err>1e-5+1e-5*fabs(ref)) ++strict_failures;
    if (norm>1) fail("experimental raw-RCP tolerance");
}
static void run_case(const struct entry *e, const float *v, size_t n, size_t offset) {
    size_t prefix=16+offset, total=prefix+n+16;
    float *x=NULL,*y=NULL;
    if (posix_memalign((void **)&x,32,total*sizeof(float)) ||
        posix_memalign((void **)&y,32,total*sizeof(float))) abort();
    float *copy=malloc(total*sizeof(float)); if (!copy) abort();
    for (size_t i=0;i<total;++i) x[i]=-9876.5f;
    memcpy(x+prefix,v,n*sizeof(float)); memcpy(copy,x,total*sizeof(float));
    for (int repeat=0;repeat<2;++repeat) {
        float guard=repeat ? 12345.5f : -12345.5f;
        for (size_t i=0;i<total;++i) y[i]=guard;
        e->fn(x+prefix,y+prefix,n);
        for (size_t i=0;i<n;++i) check_value(x[prefix+i],y[prefix+i]);
        for (size_t i=0;i<prefix;++i) if (y[i]!=guard) fail("prefix overwrite");
        for (size_t i=prefix+n;i<total;++i) if (y[i]!=guard) fail("suffix overwrite");
        if (memcmp(x,copy,total*sizeof(float))) fail("input mutation");
    }
    free(copy);free(x);free(y);
}
int main(void) {
#ifndef RCP_TEST_PORTABLE
    __builtin_cpu_init();
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) return 77;
    unsigned csr=_mm_getcsr();
    if (fegetround()!=FE_TONEAREST || csr & ((1u<<15)|(1u<<6)|(3u<<13))) {
        fputs("ERROR: accuracy certification requires round-to-nearest, FTZ/DAZ off\n",stderr);return 1;
    }
    printf("backend=native AVX2 raw-RCP MXCSR=0x%x\n",csr);
#else
    puts("backend=test-harness mutation check only; NOT native RCP validation");
#endif
    const size_t n=320001;
    float *dense=malloc(n*sizeof(float)); if (!dense) abort();
    for (size_t i=0;i<n;++i) dense[i]=(float)(-80.0+160.0*i/(n-1));
    float small[161];
    for (size_t i=0;i<161;++i) small[i]=(float)((int)(i%31)-15)*0.5f;
    float special[]={-0.0f,0.0f,-80,80,nextafterf(-80,-INFINITY),nextafterf(80,INFINITY),
        -INFINITY,INFINITY,NAN,-FLT_MAX,FLT_MAX,-100,100,-1,1};
    for (size_t k=0;k<sizeof(entries)/sizeof(*entries);++k) {
        const struct entry *e=&entries[k];
        size_t before=failures; strict_failures=0;worst_abs=worst_rel=worst_norm=0;worst_x=0;
        e->fn(NULL,NULL,0);
        for (size_t len=0;len<=161;++len) for (size_t off=0;off<2;++off)
            run_case(e,small,len,off);
        run_case(e,dense,n,1);
        if (!e->fast) {
            for (size_t i=0;i<161;++i) small[i]=special[i%(sizeof(special)/sizeof(*special))];
            for (size_t len=0;len<=161;++len) run_case(e,small,len,1);
            for (size_t i=0;i<161;++i) small[i]=(float)((int)(i%31)-15)*0.5f;
        }
        printf("%s %s max_abs=%.9g max_rel=%.9g max_raw_norm=%.9g@%a original_strict_failures=%zu\n",
               failures==before ? "PASS" : "FAIL",e->name,worst_abs,worst_rel,worst_norm,(double)worst_x,strict_failures);
    }
    free(dense);printf("checked=%zu failures=%zu\n",checked,failures);
    return failures ? 1 : 0;
}
