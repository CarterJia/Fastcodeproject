#include <immintrin.h>
#include <stddef.h>
#include <string.h>
void pack_pad(float* pack_x, float* x, int ci, int hi, int wi)
{   
    size_t count = 0;
    for (int i = 0; i < hi; i++) {
        for (int j = 0; j < wi; j+=24) {
            for (int k = 0; k < ci; k++) {
                __m256 r0c0 = _mm256_setzero_ps();
                __m256 r0c1 = _mm256_setzero_ps();
                __m256 r0c2 = _mm256_setzero_ps();
                __m256 r0c3 = _mm256_setzero_ps();

                __m256 r1c0 = _mm256_setzero_ps();
                __m256 r1c1 = _mm256_setzero_ps();
                __m256 r1c2 = _mm256_setzero_ps();
                __m256 r1c3 = _mm256_setzero_ps();

                __m256 r2c0 = _mm256_setzero_ps();
                __m256 r2c1 = _mm256_setzero_ps();
                __m256 r2c2 = _mm256_setzero_ps();
                __m256 r2c3 = _mm256_setzero_ps();
                
                int src_col = (j == 0) ? 0 : j - 1;
                float *src0 = i > 0 ? x + ((size_t)k * hi + i - 1) * wi + src_col : NULL;
                float *src1 = x + ((size_t)k * hi + i) * wi + src_col;
                float *src2 = i + 1 < hi ? x + ((size_t)k * hi + i + 1) * wi + src_col : NULL;
                __m256i tail = _mm256_setr_epi32(-1, j == 0 ? 0 : -1, 0, 0, 0, 0, 0, 0);

                float *dst0 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32;
                float *dst1 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32;
                float *dst2 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32;

                if (i == 0) {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_setzero_ps();
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            if (src2 != NULL) r2c0 = _mm256_maskload_ps(src2, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                        }
                        if (n > 8) {
                            r0c1 = _mm256_setzero_ps();
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            if (src2 != NULL) r2c1 = _mm256_maskload_ps(src2 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                        }
                        if (n > 16) {
                            r0c2 = _mm256_setzero_ps();
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            if (src2 != NULL) r2c2 = _mm256_maskload_ps(src2 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                        }
                        if (n > 24) {
                            r0c3 = _mm256_setzero_ps();
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            if (src2 != NULL) r2c3 = _mm256_maskload_ps(src2 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                        }
                    } else {
                        r0c0 = _mm256_setzero_ps();
                        r0c1 = _mm256_setzero_ps();
                        r0c2 = _mm256_setzero_ps();
                        r0c3 = _mm256_setzero_ps();

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        if (src2 != NULL) r2c0 = _mm256_loadu_ps(src2 + 0);
                        if (src2 != NULL) r2c1 = _mm256_loadu_ps(src2 + 8);
                        if (src2 != NULL) r2c2 = _mm256_loadu_ps(src2 + 16);
                        if (src2 != NULL) r2c3 = _mm256_maskload_ps(src2 + 24, tail);
                    }
                }
                else if (i == hi - 1) {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_maskload_ps(src0, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r2c0 = _mm256_setzero_ps();
                        }
                        if (n > 8) {
                            r0c1 = _mm256_maskload_ps(src0 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r2c1 = _mm256_setzero_ps();
                        }
                        if (n > 16) {
                            r0c2 = _mm256_maskload_ps(src0 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r2c2 = _mm256_setzero_ps();
                        }
                        if (n > 24) {
                            r0c3 = _mm256_maskload_ps(src0 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r2c3 = _mm256_setzero_ps();
                        }
                    } else {
                        r0c0 = _mm256_loadu_ps(src0 + 0);
                        r0c1 = _mm256_loadu_ps(src0 + 8);
                        r0c2 = _mm256_loadu_ps(src0 + 16);
                        r0c3 = _mm256_maskload_ps(src0 + 24, tail);

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        r2c0 = _mm256_setzero_ps();
                        r2c1 = _mm256_setzero_ps();
                        r2c2 = _mm256_setzero_ps();
                        r2c3 = _mm256_setzero_ps();
                    }
                } else {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_maskload_ps(src0, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r2c0 = _mm256_maskload_ps(src2, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                        }
                        if (n > 8) {
                            r0c1 = _mm256_maskload_ps(src0 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r2c1 = _mm256_maskload_ps(src2 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                        }
                        if (n > 16) {
                            r0c2 = _mm256_maskload_ps(src0 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r2c2 = _mm256_maskload_ps(src2 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                        }
                        if (n > 24) {
                            r0c3 = _mm256_maskload_ps(src0 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r2c3 = _mm256_maskload_ps(src2 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                        }
                    } else {
                        r0c0 = _mm256_loadu_ps(src0 + 0);
                        r0c1 = _mm256_loadu_ps(src0 + 8);
                        r0c2 = _mm256_loadu_ps(src0 + 16);
                        r0c3 = _mm256_maskload_ps(src0 + 24, tail);

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        r2c0 = _mm256_loadu_ps(src2 + 0);
                        r2c1 = _mm256_loadu_ps(src2 + 8);
                        r2c2 = _mm256_loadu_ps(src2 + 16);
                        r2c3 = _mm256_maskload_ps(src2 + 24, tail);
                    }
                }

                if (j == 0) {
                    dst0[0] = 0.0f;
                    _mm256_storeu_ps(dst0 + 1, r0c0);
                    _mm256_storeu_ps(dst0 + 9, r0c1);
                    _mm256_storeu_ps(dst0 + 17, r0c2);
                    dst0[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r0c3));
                    memset(dst0 + 26, 0, 6 * sizeof(float));

                    dst1[0] = 0.0f;
                    _mm256_storeu_ps(dst1 + 1, r1c0);
                    _mm256_storeu_ps(dst1 + 9, r1c1);
                    _mm256_storeu_ps(dst1 + 17, r1c2);
                    dst1[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r1c3));
                    memset(dst1 + 26, 0, 6 * sizeof(float));

                    dst2[0] = 0.0f;
                    _mm256_storeu_ps(dst2 + 1, r2c0);
                    _mm256_storeu_ps(dst2 + 9, r2c1);
                    _mm256_storeu_ps(dst2 + 17, r2c2);
                    dst2[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r2c3));
                    memset(dst2 + 26, 0, 6 * sizeof(float));

                } else {
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 0, r0c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 8, r0c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 16, r0c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 24, r0c3);

                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 0, r1c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 8, r1c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 16, r1c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 24, r1c3);

                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 0, r2c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 8, r2c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 16, r2c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 24, r2c3);
                }
            }
            count++;
        }
    }
}
