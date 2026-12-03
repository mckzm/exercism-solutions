#include "resistor_color.h"
#include <stdbool.h>

uint16_t color_code(resistor_band_t color) {
    return (uint16_t) color;
}

const resistor_band_t *colors(void) {
    static const resistor_band_t colors[10] = {
        BLACK, BROWN, RED, ORANGE, YELLOW, GREEN, BLUE, VIOLET, GREY, WHITE
    };
    return colors;
}
