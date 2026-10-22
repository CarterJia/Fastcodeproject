#define _POSIX_C_SOURCE 200809L
#include "conv.h"
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <time.h>
#include <errno.h>

static void die(const char *message) { fprintf(stderr,"%s\n",message); exit(1); }
static size_t mul(size_t a, size_t b) {
    if (b && a > SIZE_MAX/b) die("Fixture size overflow");
    return a*b;
}
static float *buffer(size_t count) {
    void *p = NULL;
    if (posix_memalign(&p,64,mul(count,sizeof(float)))) die("Allocation failed");
    return p;
}
static float *read_array(FILE *f, size_t count) {
    float *p=buffer(count);
    if (fread(p,sizeof(float),count,f)!=count) die("Truncated fixture");
    return p;
}
static double now(void) {
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC,&ts)) die("Clock failed");
    return ts.tv_sec+ts.tv_nsec*1e-9;
}
static int compare_double(const void *a, const void *b) {
    double x=*(const double *)a, y=*(const double *)b;
    return (x>y)-(x<y);
}
static long number(const char *s) {
    char *end; errno=0;
    long v=strtol(s,&end,10);
    if (errno || *end || end==s || v<0 || v>1000000) die("Invalid iteration count");
    return v;
}
static void run(const char *path, long iterations, long warmup) {
    FILE *f=fopen(path,"rb");
    if (!f) die(path);
    char magic[8]; int64_t d[12];
    if (fread(magic,1,8,f)!=8 || memcmp(magic,"CONV001",8) ||
        fread(d,sizeof(int64_t),12,f)!=12) die("Invalid fixture header");
    for (int i=0;i<9;i++) if (d[i]<=0 || d[i]>1000000) die("Invalid shape");
    if (d[9]<0 || d[9]>1000000 || d[10]<0 || d[10]>1000000 ||
        (d[11]!=0 && d[11]!=1)) die("Invalid padding/bias");
    int64_t nh=d[2]+2*d[9]-d[5], nw=d[3]+2*d[10]-d[6];
    if (nh<0 || nw<0) die("Invalid output shape");
    int64_t oh=nh/d[7]+1, ow=nw/d[8]+1;
    size_t nx=mul(mul(mul(d[0],d[1]),d[2]),d[3]);
    size_t nk=mul(mul(mul(d[4],d[1]),d[5]),d[6]);
    size_t ny=mul(mul(mul(d[0],d[4]),oh),ow);
    float *x=read_array(f,nx), *w=read_array(f,nk);
    float *b=d[11]?read_array(f,d[4]):NULL, *ref=read_array(f,ny);
    if (fgetc(f)!=EOF) die("Unexpected fixture trailing data");
    fclose(f);
    float *y=buffer(ny);
    for (size_t i=0;i<ny;i++) y[i]=NAN;
    #define CALL() conv2d_f32(x,w,b,y,d[0],d[1],d[2],d[3],d[4],d[5],d[6],d[7],d[8],d[9],d[10])
    if (CALL()) die("Kernel returned nonzero status");
    double max_error=0; size_t failures=0;
    for (size_t i=0;i<ny;i++) {
        double err=fabs((double)y[i]-ref[i]);
        if (!isfinite(y[i]) || !isfinite(ref[i]) || err>1e-4+1e-4*fabs(ref[i])) {
            if (!failures) fprintf(stderr,"%s: first mismatch index %zu, got %.9g expected %.9g\n",path,i,y[i],ref[i]);
            failures++;
        }
        if (err>max_error) max_error=err;
    }
    if (failures) { fprintf(stderr,"%zu/%zu mismatches\n",failures,ny); exit(1); }
    printf("PASS %s max_abs=%.6g",path,max_error);
    if (iterations) {
        for (long i=0;i<warmup;i++) if (CALL()) die("Warmup failed");
        double *times=malloc(mul((size_t)iterations,sizeof(double)));
        if (!times) die("Allocation failed");
        for (long i=0;i<iterations;i++) {
            double start=now();
            int status=CALL();
            times[i]=now()-start;
            if (status) die("Timed call failed");
        }
        qsort(times,iterations,sizeof(double),compare_double);
        double median=iterations%2?times[iterations/2]:
            (times[iterations/2-1]+times[iterations/2])*0.5;
        double flops=2.0*(double)ny*d[1]*d[5]*d[6];
        printf(" median_ms=%.6f min_ms=%.6f GFLOP/s=%.3f",median*1e3,times[0]*1e3,flops/median/1e9);
        free(times);
    }
    puts("");
    free(x); free(w); free(b); free(ref); free(y);
    #undef CALL
}
int main(int argc, char **argv) {
    uint16_t endian=1;
    if (*(unsigned char *)&endian!=1 || sizeof(float)!=4) die("Requires little-endian FP32 host");
    if (argc<2 || argc>4) { fprintf(stderr,"Usage: %s manifest.txt [iterations=0] [warmup=2]\n",argv[0]); return 1; }
    long iterations=argc>2?number(argv[2]):0, warmup=argc>3?number(argv[3]):2;
    FILE *manifest=fopen(argv[1],"r");
    if (!manifest) die("Cannot open manifest; run make generate first");
    char line[1024], path[4096];
    const char *slash=strrchr(argv[1],'/');
    size_t prefix=slash?(size_t)(slash-argv[1]+1):0, cases=0;
    while (fgets(line,sizeof(line),manifest)) {
        line[strcspn(line,"\r\n")]=0;
        if (!*line) continue;
        if (prefix+strlen(line)+1>sizeof(path)) die("Fixture path too long");
        memcpy(path,argv[1],prefix); strcpy(path+prefix,line);
        run(path,iterations,warmup); cases++;
    }
    fclose(manifest);
    if (!cases) die("Empty manifest");
    printf("%zu cases passed; atol=rtol=1e-4; timing includes only C kernel calls.\n",cases);
    return 0;
}
