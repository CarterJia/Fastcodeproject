#include "conv1x1.h"
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

static int check_layer(int pixels, int ci, int co, int activate)
{
    float input[pixels * ci], weights[ci * co], packed[ci * co], bias[co];
    float result[pixels * co];
    for (int i = 0; i < pixels * ci; ++i)
        input[i] = (i % 29 - 14) / 19.0f;
    for (int i = 0; i < co * ci; ++i)
        weights[i] = (i % 37 - 18) / 23.0f;
    for (int i = 0; i < co; ++i)
        bias[i] = (i % 7 - 3) / 5.0f;
    for (int i = 0; i < pixels * co; ++i)
        result[i] = NAN;
    conv1x1_pack_weights_nhwc_f32(packed, weights, ci, co);
    conv1x1_nhwc_f32(input, result, packed, activate ? bias : NULL,
                      ci, co, pixels, activate);
    for (int p = 0; p < pixels; ++p)
        for (int c = 0; c < co; ++c) {
            double expected = activate ? bias[c] : 0.;
            for (int i = 0; i < ci; ++i)
                expected += (double)input[p * ci + i] * weights[c * ci + i];
            if (activate)
                expected /= 1.0 + exp(-expected);
            if (!(fabs(result[p * co + c] - expected) < 3e-5 + 2e-6 * fabs(expected))) {
                fprintf(stderr, "NHWC Conv1x1 failed for %d pixels, %d→%d, activation=%d at (%d,%d)\n",
                        pixels, ci, co, activate, p, c);
                return 1;
            }
        }
    return 0;
}

int main(void)
{
    if (check_layer(5, 7, 9, 0) || check_layer(7, 13, 16, 1) ||
        check_layer(405, 17, 35, 1) || check_layer(400, 80, 80, 0))
        return EXIT_FAILURE;
    puts("PASS: NHWC Conv1x1, pixel and channel tails, linear and SiLU");
    return EXIT_SUCCESS;
}
