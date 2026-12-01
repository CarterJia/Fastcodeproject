#include "kernels.h"
#include "direct_stride2.h"
const struct variant variants[]={
    {"stride2_direct",stride2_direct,8,24,2},
    {"stride2_direct_block16",stride2_direct_block16,8,24,2}
};
const int nvariants=2;
