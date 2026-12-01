#define _POSIX_C_SOURCE 200809L
#include <x86intrin.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
#include <time.h>
void run(const float*,const float*,float*,int,int,int,int,int,int,int,int,int);
static double now(){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t tick(){_mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t;}
static float *buf(size_t n){void*p;if(posix_memalign(&p,64,4*n))exit(2);return p;}
static float val(size_t i){return ((int)(i*17%97)-48)*.002f;}
static volatile float sink;
int main(int argc,char**argv){
 int rounds=getenv("ROUNDS")?atoi(getenv("ROUNDS")):5;
 double target=getenv("TARGET_SEC")?atof(getenv("TARGET_SEC")):.005;
 int only_shape=getenv("ONLY_SHAPE")?atoi(getenv("ONLY_SHAPE")):-1;
 int only_cfg=getenv("ONLY_CFG")?atoi(getenv("ONLY_CFG")):-1;
 int shapes[][5]={{512,16,5,55,2},{64,64,80,80,3},{32,64,160,160,6},{128,128,40,80,3},{33,20,5,79,3}};
 int blocks[]={8,16,32,64,128};int checks=0;
 puts("shape,ci,co,hi,wi,tiles,mode,bc,bo,bt,round,ns,fpc,gflops");
 for(int sh=0;sh<5;sh++){
  int ci=shapes[sh][0],co=shapes[sh][1],hi=shapes[sh][2],wi=shapes[sh][3],nt=shapes[sh][4],ow=nt*24;
  size_t nx=(size_t)ci*hi*wi,nw=(size_t)co*ci*9,ny=(size_t)co*ow;
  float*x=buf(nx),*w=buf(nw),*y=buf(ny),*ref=buf(ny);
  for(size_t i=0;i<nx;i++)x[i]=val(i);for(size_t i=0;i<nw;i++)w[i]=val(i+7);
  for(int o=0;o<co;o++)for(int t=0;t<ow;t++){
   double v=0;for(int c=0;c<ci;c++)for(int r=0;r<3;r++)for(int k=0;k<3;k++)v+=(double)x[((size_t)c*hi+r)*wi+t+k]*w[((size_t)o*ci+c)*9+r*3+k];
   ref[o*ow+t]=v;
  }
  int cfg[81][4],n=0;cfg[n][0]=0;cfg[n][1]=ci;cfg[n][2]=co;cfg[n++][3]=nt;
  for(int m=1;m<=4;m++)for(int b=0;b<5;b++)for(int o=0;o<2;o++)for(int t=0;t<2;t++){
   cfg[n][0]=m;cfg[n][1]=blocks[b];cfg[n][2]=o?64:16;cfg[n++][3]=t?4:1;
  }
  for(int z=0;z<n;z++){
   for(size_t i=0;i<ny;i++)y[i]=NAN;
   run(x,w,y,ci,co,hi,wi,nt,cfg[z][0],cfg[z][1],cfg[z][2],cfg[z][3]);
   for(size_t i=0;i<ny;i++)if(!isfinite(y[i])||fabsf(y[i]-ref[i])>1e-5+1e-4*fabsf(ref[i])){fprintf(stderr,"FAIL shape %d cfg %d at %zu\n",sh,z,i);return 1;}
   checks++;
  }
  if(argc==1 && sh<4 && (only_shape<0 || sh==only_shape))for(int round=0;round<rounds;round++)for(int zz=0;zz<n;zz++){
   int z=(zz*37+round*13)%n,m=cfg[z][0],bc=cfg[z][1],bo=cfg[z][2],bt=cfg[z][3];
   if(only_cfg>=0 && z!=0 && z!=only_cfg)continue;
   for(int i=0;i<10;i++)run(x,w,y,ci,co,hi,wi,nt,m,bc,bo,bt);
   int reps=1;double dt;
   do{double t=now();for(int i=0;i<reps;i++)run(x,w,y,ci,co,hi,wi,nt,m,bc,bo,bt);dt=now()-t;if(dt<target)reps*=2;}while(dt<target);
   double t=now();uint64_t a=tick();for(int i=0;i<reps;i++)run(x,w,y,ci,co,hi,wi,nt,m,bc,bo,bt);uint64_t b=tick();dt=now()-t;sink=y[ny-1];
   double flop=2.0*ow*co*ci*9,cyc=(b-a)*(3.2/2.1)/reps;
   printf("%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%.3f,%.5f,%.5f\n",sh,ci,co,hi,wi,nt,m,bc,bo,bt,round,dt*1e9/reps,flop/cyc,flop*reps/dt/1e9);fflush(stdout);
  }
  free(x);free(w);free(y);free(ref);
 }
 fprintf(stderr,"PASS %d reference configurations\n",checks);return 0;
}
