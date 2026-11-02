#include "conv1x1.h"
/* An intentionally scalar C baseline, not the PyTorch/YOLO baseline.
 * Compile separately with vectorization and FP contraction disabled. */
void conv1x1_scalar(const float *restrict x, const float *restrict weight,
                    float *restrict y, conv1x1_shape s) {
    const size_t spatial=(size_t)s.h*s.w;
    for (int n=0;n<s.n;++n) for (int o=0;o<s.co;++o)
        for (size_t p=0;p<spatial;++p) {
            float acc=0;
            for (int c=0;c<s.ci;++c)
                acc+=x[((size_t)n*s.ci+c)*spatial+p]*weight[(size_t)o*s.ci+c];
            y[((size_t)n*s.co+o)*spatial+p]=acc;
        }
}
