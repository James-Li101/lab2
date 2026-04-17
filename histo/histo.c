#include <stdio.h>
#include <math.h>

#define BINS 16

int main(void) {
    int bins[BINS] = {0};
    int bin_size = 1;
    int range = BINS * bin_size;
    int n;

    printf("%d bins of size %d for range [0,%d)\n", BINS, bin_size, range);

    while (scanf("%d", &n) == 1) {
        if (n < 0) continue;

        while (n >= range) {
            bin_size *= 2;
            range *= 2;

            for (int i = 0; i < BINS / 2; i++) {
                bins[i] = bins[i * 2] + bins[i * 2 + 1];
            }
            for (int i = BINS / 2; i < BINS; i++) {
                bins[i] = 0;
            }

            printf("%d bins of size %d for range [0,%d)\n", BINS, bin_size, range);
        }

        bins[n / bin_size]++;
    }

    int max_val = range - 1;
    int width = 1;
    while (max_val >= 10) {
        width++;
        max_val /= 10;
    }

    for (int i = 0; i < BINS; i++) {
        int low = i * bin_size;
        int high = low + bin_size - 1;
        printf("[%*d:%*d] ", width, low, width, high);
        for (int j = 0; j < bins[i]; j++) {
            putchar('*');
        }
        putchar('\n');
    }

    return 0;
}
