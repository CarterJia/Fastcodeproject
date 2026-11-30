#include "../../include/maxpool.h"
#include <limits.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv)
{
    enum { COUNT=51200, IMAGES=8 };
    if (argc != 2) return 2;
    size_t size = maxpool5x5_workspace_floats(1,128,20,20);
    if (size != 24*20 || maxpool5x5_workspace_floats(0,1,20,20) ||
        maxpool5x5_workspace_floats(INT_MAX,INT_MAX,20,20) ||
        maxpool5x5_workspace_floats(1,1,INT_MAX,INT_MAX)) return 1;
    float *data=malloc(4*COUNT*sizeof(float)), *y=malloc(3*COUNT*sizeof(float));
    float *storage=malloc((size+2)*sizeof(float));
    if (!data || !y || !storage) return 2;
    float *scratch=storage+1;
    FILE *f=fopen(argv[1],"rb");
    if (!f) return 2;
    if (maxpool5x5_f32(NULL,y,1,128,20,20,scratch,size) != -1) return 1;
    for (int image=0;image<IMAGES;image++) {
        if (fread(data,sizeof(float),4*COUNT,f)!=4*COUNT) return 2;
        for (int stage=0;stage<3;stage++) {
            float *out=y+stage*COUNT;
            for (int i=0;i<COUNT;i++) out[i]=NAN;
            storage[0]=storage[size+1]=123456;
            if (maxpool5x5_f32(stage ? y+(stage-1)*COUNT : data,out,
                              1,128,20,20,scratch,size) != 0) return 1;
            for (int i=0;i<COUNT;i++)
                if (out[i]!=data[(stage+1)*COUNT+i]) return 1;
            if (storage[0]!=123456 || storage[size+1]!=123456) return 1;
        }
    }
    fclose(f);free(data);free(y);free(storage);
    puts("PASS production: 24 real-image stages, workspace guards, invalid arguments");
    return 0;
}
