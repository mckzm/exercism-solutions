#ifndef RESISTOR_COLOR_H
#define RESISTOR_COLOR_H
#include <stdint.h>

#define COLOR_BANDS \
    BLACK, BROWN, RED, ORANGE, YELLOW, \
    GREEN, BLUE, VIOLET, GREY, WHITE,

typedef enum {COLOR_BANDS} resistor_band_t;

uint16_t color_code(resistor_band_t color);
const resistor_band_t *colors(void);

#endif
