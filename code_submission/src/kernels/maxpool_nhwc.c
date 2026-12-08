#include "maxpool.h"

/* NHWC OpenMP implementation from dev/maxpool-nhwc-openmp (367dfe5). */

#include <immintrin.h>

/* Take five spatial neighbors lane by lane. Repeating the nearest edge
 * gives the same maximum as negative-infinity padding for finite inputs. */
static inline __attribute__((target("avx2")))
void max5(const float *line, float *out, int position, int length,
          size_t block_size) {
    const int last = length - 1;
    const float *a = line + (size_t)(position >= 2 ? position - 2 : 0) * block_size;
    const float *b = line + (size_t)(position >= 1 ? position - 1 : 0) * block_size;
    const float *c = line + (size_t)position * block_size;
    const float *d = line + (size_t)(position < last ? position + 1 : last) * block_size;
    const float *e = line + (size_t)(position < last - 1 ? position + 2 : last) * block_size;

    size_t i = 0;
    for (; i + 8 <= block_size; i += 8) {
        __m256 ab = _mm256_max_ps(_mm256_loadu_ps(a + i), _mm256_loadu_ps(b + i));
        __m256 de = _mm256_max_ps(_mm256_loadu_ps(d + i), _mm256_loadu_ps(e + i));
        __m256 outer = _mm256_max_ps(ab, de);
        _mm256_storeu_ps(out + i, _mm256_max_ps(outer, _mm256_loadu_ps(c + i)));
    }
    for (; i < block_size; ++i) {
        float ab = a[i] > b[i] ? a[i] : b[i];
        float de = d[i] > e[i] ? d[i] : e[i];
        float outer = ab > de ? ab : de;
        out[i] = outer > c[i] ? outer : c[i];
    }
}

__attribute__((target("avx2")))
void maxpool5x5_nhwc_kernel_f32(const float *input, float *output, int h, int w, int c,
                           float *scratch) {
    const size_t row_size = (size_t)w * c;
    #pragma omp parallel for schedule(static)
    for (int y = 0; y < h; ++y) {
        const size_t offset = (size_t)y * row_size;
        float *vertical = scratch + offset;
        max5(input, vertical, y, h, row_size);
        for (int x = 0; x < w; ++x)
            max5(vertical, output + offset + (size_t)x * c, x, w, c);
    }
}
