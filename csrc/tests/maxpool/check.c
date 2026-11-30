#include "maxpool.h"
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

static float *alloc(size_t count)
{
    float *p = malloc(count * sizeof(float));
    if (!p) { perror("malloc"); exit(2); }
    return p;
}
static void reference(const float *x, float *y, int channels, int h, int w)
{
    for (int c = 0; c < channels; c++)
        for (int r = 0; r < h; r++)
            for (int col = 0; col < w; col++) {
                float m = -INFINITY;
                for (int dy = -2; dy <= 2; dy++)
                    for (int dx = -2; dx <= 2; dx++) {
                        int rr = r + dy, cc = col + dx;
                        if (rr >= 0 && rr < h && cc >= 0 && cc < w) {
                            float v = x[((size_t)c*h+rr)*w+cc];
                            if (v > m) m = v;
                        }
                    }
                y[((size_t)c*h+r)*w+col] = m;
            }
}
static int check(int channels, int h, int w, int negative)
{
    size_t n = (size_t)channels*h*w;
    float *x = alloc(n);
    float *storage = alloc(n+2), *y = storage+1, *ref = alloc(n);
    for (size_t i = 0; i < n; i++) {
        int v = (int)((i*137+19)%1009);
        x[i] = negative ? -(float)(v+1) : (float)(v-504);
    }
    reference(x,ref,channels,h,w);
    storage[0] = storage[n+1] = 123456;
    size_t workspace = maxpool5x5_workspace_floats(2,channels/2,h,w);
    float *scratch_storage = alloc(workspace+2), *scratch = scratch_storage+1;
    scratch_storage[0] = scratch_storage[workspace+1] = 123456;
    for (size_t i = 0; i < workspace; i++) scratch[i] = NAN;
    for (size_t i = 0; i < n; i++) y[i] = NAN;
    if (maxpool5x5_f32(x,y,2,channels/2,h,w,scratch,workspace) != 0) exit(1);
    for (size_t i = 0; i < n; i++) if (y[i] != ref[i]) exit(1);
    if (storage[0] != 123456 || storage[n+1] != 123456) exit(1);
    if (scratch_storage[0] != 123456 || scratch_storage[workspace+1] != 123456) exit(1);
    y[0] = 123456;
    if (maxpool5x5_f32(x,y,2,channels/2,h,w,scratch,workspace-1) != -1 || y[0] != 123456)
        exit(1);
    free(scratch_storage);
    free(x); free(storage); free(ref);
    return 1;
}
int main(void)
{
    const int sizes[] = {1,2,3,4,5,6,7,8,9,15,16,17,20,31,32,33};
    int checks = 0;
    for (size_t h = 0; h < sizeof(sizes)/sizeof(sizes[0]); h++)
        for (size_t w = 0; w < sizeof(sizes)/sizeof(sizes[0]); w++)
            for (int neg = 0; neg < 2; neg++) checks += check(2,sizes[h],sizes[w],neg);
    checks += check(128,20,20,0);
    printf("PASS %d exact-reference cases\n",checks);
    return 0;
}
