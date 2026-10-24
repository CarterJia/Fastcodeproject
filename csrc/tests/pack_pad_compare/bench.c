#define _POSIX_C_SOURCE 200809L
#include <immintrin.h>
#include <x86intrin.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
void pack_pad(float*,float*,int,int,int);
static int pitch(int w) { return (w+39)&~7; }
static __m256i mask(int n) {
    return _mm256_cmpgt_epi32(_mm256_set1_epi32(n),_mm256_setr_epi32(0,1,2,3,4,5,6,7));
}
static void zeros(float *p,int n) {
    int i=0; for(;i+8<=n;i+=8) _mm256_storeu_ps(p+i,_mm256_setzero_ps());
    if(i<n) _mm256_maskstore_ps(p+i,mask(n-i),_mm256_setzero_ps());
}
__attribute__((noinline)) void pad_simd(float *p,const float *x,int c,int h,int w) {
    int pw=pitch(w);
    for(int z=0;z<c;z++) {
        float *base=p+(size_t)z*(h+2)*pw;
        zeros(base,pw); zeros(base+(size_t)(h+1)*pw,pw);
        for(int y=0;y<h;y++) {
            float *d=base+(size_t)(y+1)*pw;
            const float *s=x+((size_t)z*h+y)*w;
            d[0]=0; int a=0;
            for(;a+8<=w;a+=8) _mm256_storeu_ps(d+1+a,_mm256_loadu_ps(s+a));
            if(a<w) _mm256_maskstore_ps(d+1+a,mask(w-a),_mm256_maskload_ps(s+a,mask(w-a)));
            zeros(d+w+1,pw-w-1);
        }
    }
}
__attribute__((noinline)) void pack_simd(float *out,const float *p,int c,int h,int w) {
    int pw=pitch(w); size_t tile=0;
    for(int y=0;y<h;y++) for(int x=0;x<w;x+=24,tile++) {
        int n=w+2-x; if(n>26)n=26;
        __m256 m0=_mm256_castsi256_ps(mask(n)),m1=_mm256_castsi256_ps(mask(n-8));
        __m256 m2=_mm256_castsi256_ps(mask(n-16)),m3=_mm256_castsi256_ps(mask(n-24));
        for(int z=0;z<c;z++) for(int r=0;r<3;r++) {
            const float *s=p+((size_t)z*(h+2)+y+r)*pw+x;
            float *d=out+((tile*c+z)*3+r)*32;
            _mm256_storeu_ps(d,_mm256_and_ps(_mm256_loadu_ps(s),m0));
            _mm256_storeu_ps(d+8,_mm256_and_ps(_mm256_loadu_ps(s+8),m1));
            _mm256_storeu_ps(d+16,_mm256_and_ps(_mm256_loadu_ps(s+16),m2));
            _mm256_storeu_ps(d+24,_mm256_and_ps(_mm256_loadu_ps(s+24),m3));
        }
    }
}
static double now(void) { struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9; }
static uint64_t ticks(void) { _mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t; }
static float *alloc(size_t n) { void *p=0;if(posix_memalign(&p,64,n*4))exit(2);return p; }
static void call(int mode,float *d,float *p,float *x,int c,int h,int w) {
    if(mode==0) pack_pad(d,x,c,h,w);
    else if(mode==1) {pad_simd(p,x,c,h,w);pack_simd(d,p,c,h,w);}
    else if(mode==2) pad_simd(p,x,c,h,w);
    else pack_simd(d,p,c,h,w);
}
static void check(int c,int h,int w) {
    size_t len=(size_t)h*((w+23)/24)*c*96;
    float *x=alloc((size_t)c*h*w),*p=alloc((size_t)c*(h+2)*pitch(w));
    float *a=alloc(len),*b=alloc(len);
    for(size_t i=0;i<(size_t)c*h*w;i++) x[i]=(float)(i%101+1);
    pack_pad(a,x,c,h,w);pad_simd(p,x,c,h,w);pack_simd(b,p,c,h,w);
    size_t pos=0;
    for(int y=0;y<h;y++)for(int xx=0;xx<w;xx+=24)for(int z=0;z<c;z++)for(int r=0;r<3;r++)for(int col=0;col<32;col++,pos++) {
        int sy=y+r-1,sx=xx+col-1;float ref=0;
        if(col<26 && sy>=0 && sy<h && sx>=0 && sx<w)ref=x[((size_t)z*h+sy)*w+sx];
        if(a[pos]!=ref || b[pos]!=ref) {fprintf(stderr,"FAIL %d %d %d at %zu: %g %g ref %g\n",c,h,w,pos,a[pos],b[pos],ref);exit(1);}
    }
    free(x);free(p);free(a);free(b);
}
static volatile float sink;
int main(int argc,char **argv) {
    int widths[]={1,2,7,8,9,16,17,23,24,25,26,31,32,47,48,49,53,64,80};
    int heights[]={1,2,3,4,7};
    for(int c=1;c<=4;c++)for(int h=0;h<5;h++)for(int w=0;w<19;w++)check(c,heights[h],widths[w]);
    puts("PASS 380 scalar-reference cases (both methods)");
    if(argc>1)return 0;
    int shapes[][3]={{3,640,640},{16,320,320},{32,160,160},{64,80,80},{128,40,40},{256,20,20},{512,20,20}};
    puts("ci,h,w,round,mode,repeats,us,scaled_cycles,packed_bytes");
    for(int s=0;s<7;s++) {
        int c=shapes[s][0],h=shapes[s][1],w=shapes[s][2];
        check(c,h,w);
        size_t len=(size_t)h*((w+23)/24)*c*96;
        float *x=alloc((size_t)c*h*w),*p=alloc((size_t)c*(h+2)*pitch(w)),*d=alloc(len);
        for(size_t i=0;i<(size_t)c*h*w;i++)x[i]=(float)(i%101+1);
        pad_simd(p,x,c,h,w);
        for(int round=0;round<7;round++) for(int mm=0;mm<4;mm++) {
            int mode=(mm+round)%4;
            for(int i=0;i<20;i++)call(mode,d,p,x,c,h,w);
            int reps=1;double dt;
            do {double t=now();for(int i=0;i<reps;i++)call(mode,d,p,x,c,h,w);dt=now()-t;if(dt<0.03)reps*=2;}while(dt<0.03);
            double t=now();uint64_t a=ticks();
            for(int i=0;i<reps;i++)call(mode,d,p,x,c,h,w);
            uint64_t b=ticks();dt=now()-t;sink=d[len/2]+p[0];
            printf("%d,%d,%d,%d,%d,%d,%.6f,%.3f,%zu\n",c,h,w,round,mode,reps,dt*1e6/reps,(b-a)*(3.2/2.1)/reps,len*4);fflush(stdout);
        }
        free(x);free(p);free(d);
    }
    return 0;
}
