#include "conv1x1.h"
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

/* Breaks caught: wrong panel/channel/batch mapping, missing tail zeroing,
 * wrong filter strides, skipped outputs, unintended accumulation, OOB stores. */
static uint32_t state=645;
static float sample(void) {
    state=state*1664525u+1013904223u;
    return ((int)(state>>16)-32768)/32768.0f;
}
static float *alloc(size_t n) {
    float *p=malloc(n*sizeof(*p));
    if (!p) { perror("malloc"); exit(1); }
    return p;
}
static int check(conv1x1_shape s) {
    const size_t spatial=(size_t)s.h*s.w, panels=(spatial+23)/24;
    const size_t nx=(size_t)s.n*s.ci*spatial, ny=(size_t)s.n*s.co*spatial;
    const size_t np=conv1x1_packed_count(s), guard=32;
    float *x=alloc(nx), *weight=alloc((size_t)s.ci*s.co);
    float *ps=alloc(np+2*guard), *ys=alloc(ny+2*guard), *base=alloc(ny);
    float *p=ps+guard, *y=ys+guard;
    int failed=0;
    for (size_t i=0;i<nx;++i) x[i]=sample();
    for (size_t i=0;i<(size_t)s.ci*s.co;++i) weight[i]=sample()/sqrtf((float)s.ci);
    for (size_t i=0;i<np+2*guard;++i) ps[i]=12345;
    for (size_t i=0;i<np;++i) p[i]=NAN;
    conv1x1_pack(x,p,s);
    for (int n=0;n<s.n;++n) for (size_t t=0;t<panels;++t)
        for (int c=0;c<s.ci;++c) for (size_t j=0;j<24;++j) {
            size_t pos=24*t+j, dest=(((size_t)n*panels+t)*s.ci+c)*24+j;
            float want=pos<spatial ? x[((size_t)n*s.ci+c)*spatial+pos] : 0;
            if (p[dest]!=want) {
                fprintf(stderr,"FAIL packing n=%d ci=%d co=%d h=%d w=%d dest=%zu\n",
                        s.n,s.ci,s.co,s.h,s.w,dest); failed=1; goto done;
            }
        }
    conv1x1_scalar(x,weight,base,s);
    for (int pass=0;pass<2;++pass) {
        for (size_t i=0;i<ny+2*guard;++i) ys[i]=12345;
        for (size_t i=0;i<ny;++i) y[i]=pass ? -1234.0f : NAN;
        conv1x1_compute(p,weight,y,s);
        for (int n=0;n<s.n;++n) for (int o=0;o<s.co;++o)
            for (size_t pos=0;pos<spatial;++pos) {
                double ref=0;
                for (int c=0;c<s.ci;++c)
                    ref+=(double)x[((size_t)n*s.ci+c)*spatial+pos]*weight[(size_t)o*s.ci+c];
                size_t dest=((size_t)n*s.co+o)*spatial+pos;
                double tol=1e-4+1e-4*fabs(ref);
                if (!isfinite(y[dest]) || fabs(y[dest]-ref)>tol ||
                    !isfinite(base[dest]) || fabs(base[dest]-ref)>tol) {
                    fprintf(stderr,"FAIL convolution ci=%d co=%d h=%d w=%d index=%zu got=%g ref=%.12g\n",
                            s.ci,s.co,s.h,s.w,dest,y[dest],ref); failed=1; goto done;
                }
            }
        for (size_t i=0;i<guard;++i) if (ys[i]!=12345 || ys[guard+ny+i]!=12345) {
            fprintf(stderr,"FAIL output guard\n"); failed=1; goto done;
        }
    }
    for (size_t i=0;i<guard;++i) if (ps[i]!=12345 || ps[guard+np+i]!=12345) {
        fprintf(stderr,"FAIL packed guard\n"); failed=1;
    }
done:
    free(x); free(weight); free(ps); free(ys); free(base);
    return failed;
}
int main(void) {
    const int channels[]={1,3,4,5,8,9}, widths[]={1,7,8,15,16,23,24,25,47,48,49};
    int cases=0;
    for (size_t i=0;i<sizeof(channels)/sizeof(*channels);++i)
        for (size_t j=0;j<sizeof(widths)/sizeof(*widths);++j) {
            conv1x1_shape s={2,1+(int)i*7,channels[i],1+(int)(j%3),widths[j]};
            if (check(s)) return 1;
            ++cases;
        }
    const int reductions[]={32,48,64,96,128,192,256,384,512};
    for (size_t i=0;i<sizeof(reductions)/sizeof(*reductions);++i) {
        if (check((conv1x1_shape){1,reductions[i],12,5,11})) return 1;
        ++cases;
    }
    printf("PASS: %d packing + full-output double-reference cases; batch, channel/spatial tails, overwrite, guards\n",cases);
    return 0;
}
