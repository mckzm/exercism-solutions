#include "resistor_color.h"

static const resistor_band_t color_tab[10] = {COLORS};

uint16_t color_code(resistor_band_t color) {
    return colors()[color];
}

const resistor_band_t *colors(void) {
    return color_tab;
}
