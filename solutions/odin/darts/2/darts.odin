package darts

import "core:math"

score :: proc(x, y: f64) -> (score: int) {
	radius := math.hypot(x, y)

    if radius <= 1 do return 10
    if radius <= 5 do return 5
    if radius <= 10 do return 1

    return
}
