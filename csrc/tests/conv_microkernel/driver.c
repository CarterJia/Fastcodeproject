#define _POSIX_C_SOURCE 200809L
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

/* Test the real private helpers without exporting a new production ABI.
 * Compile this translation unit alone: do not also link conv.c. */
#include "../../kernels/conv.c"

static double seconds(void)
{
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts)) { perror("clock_gettime"); exit(1); }
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

static uint32_t rng = 645;
static float sample(void)
{
    rng = rng * 1664525u + 1013904223u;
    return ((int)(rng >> 16) - 32768) / 32768.0f;
}

static void invoke(int stride, const float *x, const float *w, const float *b,
                   float *y, int ci, int hi, int wi, int ho, int wo,
                   int k, int p, int oc, int oy, int ox)
{
    int ix = ox * stride - p;
    if (stride == 1)
        tile_4x96_s1(x,w,b,y,ci,hi,wi,ho,wo,k,k,stride,p,oc,oy,ix,ox);
    else
        tile_4x96_s2(x,w,b,y,ci,hi,wi,ho,wo,k,k,stride,p,oc,oy,ix,ox);
}

static int run_case(int stride, int k, int ci, int has_bias, int row, int iterations)
{
    const int hi=9, wi=223, co=9, p=k/2, oc=2, ox=3;
    const int ho=(hi+2*p-k)/stride+1, wo=(wi+2*p-k)/stride+1;
    const int oy=row==0 ? 0 : (row==1 ? ho/2 : ho-1);
    const size_t nx=(size_t)ci*hi*wi, nw=(size_t)co*ci*k*k;
    const size_t ny=(size_t)co*ho*wo, guard=32;
    float *x=malloc(nx*sizeof(float)), *w=malloc(nw*sizeof(float));
    float *storage=malloc((ny+2*guard)*sizeof(float));
    float bias[9];
    if (!x || !w || !storage) { fprintf(stderr,"allocation failed\n"); exit(1); }
    float *y=storage+guard;
    for (size_t i=0;i<nx;++i) x[i]=sample();
    for (size_t i=0;i<nw;++i) w[i]=sample()/sqrtf((float)(ci*k*k));
    for (int i=0;i<co;++i) bias[i]=sample();
    for (size_t i=0;i<ny+2*guard;++i) storage[i]=NAN;
    const float *b=has_bias ? bias : NULL;
    invoke(stride,x,w,b,y,ci,hi,wi,ho,wo,k,p,oc,oy,ox);
    double max_error=0;
    int failed=0;
    /* Independent scalar, double-precision reference for precisely this tile. */
    for (int c=0;c<co;++c)
        for (int yy=0;yy<ho;++yy)
            for (int xx=0;xx<wo;++xx) {
                float got=y[(c*ho+yy)*wo+xx];
                if (c<oc || c>=oc+4 || yy!=oy || xx<ox || xx>=ox+96) {
                    if (!isnan(got)) failed=1;
                    continue;
                }
                double ref=b ? b[c] : 0;
                for (int ic=0;ic<ci;++ic)
                    for (int ky=0;ky<k;++ky)
                        for (int kx=0;kx<k;++kx) {
                            int iy=yy*stride+ky-p, ix=xx*stride+kx-p;
                            if (iy>=0 && iy<hi && ix>=0 && ix<wi)
                                ref+=(double)x[(ic*hi+iy)*wi+ix]*w[((c*ci+ic)*k+ky)*k+kx];
                        }
                double error=fabs((double)got-ref);
                if (!isfinite(got) || error>1e-4+1e-4*fabs(ref)) failed=1;
                if (error>max_error) max_error=error;
            }
    for (size_t i=0;i<guard;++i)
        if (!isnan(storage[i]) || !isnan(storage[guard+ny+i])) failed=1;
    printf("%s s=%d k=%d ci=%d bias=%d row=%d max_error=%.3g",
           failed ? "FAIL" : "PASS",stride,k,ci,has_bias,oy,max_error);
    if (!failed && iterations) {
        double times[7];
        for (int i=0;i<20;++i) invoke(stride,x,w,b,y,ci,hi,wi,ho,wo,k,p,oc,oy,ox);
        for (int trial=0;trial<7;++trial) {
            double start=seconds();
            for (int i=0;i<iterations;++i)
                invoke(stride,x,w,b,y,ci,hi,wi,ho,wo,k,p,oc,oy,ox);
            times[trial]=(seconds()-start)/iterations;
        }
        for (int i=1;i<7;++i)
            for (int j=i;j>0 && times[j]<times[j-1];--j) {
                double t=times[j]; times[j]=times[j-1]; times[j-1]=t;
            }
        int valid_rows=0;
        for (int ky=0;ky<k;++ky) {
            int iy=oy*stride+ky-p;
            if (iy>=0 && iy<hi) ++valid_rows;
        }
        double flops=2.0*4*96*ci*valid_rows*k;
        printf(" median=%.3f us min=%.3f us GFLOP/s=%.3f",
               times[3]*1e6,times[0]*1e6,flops/times[3]/1e9);
    }
    putchar('\n');
    free(x); free(w); free(storage);
    return failed;
}

int main(int argc, char **argv)
{
    long iterations=0;
    if (argc>2) { fprintf(stderr,"usage: %s [iterations; 0=correctness only]\n",argv[0]); return 1; }
    if (argc==2) {
        char *end;
        iterations=strtol(argv[1],&end,10);
        if (!*argv[1] || *end || iterations<0 || iterations>10000000) {
            fprintf(stderr,"invalid iteration count\n"); return 1;
        }
    }
    if (!__builtin_cpu_supports("avx512f")) {
        fprintf(stderr,"AVX-512F required\n"); return 2;
    }
    int failures=0, cases=0;
    for (int s=1;s<=2;++s)
        for (int k=1;k<=3;k+=2)
            for (int ci=3;ci<=16;ci+=13)
                for (int b=0;b<=1;++b)
                    for (int row=0;row<3;++row) {
                        failures+=run_case(s,k,ci,b,row,(int)iterations);
                        ++cases;
                    }
    printf("%d/%d microkernel cases passed\n",cases-failures,cases);
    return failures ? 1 : 0;
}
