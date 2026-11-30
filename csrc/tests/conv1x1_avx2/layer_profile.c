#define _POSIX_C_SOURCE 200809L
#include "layer.h"
#include "kernels.h"
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

/* Separate diagnostic traversal. CLOCK_THREAD_CPUTIME_ID excludes time when
 * this thread is descheduled, includes kernel time, and is NOT core cycles.
 * No timers are inserted into the ordinary layer entry point. */
static uint64_t thread_ns(int *error) {
    struct timespec t;
    if (clock_gettime(CLOCK_THREAD_CPUTIME_ID,&t)) { *error=1; return 0; }
    return (uint64_t)t.tv_sec*UINT64_C(1000000000)+(uint64_t)t.tv_nsec;
}
static int compare_u64(const void *a, const void *b) {
    uint64_t x=*(const uint64_t *)a, y=*(const uint64_t *)b;
    return (x>y)-(x<y);
}

/* stats: weight, input, compute+stores/tails, total, empty timer pair, tile count.
 * CPU nanoseconds, except tile count. Raw intervals retain timer overhead.
 * Profile requires full input/weight/output/scratch buffers as in layer.h. */
int conv1x1_layer_profile(const float *x, const float *w, float *pw, float *y,
                         float *scratch, size_t ci, size_t co, size_t spatial,
                         int mr, uint64_t *stats) {
    const size_t limit=SIZE_MAX/sizeof(float);
    if (!x || !w || !pw || !y || !scratch || !stats || !ci || !co || !spatial ||
        (mr!=4 && mr!=5 && mr!=6 && mr!=10) || co>limit-(size_t)mr ||
        ci>limit/24 || ci>limit/(co+(size_t)mr) ||
        ci>limit/spatial || co>limit/spatial) return 1;
    size_t m=(size_t)mr, width=mr==4 ? 24 : mr==10 ? 8 : 16;
    int error=0;
    uint64_t empty[101];
    for (size_t i=0; i<101; ++i) {
        uint64_t start=thread_ns(&error);
        empty[i]=thread_ns(&error)-start;
    }
    qsort(empty,101,sizeof(*empty),compare_u64);
    memset(stats,0,6*sizeof(*stats));
    stats[4]=empty[50];
    uint64_t total_start=thread_ns(&error), start=thread_ns(&error);
    if (conv1x1_layer_pack(w,pw,ci,co,mr)) return 1;
    stats[0]=thread_ns(&error)-start;
    for (size_t p=0; p<spatial; p+=width) {
        size_t count=spatial-p<width ? spatial-p : width;
        start=thread_ns(&error);
        if (count==width) {
            if (mr==4) conv1x1_pack_input_24(x+p,scratch,ci,spatial);
            else if (mr==10) conv1x1_pack_input_8(x+p,scratch,ci,spatial);
            else conv1x1_pack_input_16(x+p,scratch,ci,spatial);
        } else {
            for (size_t ic=0; ic<ci; ++ic) {
                memcpy(scratch+ic*width,x+ic*spatial+p,count*sizeof(float));
                memset(scratch+ic*width+count,0,(width-count)*sizeof(float));
            }
        }
        stats[1]+=thread_ns(&error)-start;
        start=thread_ns(&error);
        for (size_t ob=0; ob<co; ob+=m) {
            const float *panel=pw+(ob/m)*ci*m;
            size_t rows=co-ob<m ? co-ob : m;
            float tile[96];
            int full=count==width && rows==m;
            float *out=full ? y+ob*spatial+p : tile;
            size_t pitch=full ? spatial : width;
            if (mr==4) conv1x1_tile_4x24_both_packed(scratch,panel,out,ci,pitch);
            else if (mr==10) conv1x1_tile_10x8_both_packed(scratch,panel,out,ci,pitch);
            else if (mr==5) conv1x1_tile_5x16_both_packed(scratch,panel,out,ci,pitch);
            else conv1x1_tile_6x16_both_packed(scratch,panel,out,ci,pitch);
            if (!full)
                for (size_t r=0; r<rows; ++r)
                    memcpy(y+(ob+r)*spatial+p,tile+r*width,count*sizeof(float));
        }
        stats[2]+=thread_ns(&error)-start;
        ++stats[5];
    }
    stats[3]=thread_ns(&error)-total_start;
    return error;
}
