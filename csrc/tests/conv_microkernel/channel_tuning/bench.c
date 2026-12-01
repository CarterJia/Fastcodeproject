#define _GNU_SOURCE
#include "kernels.h"
#include <x86intrin.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <time.h>
#include <linux/perf_event.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <unistd.h>
#include <string.h>
static int pf[3]={-1,-1,-1};
static void counters_init(void){
 if(!getenv("COUNTERS"))return;
 int events[]={PERF_COUNT_HW_CPU_CYCLES,PERF_COUNT_HW_REF_CPU_CYCLES,PERF_COUNT_HW_INSTRUCTIONS};
 for(int i=0;i<3;i++){struct perf_event_attr a;memset(&a,0,sizeof(a));a.type=PERF_TYPE_HARDWARE;a.size=sizeof(a);a.config=events[i];a.disabled=1;a.exclude_kernel=1;a.exclude_hv=1;a.read_format=PERF_FORMAT_TOTAL_TIME_ENABLED|PERF_FORMAT_TOTAL_TIME_RUNNING;
 pf[i]=syscall(__NR_perf_event_open,&a,0,-1,-1,0);if(pf[i]<0){perror("perf_event_open");exit(3);}}
}
static void counters_start(void){for(int i=0;i<3;i++)if(pf[i]>=0){ioctl(pf[i],PERF_EVENT_IOC_RESET,0);ioctl(pf[i],PERF_EVENT_IOC_ENABLE,0);}}
static void counters_stop(double*v){for(int i=0;i<3;i++){v[i]=NAN;if(pf[i]>=0){uint64_t a[3];ioctl(pf[i],PERF_EVENT_IOC_DISABLE,0);if(read(pf[i],a,sizeof(a))==sizeof(a)&&a[2])v[i]=(double)a[0]*a[1]/a[2];}}}
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t tick(void){_mm_lfence();uint64_t t=__rdtsc();_mm_lfence();return t;}
static float*buf(size_t n){void*p;if(posix_memalign(&p,64,n*4))exit(2);return p;}
static uint32_t rng=645;
static void fill(float*p,size_t n){for(size_t i=0;i<n;i++){rng=rng*1664525u+1013904223u;p[i]=((int)(rng>>16)-32768)*.000003f;}}
static int allowed(const char*s,int id){if(!s)return 1;while(*s){char*e;int n=strtol(s,&e,10);if(e==s)return 0;if(n==id)return 1;s=*e?e+1:e;}return 0;}
static volatile float sink;
int main(int argc,char**argv){
 (void)argv;
 // ci,co,height,width,k; final two shapes exercise reduction tails.
 int shapes[][5]={{3,16,3,61,3},{8,16,3,61,3},{16,16,3,61,3},{32,64,160,160,3},{64,64,80,80,3},{128,128,40,80,3},{512,64,3,61,3},{64,16,1,59,1},{128,16,1,59,1},{256,16,1,59,1},{17,32,3,61,3},{17,32,1,59,1}};
 int rounds=getenv("ROUNDS")?atoi(getenv("ROUNDS")):5;double target=getenv("TARGET_SEC")?atof(getenv("TARGET_SEC")):.005;
 counters_init();int checked=0;puts("shape,ci,co,hi,wi,k,variant,name,tile,stride,round,ns,fpc,gflops,actual_fpc,core_GHz,instructions_per_output");
 for(int sh=0;sh<12;sh++){
 if(!allowed(getenv("SHAPES"),sh))continue;
 int ci=shapes[sh][0],co=shapes[sh][1],hi=shapes[sh][2],wi=shapes[sh][3],k=shapes[sh][4];size_t nx=(size_t)ci*hi*wi,nw=(size_t)ci*co*k*k,ny=30*co;
 float*xb=buf(nx+1),*x=xb+1,*w=buf(nw),*packed=buf(nw),*yb=buf(ny+2),*y=yb+1;double*ref=malloc(ny*2*sizeof(double));fill(x,nx);fill(w,nw);
 for(int o=0;o<co;o+=16)for(int z=0;z<k*k*ci;z++)for(int j=0;j<16;j++)packed[(size_t)o*k*k*ci+z*16+j]=w[(size_t)z*co+o+j];
 for(int s=1;s<=2;s++)for(int t=0;t<30;t++)for(int o=0;o<co;o++){
 double z=0;for(int r=0;r<k;r++)for(int kk=0;kk<k;kk++)for(int c=0;c<ci;c++)z+=(double)x[((size_t)r*wi+t*s+kk)*ci+c]*w[(((size_t)r*k+kk)*ci+c)*co+o];ref[(s-1)*ny+t*co+o]=z;
 }
 for(int v=0;v<nvariants;v++){
 struct variant q=variants[v];if(q.k!=k||!allowed(getenv("VARIANTS"),v))continue;
 yb[0]=yb[ny+1]=12345;q.fn(x,packed,y,ci,co,wi);
 for(size_t i=0;i<ny;i++){double rr=ref[(q.stride-1)*ny+i];if(!isfinite(y[i])||fabs(y[i]-rr)>2e-6+2e-4*fabs(rr)){fprintf(stderr,"FAIL %s sh%d at%zu got%g ref%g\n",q.name,sh,i,y[i],rr);return 1;}}
 if(yb[0]!=12345||yb[ny+1]!=12345)return 2;
 checked++;
 }
 if(argc==1&&sh<10)for(int round=0;round<rounds;round++)for(int vv=0;vv<nvariants;vv++){
 int v=(vv+round*7)%nvariants;struct variant q=variants[v];if(q.k!=k||!allowed(getenv("VARIANTS"),v))continue;
 for(int i=0;i<100;i++)q.fn(x,packed,y,ci,co,wi);
 int reps=1;double dt;do{double t=now();for(int i=0;i<reps;i++)q.fn(x,packed,y,ci,co,wi);dt=now()-t;if(dt<target)reps*=2;}while(dt<target);
 counters_start();double t=now();uint64_t a=tick();for(int i=0;i<reps;i++)q.fn(x,packed,y,ci,co,wi);uint64_t b=tick();dt=now()-t;double counts[3];counters_stop(counts);sink=y[0];double f=2.*30*co*ci*k*k;
 printf("%d,%d,%d,%d,%d,%d,%d,%s,%d,%d,%d,%.3f,%.5f,%.5f,%.5f,%.5f,%.5f\n",sh,ci,co,hi,wi,k,v,q.name,q.tile,q.stride,round,dt*1e9/reps,f/((b-a)*(3.2/2.1)/reps),f*reps/dt/1e9,f*reps/counts[0],2.1*counts[0]/counts[1],counts[2]/reps/(30*co));fflush(stdout);
 }
 free(xb);free(w);free(packed);free(yb);free(ref);
 }fprintf(stderr,"PASS %d reference/unaligned/guard cases\n",checked);return 0;
}
