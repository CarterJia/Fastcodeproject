#define _GNU_SOURCE
#include "kernels.h"
#include <x86intrin.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <string.h>
#include <time.h>
#include <sys/mman.h>
#include <unistd.h>
static double now(){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t tick(){_mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t;}
static float *buf(size_t n){void*p;if(posix_memalign(&p,64,n*4))exit(2);return p;}
static uint32_t rng=645;
static void fill(float*p,size_t n){for(size_t i=0;i<n;i++){rng=rng*1664525u+1013904223u;p[i]=((int)(rng>>16)-32768)*0.000003f;}}
static void ref(const float*x,const float*w,float*y,int ci,int co,int hi,int wi,int tile,int stride){
 for(int o=0;o<co;o++)for(int t=0;t<tile;t++){
  double a=0;for(int c=0;c<ci;c++)for(int r=0;r<3;r++)for(int k=0;k<3;k++)a+=(double)x[((size_t)c*hi+r)*wi+t*stride+k]*w[((size_t)o*ci+c)*9+r*3+k];
  y[o*tile+t]=a;
 }
}
static void same(float*a,float*b,size_t n,const char*name){for(size_t i=0;i<n;i++)if(!isfinite(a[i])||fabs(a[i]-b[i])>2e-6+2e-4*fabs(b[i])){fprintf(stderr,"FAIL %s %zu got=%g ref=%g\n",name,i,a[i],b[i]);exit(1);}}
static void validate(){
 int count=0;
 for(int v=0;v<nvariants;v++)for(int cc=0;cc<2;cc++)for(int off=0;off<3;off++){
  struct variant q=variants[v];int ci=cc?17:3,co=16,hi=3,wi=(q.tile-1)*q.stride+3,offset=off==2?7:off;
  size_t nx=(size_t)ci*hi*wi,ny=(size_t)co*q.tile;
  float*storage=buf(nx+offset),*x=storage+offset,*w=buf((size_t)ci*co*9),*out=buf(ny+16),*r=buf(ny);
  void *mapping=0;size_t mapbytes=0;
  if(off==0){size_t page=sysconf(_SC_PAGESIZE);mapbytes=((nx*4+page-1)/page+1)*page;mapping=mmap(0,mapbytes,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(mapping==MAP_FAILED)exit(4);if(mprotect((char*)mapping+mapbytes-page,page,PROT_NONE))exit(4);free(storage);storage=(float*)((char*)mapping+mapbytes-page-nx*4);x=storage;}
  fill(x,nx);fill(w,(size_t)ci*co*9);
  for(size_t i=0;i<ny+16;i++)out[i]=12345;
  ref(x,w,r,ci,co,hi,wi,q.tile,q.stride);q.fn(x,w,out+8,ci,co,hi,wi);same(out+8,r,ny,q.name);
  for(int i=0;i<8;i++)if(out[i]!=12345||out[ny+8+i]!=12345)exit(3);
  if(mapping)munmap(mapping,mapbytes);else free(storage);free(w);free(out);free(r);count++;
 }
 fprintf(stderr,"PASS %d minimum-width/unaligned/reference/guard cases\n",count);
}
static volatile float sink;
static int allowed(const char *s,int v){if(!s)return 1;while(*s){char*end;int a=strtol(s,&end,10);if(end==s)return 0;if(a==v)return 1;s=*end?end+1:end;}return 0;}
int main(int argc,char**argv){
 validate();if(argc>1)return 0;
 int shapes[][4]={{3,16,3,49},{32,64,80,80},{128,64,40,80},{512,16,5,55},{512,64,3,49},{16,16,320,320},{64,64,80,80}};
 int rounds=getenv("ROUNDS")?atoi(getenv("ROUNDS")):5;double target=getenv("TARGET_SEC")?atof(getenv("TARGET_SEC")):.005;
 puts("shape,ci,co,hi,wi,variant,name,tile,stride,round,ns,fpc,gflops");
 for(int sh=0;sh<7;sh++){
  if(!allowed(getenv("SHAPES"),sh))continue;
  int ci=shapes[sh][0],co=shapes[sh][1],hi=shapes[sh][2],wi=shapes[sh][3];size_t nx=(size_t)ci*hi*wi,nw=(size_t)ci*co*9;
  float*x=buf(nx),*w=buf(nw),*y=buf(co*64),*r=buf(co*64);fill(x,nx);fill(w,nw);
  for(int v=0;v<nvariants;v++)if(allowed(getenv("VARIANTS"),v)){
   struct variant q=variants[v];if((q.tile-1)*q.stride+3>wi)continue;ref(x,w,r,ci,co,hi,wi,q.tile,q.stride);q.fn(x,w,y,ci,co,hi,wi);same(y,r,co*q.tile,q.name);
  }
  for(int round=0;round<rounds;round++)for(int vv=0;vv<nvariants;vv++){
   int v=(vv*(nvariants-1)+round*11)%nvariants;if(!allowed(getenv("VARIANTS"),v))continue;struct variant q=variants[v];
   if((q.tile-1)*q.stride+3>wi)continue;
   for(int i=0;i<100;i++)q.fn(x,w,y,ci,co,hi,wi);
   int reps=1;double dt;
   do{double t=now();for(int i=0;i<reps;i++)q.fn(x,w,y,ci,co,hi,wi);dt=now()-t;if(dt<target)reps*=2;}while(dt<target);
   double t=now();uint64_t a=tick();for(int i=0;i<reps;i++)q.fn(x,w,y,ci,co,hi,wi);uint64_t b=tick();dt=now()-t;sink=y[0];
   double f=2.0*q.tile*co*ci*9,cycles=(b-a)*(3.2/2.1)/reps;
   printf("%d,%d,%d,%d,%d,%d,%s,%d,%d,%d,%.3f,%.5f,%.5f\n",sh,ci,co,hi,wi,v,q.name,q.tile,q.stride,round,dt*1e9/reps,f/cycles,f*reps/dt/1e9);fflush(stdout);
  }
  free(x);free(w);free(y);free(r);
 }
 return 0;
}
