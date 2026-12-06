#define _POSIX_C_SOURCE 200809L
#include <immintrin.h>
#include <x86intrin.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <errno.h>
#include <time.h>

/* Current experimental entry point; the old conv.h describes a different ABI.
 * x: padded NHWC, w: HWIO, y: NHWC. ih/iw are unpadded coordinates;
 * hi/wi are physical padded dimensions. No bias/BN/activation. */
void conv2d_f32s1(float *,float *,float *,float *,int,int,int,
                 int,int,int,int,int,int,int,int);
typedef struct { int n,h,w,ci,co; } Shape;
/* ID -> N, original H,W, input channels, output channels.
 * IDs 0-13: all distinct 3x3 stride-1 pad-1 YOLOv8n shapes from
 * computation reference/YOLOv8n-CONV-WORKLOADS.csv, first-occurrence order.
 * Output H/W equal original H/W. Stride-2 and 1x1 require other kernels. */
static const Shape shapes[]={
    {1,160,160, 16, 16}, /*  0 */
    {1, 80, 80, 32, 32}, /*  1 */
    {1, 40, 40, 64, 64}, /*  2 */
    {1, 20, 20,128,128}, /*  3 */
    {1, 80, 80, 64, 64}, /*  4 */
    {1, 80, 80, 64, 80}, /*  5 */
    {1, 80, 80, 80, 80}, /*  6 */
    {1, 40, 40,128, 64}, /*  7 */
    {1, 40, 40,128, 80}, /*  8 */
    {1, 40, 40, 80, 80}, /*  9 */
    {1, 20, 20,256, 64}, /* 10 */
    {1, 20, 20, 64, 64}, /* 11 */
    {1, 20, 20,256, 80}, /* 12 */
    {1, 20, 20, 80, 80}, /* 13 */
    {2,  8,  8,  3, 32}, /* 14: synthetic batch/borders/channel blocks/tail */
    {1,  5,  5,  5, 16}, /* 15: synthetic exact tile, odd input channels */
};
static void die(const char *s){fprintf(stderr,"%s\n",s);exit(1);}
static long integer(const char *s){
    char *end;errno=0;long v=strtol(s,&end,10);
    if(errno||end==s||*end||v<0||v>1000000)die("Arguments must be integers in [0,1000000].");
    return v;
}
static float *buffer(size_t n){void *p=NULL;if(posix_memalign(&p,64,n*sizeof(float)))die("Allocation failed.");return p;}
static uint32_t rng=645;
static float random_value(void){rng=rng*1664525u+1013904223u;return ((int)(rng>>16)-32768)/32768.0f;}
static uint64_t tick(void){_mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t;}
static double now(void){struct timespec t;if(clock_gettime(CLOCK_MONOTONIC,&t))die("Clock failed.");return t.tv_sec+t.tv_nsec*1e-9;}

/* One FULL convolution. Final overlapping tile handles widths not divisible
 * by five, without modifying the microkernel. Redundant work IS timed. */
static void convolution(Shape d,float *x,float *w,float *y){
    for(int n=0;n<d.n;n++)for(int row=0;row<d.h;row++){
        int col=0;
        for(;col+5<=d.w;col+=5)
            conv2d_f32s1(x,y,w,NULL,n,col,row,d.w+2,d.h+2,d.w,d.h,d.ci,d.co,1,3);
        if(col<d.w)
            conv2d_f32s1(x,y,w,NULL,n,d.w-5,row,d.w+2,d.h+2,d.w,d.h,d.ci,d.co,1,3);
    }
}
/* Independent double reference reads original UNPADDED input with explicit
 * boundary checks. Compare every output, including borders and tile tails. */
static double check(Shape d,const float *original,const float *w,const float *y){
    double *sum=malloc((size_t)d.co*sizeof(double));if(!sum)die("Allocation failed.");
    double max_error=0;
    for(int n=0;n<d.n;n++)for(int row=0;row<d.h;row++)for(int col=0;col<d.w;col++){
        for(int o=0;o<d.co;o++)sum[o]=0;
        for(int r=0;r<3;r++)for(int k=0;k<3;k++){
            int iy=row+r-1,ix=col+k-1;
            if(iy<0||iy>=d.h||ix<0||ix>=d.w)continue;
            for(int c=0;c<d.ci;c++){
                double a=original[(((size_t)n*d.h+iy)*d.w+ix)*d.ci+c];
                const float *q=w+((r*3+k)*d.ci+c)*d.co;
                for(int o=0;o<d.co;o++)sum[o]+=a*(double)q[o];
            }
        }
        for(int o=0;o<d.co;o++){
            size_t i=(((size_t)n*d.h+row)*d.w+col)*d.co+o;
            double e=fabs((double)y[i]-sum[o]);
            if(!isfinite(y[i])||e>2e-5+2e-4*fabs(sum[o])){
                fprintf(stderr,"FAIL n=%d row=%d col=%d co=%d got=%.9g reference=%.12g error=%g\n",n,row,col,o,y[i],sum[o],e);exit(1);
            }
            if(e>max_error)max_error=e;
        }
    }
    free(sum);return max_error;
}
static volatile float sink;
int main(int argc,char **argv){
    if(argc!=3){fprintf(stderr,"Usage: %s SHAPE_ID ITERATIONS\nIDs 0-13: YOLOv8 3x3 stride-1; 14-15: small checks.\nITERATIONS=0: correctness only. Shape table is in driver.c.\n",argv[0]);return 1;}
    long id=integer(argv[1]),iterations=integer(argv[2]);
    if(id>=(long)(sizeof(shapes)/sizeof(shapes[0])))die("Unknown shape ID (valid: 0-15).");
    Shape d=shapes[id];
    size_t nx=(size_t)d.n*d.h*d.w*d.ci,np=(size_t)d.n*(d.h+2)*(d.w+2)*d.ci;
    size_t nw=(size_t)9*d.ci*d.co,ny=(size_t)d.n*d.h*d.w*d.co;
    float *original=buffer(nx),*x=buffer(np),*w=buffer(nw),*yb=buffer(ny+32),*y=yb+16;
    for(size_t i=0;i<np;i++)x[i]=0;
    for(int n=0;n<d.n;n++)for(int r=0;r<d.h;r++)for(int c=0;c<d.w;c++)for(int z=0;z<d.ci;z++){
        float a=random_value();
        original[(((size_t)n*d.h+r)*d.w+c)*d.ci+z]=a;
        x[(((size_t)n*(d.h+2)+r+1)*(d.w+2)+c+1)*d.ci+z]=a;
    }
    float scale=1.0f/sqrtf(9.0f*d.ci);
    for(size_t i=0;i<nw;i++)w[i]=random_value()*scale;
    for(size_t i=0;i<ny+32;i++)yb[i]=12345;
    for(size_t i=0;i<ny;i++)y[i]=NAN;
    convolution(d,x,w,y);
    double error=check(d,original,w,y);
    printf("PASS shape=%ld N=%d H=%d W=%d ci=%d co=%d k=3 stride=1 pad=1 outputs=%zu max_abs_error=%.9g\n",id,d.n,d.h,d.w,d.ci,d.co,ny,error);
    if(iterations){
        const int warmups=3;
        for(int i=0;i<warmups;i++)convolution(d,x,w,y);
        uint64_t best=UINT64_MAX;double total_ticks=0,best_ms=0;
        for(long i=0;i<iterations;i++){
            double t=now();uint64_t start=tick();
            convolution(d,x,w,y);
            uint64_t elapsed=tick()-start;double ms=(now()-t)*1000;
            sink=y[(size_t)i%ny];total_ticks+=elapsed;
            if(elapsed<best){best=elapsed;best_ms=ms;}
        }
        double useful=2.0*ny*9*d.ci;
        double executed=2.0*d.n*d.h*((d.w+4)/5)*5*d.co*9*d.ci;
        double cycles=best*(3.2/2.1);
        //printf("timed_iterations=%ld warmup_convolutions=%d (plus one correctness convolution)\n",iterations,warmups);
        printf("MAX useful_FLOPs_per_scaled_cycle=%.6f executed_FLOPs_per_scaled_cycle=%.6f best_scaled_cycles=%.0f best_ms=%.6f\n",useful/cycles,executed/cycles,cycles,best_ms);
        //printf("mean_scaled_cycles=%.0f useful_FLOPs=%.0f executed_FLOPs=%.0f overlap_extra=%.3f%%\n",total_ticks/iterations*(3.2/2.1),useful,executed,100*(executed/useful-1));
        //puts("scaled_cycles=RDTSC_ticks*(3.2/2.1); preparation/reference excluded; full convolution and overlapping tail tiles included.");
    }
    for(int i=0;i<16;i++)if(yb[i]!=12345||yb[ny+16+i]!=12345)die("Output guard overwritten.");
    free(original);free(x);free(w);free(yb);return 0;
}
