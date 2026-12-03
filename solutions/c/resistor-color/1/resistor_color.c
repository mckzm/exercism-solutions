#include "resistor_color.h"
#include <stdbool.h>

uint16_t color_code(resistor_band_t color) {
    return (uint16_t) color;
}

const resistor_band_t *colors(void) {
    static resistor_band_t colors[10];
    static bool populated = false;

    if (!populated) {
        for (int i = 0; i <= 9; ++i) colors[i] = (resistor_band_t) i;
        populated = true;
    }
    
    return colors;
}
