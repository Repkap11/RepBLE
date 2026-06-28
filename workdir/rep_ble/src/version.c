#include <stddef.h>
#include <string.h>
#include <stdio.h>

int zephyr_version_to_version(const char *src, char *dst, size_t dst_size) {
    const char *g = strstr(src, "-g");
    const char *plus = strrchr(src, '+');

    if (!g || !plus || plus < g) {
        return -1; // malformed input
    }

    /* version part: start .. "-g" */
    size_t version_len = (size_t)(g - src);

    /* count part: after '+' */
    const char *count = plus + 1;

    /* g+sha+optional-dirty part: "-g" .. before '+' */
    size_t g_part_len = (size_t)(plus - g);

    int written = snprintf(
        dst,
        dst_size,
        "%.*s-%s%.*s",
        (int)version_len, src,
        count,
        (int)g_part_len, g);

    if (written < 0 || (size_t)written >= dst_size) {
        return -1; // output buffer too small
    }

    return 0;
}