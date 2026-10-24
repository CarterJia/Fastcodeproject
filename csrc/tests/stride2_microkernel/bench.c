#define _POSIX_C_SOURCE 200809L
#include <x86intrin.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <time.h>
typedef void (*kernel)(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
void stride1(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
void stride2_packed(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
void stride2_direct(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
static kernel funcs[]={stride1,stride2_packed,stride2_direct};
static int pitches[]={32,64,56};
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t ticks(void){_mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t;}
static float *buf(size_t n){void *p;if(posix_memalign(&p,64,n*4))exit(2);return p;}
static float value(size_t i){return ((int)((i*17+13)%101)-50)*0.007f;}
static volatile float sink;
int main(int argc,char **argv){
 int cis[]={3,16,32,64,128,256,512},cos[]={4,16,64};int checks=0;
 puts("ci,co,mode,round,ns,scaled_cycles,flops_per_scaled_cycle,gflops");
 for(int cc=0;cc<7;cc++)for(int oc=0;oc<3;oc++){
  int ci=cis[cc],co=cos[oc];size_t nw=(size_t)ci*co*9;
  float *w=buf(nw),*y=buf(co*24),*inputs[3];
  for(size_t i=0;i<nw;i++)w[i]=value(i+17);
  for(int m=0;m<3;m++){
   inputs[m]=buf((size_t)ci*3*pitches[m]);
   for(int z=0;z<ci;z++)for(int r=0;r<3;r++)for(int col=0;col<pitches[m];col++){
    int sx=m==1?(col<32?2*col:2*(col-32)+1):col;
    inputs[m][((size_t)z*3+r)*pitches[m]+col]=sx<(m==0?26:49)?value(((size_t)z*3+r)*49+sx):0;
   }
   for(int i=0;i<co*24;i++)y[i]=NAN;
   funcs[m](inputs[m],y,w,0,0,pitches[m],3,24,1,ci,co,m?2:1,3);
   for(int o=0;o<co;o++)for(int x=0;x<24;x++){
    double ref=0;
    for(int z=0;z<ci;z++)for(int r=0;r<3;r++)for(int k=0;k<3;k++)
     ref+=(double)value(((size_t)z*3+r)*49+x*(m?2:1)+k)*w[((size_t)o*ci+z)*9+r*3+k];
    if(!isfinite(y[o*24+x])||fabs(y[o*24+x]-ref)>1e-4+1e-4*fabs(ref)){
     fprintf(stderr,"FAIL ci=%d co=%d mode=%d output=%d,%d got=%g ref=%g\n",ci,co,m,o,x,y[o*24+x],ref);return 1;
    }
   }checks++;
  }
  if(argc==1)for(int round=0;round<7;round++)for(int mm=0;mm<3;mm++){
   int m=(mm+round)%3;kernel f=funcs[m];float *p=inputs[m];int pitch=pitches[m];
   for(int i=0;i<2000;i++)f(p,y,w,0,0,pitch,3,24,1,ci,co,m?2:1,3);
   int reps=1;double dt;
   do{double t=now();for(int i=0;i<reps;i++)f(p,y,w,0,0,pitch,3,24,1,ci,co,m?2:1,3);dt=now()-t;if(dt<0.01)reps*=2;}while(dt<0.01);
   double t=now();uint64_t a=ticks();for(int i=0;i<reps;i++)f(p,y,w,0,0,pitch,3,24,1,ci,co,m?2:1,3);uint64_t b=ticks();dt=now()-t;
   sink=y[co*24-1];double cyc=(b-a)*(3.2/2.1)/reps,flops=2.0*24*co*ci*9;
   printf("%d,%d,%d,%d,%.3f,%.3f,%.5f,%.5f\n",ci,co,m,round,dt*1e9/reps,cyc,flops/cyc,flops*reps/dt/1e9);fflush(stdout);
  }
  for(int m=0;m<3;m++)free(inputs[m]);free(y);free(w);
 }
 fprintf(stderr,"PASS %d reference cases\n",checks);return 0;
}
