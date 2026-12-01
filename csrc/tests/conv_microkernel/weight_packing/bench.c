#define _GNU_SOURCE
#include "kernels.h"
#include <x86intrin.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <time.h>
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t tick(void){_mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t;}
static float*buf(size_t n){void*p;if(posix_memalign(&p,64,n*sizeof(float)))exit(2);return p;}
static uint32_t rng=645;
static void fill(float*p,size_t n){for(size_t i=0;i<n;i++){rng=rng*1664525u+1013904223u;p[i]=((int)(rng>>16)-32768)*.000003f;}}
static void reference(const float*x,const float*w,double*y,int ci,int co,int hi,int wi,int s){
 for(int o=0;o<co;o++)for(int t=0;t<24;t++){
 double z=0;for(int c=0;c<ci;c++)for(int r=0;r<3;r++)for(int k=0;k<3;k++)z+=(double)x[((size_t)c*hi+r)*wi+t*s+k]*w[((size_t)o*ci+c)*9+r*3+k];y[o*24+t]=z;}}
static volatile float sink;
__attribute__((noinline)) static void pack_weights(const float *src,float *dst,int ci,int co){
 for(int o=0;o<co;o+=16)for(int z=0;z<9*ci;z++){
  const float*q=src+(size_t)z*co+o;float*d=dst+(size_t)o*9*ci+z*16;
  _mm256_storeu_ps(d,_mm256_loadu_ps(q));_mm256_storeu_ps(d+8,_mm256_loadu_ps(q+8));
 }
}
int main(int argc,char**argv){
 (void)argv;int shapes[][4]={{3,16,3,49},{16,16,320,320},{32,64,160,160},{64,64,80,80},{128,128,40,80},{512,16,5,55},{512,64,3,49},{17,32,3,49},{512,16,3,49},{512,32,3,49},{512,128,3,49},{256,64,3,49},{128,64,3,49},{64,64,3,49}};
 int rounds=getenv("ROUNDS")?atoi(getenv("ROUNDS")):9;double target=getenv("TARGET_SEC")?atof(getenv("TARGET_SEC")):.02;int checked=0;
 puts("shape,ci,co,hi,wi,name,stride,round,ns,fpc,gflops");
 FILE *pc=argc==1?fopen(getenv("PACK_CSV")?getenv("PACK_CSV"):"packing.csv","w"):NULL;
 if(pc)fprintf(pc,"shape,ci,co,round,ns,scaled_cycles,read_write_GBs\n");
 for(int sh=0;sh<14;sh++){
 int ci=shapes[sh][0],co=shapes[sh][1],hi=shapes[sh][2],wi=shapes[sh][3];size_t nx=(size_t)ci*hi*wi,nw=(size_t)ci*co*9,ny=24*co;
 float*xbase=buf(nx+1),*x=xbase+1,*hbase=buf(nx+1),*h=hbase+1,*w=buf(nw),*hw=buf(nw),*packed=buf(nw),*yb=buf(ny+2),*y=yb+1;
 double*ref=malloc(ny*sizeof(double));fill(x,nx);fill(w,nw);
 for(int c=0;c<ci;c++)for(int r=0;r<hi;r++)for(int k=0;k<wi;k++)h[((size_t)r*wi+k)*ci+c]=x[((size_t)c*hi+r)*wi+k];
 for(int o=0;o<co;o++)for(int c=0;c<ci;c++)for(int r=0;r<3;r++)for(int k=0;k<3;k++)hw[(((size_t)r*3+k)*ci+c)*co+o]=w[((size_t)o*ci+c)*9+r*3+k];
 pack_weights(hw,packed,ci,co);
 for(int v=0;v<nvariants;v++){
 struct variant q=variants[v];reference(x,w,ref,ci,co,hi,wi,q.stride);yb[0]=yb[ny+1]=12345;
 q.fn(q.nhwc?h:x,q.channel==2?packed:(q.channel?hw:w),y,ci,co,hi,wi);
 for(int o=0;o<co;o++)for(int t=0;t<24;t++){double z=y[q.channel?t*co+o:o*24+t],rr=ref[o*24+t];if(!isfinite(z)||fabs(z-rr)>2e-6+2e-4*fabs(rr)){fprintf(stderr,"FAIL %s shape%d o%d t%d got%g ref%g\n",q.name,sh,o,t,z,rr);return 1;}}
 if(yb[0]!=12345||yb[ny+1]!=12345)return 2;
 checked++;
 }
 if(argc==1&&sh!=7)for(int round=0;round<rounds;round++)for(int vv=0;vv<nvariants;vv++){
 int v=(vv+round*3)%nvariants;struct variant q=variants[v];const float*xx=q.nhwc?h:x,*ww=q.channel==2?packed:(q.channel?hw:w);
 for(int i=0;i<100;i++)q.fn(xx,ww,y,ci,co,hi,wi);
 int reps=1;double dt;do{double t=now();for(int i=0;i<reps;i++)q.fn(xx,ww,y,ci,co,hi,wi);dt=now()-t;if(dt<target)reps*=2;}while(dt<target);
 double t=now();uint64_t a=tick();for(int i=0;i<reps;i++)q.fn(xx,ww,y,ci,co,hi,wi);uint64_t b=tick();dt=now()-t;sink=y[0];double f=2.*24*co*ci*9;
 printf("%d,%d,%d,%d,%d,%s,%d,%d,%.3f,%.5f,%.5f\n",sh,ci,co,hi,wi,q.name,q.stride,round,dt*1e9/reps,f/((b-a)*(3.2/2.1)/reps),f*reps/dt/1e9);fflush(stdout);
 }
 if(argc==1&&sh!=7)for(int round=0;round<rounds;round++){
 for(int i=0;i<100;i++)pack_weights(hw,packed,ci,co);
 int reps=1;double dt;do{double t=now();for(int i=0;i<reps;i++)pack_weights(hw,packed,ci,co);dt=now()-t;if(dt<target)reps*=2;}while(dt<target);
 double t=now();uint64_t a=tick();for(int i=0;i<reps;i++)pack_weights(hw,packed,ci,co);uint64_t b=tick();dt=now()-t;sink=packed[nw-1];
 fprintf(pc,"%d,%d,%d,%d,%.3f,%.3f,%.3f\n",sh,ci,co,round,dt*1e9/reps,(b-a)*(3.2/2.1)/reps,2.0*nw*4*reps/dt/1e9);
 }
 free(xbase);free(hbase);free(w);free(hw);free(packed);free(yb);free(ref);
 }if(pc)fclose(pc);fprintf(stderr,"PASS %d reference/unaligned/guard cases\n",checked);return 0;
}
