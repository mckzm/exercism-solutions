#include "resistor_color.h"

static const resistor_band_t color_bands[10] = {COLOR_BANDS};

uint16_t color_code(resistor_band_t color) {
    return color;
}

const resistor_band_t *colors(void) {
    return color_bands;
}
