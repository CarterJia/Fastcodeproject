#define main packing_benchmark_main
#include "bench.c"
#undef main
#include <math.h>
void tile_k3(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
void tile_k3_remainder(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int,int);
static size_t plen(int c,int h,int w) {return (size_t)h*((w+23)/24)*c*96;}
static void conv(float *p,float *y,float *weights,int ci,int co,int h,int w) {
    size_t tile=0;
    for(int r=0;r<h;r++)for(int x=0;x<w;x+=24,tile++) {
        float *in=p+tile*ci*96,*out=y+(size_t)r*w+x;
        if(w-x>=24)tile_k3(in,out,weights,0,0,32,3,w,h,ci,co,1,3);
        else tile_k3_remainder(in,out,weights,0,0,32,3,w,h,ci,co,1,3,w-x);
    }
}
static void fill(float *x,size_t n) {for(size_t i=0;i<n;i++)x[i]=((int)(i*17%31)-15)*0.003f;}
static void reference(float *x,float *y,float *wt,int ci,int co,int h,int w) {
    for(int o=0;o<co;o++)for(int yy=0;yy<h;yy++)for(int xx=0;xx<w;xx++) {
        double v=0;for(int c=0;c<ci;c++)for(int a=0;a<3;a++)for(int b=0;b<3;b++) {
            int iy=yy+a-1,ix=xx+b-1;
            if(iy>=0&&iy<h&&ix>=0&&ix<w)v+=(double)x[((size_t)c*h+iy)*w+ix]*wt[((size_t)o*ci+c)*9+a*3+b];
        }
        y[((size_t)o*h+yy)*w+xx]=v;
    }
}
static void same(float *a,float *b,size_t n) {
    for(size_t i=0;i<n;i++)if(!isfinite(a[i])||fabsf(a[i]-b[i])>1e-5f+1e-4f*fabsf(b[i])) {
        fprintf(stderr,"convolution mismatch at %zu: %g vs %g\n",i,a[i],b[i]);exit(1);
    }
}
static void check_conv(int h,int w) {
    int ci=3,co=8;size_t nx=(size_t)ci*h*w,ny=(size_t)co*h*w;
    float *x=alloc(nx),*y=alloc(ny),*ref=alloc(ny),*wt=alloc(ci*co*9),*p=alloc(plen(ci,h,w));
    fill(x,nx);fill(wt,ci*co*9);pack_pad(p,x,ci,h,w);conv(p,y,wt,ci,co,h,w);
    reference(x,ref,wt,ci,co,h,w);same(y,ref,ny);
    free(x);free(y);free(ref);free(wt);free(p);
}
typedef struct {int c,h,w;float *px,*mid,*pm,*out,*pad,*wa,*wb;} Case;
static void run(Case *a,int mode) {
    int c=a->c,h=a->h,w=a->w;
    if(mode==3){pack_pad(a->pm,a->mid,c,h,w);return;}
    if(mode==4){conv(a->pm,a->out,a->wb,c,c,h,w);return;}
    conv(a->px,a->mid,a->wa,c,c,h,w);
    if(mode==1)pack_pad(a->pm,a->mid,c,h,w);
    if(mode==2){pad_simd(a->pad,a->mid,c,h,w);pack_simd(a->pm,a->pad,c,h,w);}
    conv(a->pm,a->out,a->wb,c,c,h,w);
}
int main(int argc,char **argv) {
    int widths[]={1,7,23,24,25,47,48,49};
    for(int h=1;h<=4;h++)for(int j=0;j<8;j++)check_conv(h,widths[j]);
    puts("PASS 32 full-convolution reference cases");
    if(argc>1)return 0;
    int shapes[][3]={{16,320,320},{32,160,160},{64,80,80},{128,40,40},{256,20,20}};
    puts("c,h,w,round,mode,repeats,ms,scaled_cycles");
    for(int s=0;s<5;s++) {
        int c=shapes[s][0],h=shapes[s][1],w=shapes[s][2];size_t n=(size_t)c*h*w;
        float *x=alloc(n),*expected=alloc(n);fill(x,n);
        Case a={c,h,w,alloc(plen(c,h,w)),alloc(n),alloc(plen(c,h,w)),alloc(n),alloc((size_t)c*(h+2)*pitch(w)),alloc((size_t)c*c*9),alloc((size_t)c*c*9)};
        fill(a.wa,(size_t)c*c*9);fill(a.wb,(size_t)c*c*9);pack_pad(a.px,x,c,h,w);
        conv(a.px,a.mid,a.wa,c,c,h,w);pack_pad(a.pm,a.mid,c,h,w);
        run(&a,0);memcpy(expected,a.out,n*4);
        for(int mode=1;mode<=2;mode++){run(&a,mode);same(a.out,expected,n);}
        for(int round=0;round<7;round++)for(int m=0;m<5;m++) {
            int mode=(m+round)%5;
            for(int i=0;i<5;i++)run(&a,mode);
            int reps=1;double dt;
            do {double t=now();for(int i=0;i<reps;i++)run(&a,mode);dt=now()-t;if(dt<0.03)reps*=2;}while(dt<0.03);
            double t=now();uint64_t t0=ticks();for(int i=0;i<reps;i++)run(&a,mode);uint64_t t1=ticks();dt=now()-t;
            sink=a.out[n/2];
            printf("%d,%d,%d,%d,%d,%d,%.7f,%.3f\n",c,h,w,round,mode,reps,dt*1000/reps,(t1-t0)*(3.2/2.1)/reps);fflush(stdout);
        }
        free(x);free(expected);free(a.px);free(a.mid);free(a.pm);free(a.out);free(a.pad);free(a.wa);free(a.wb);
    }
}
