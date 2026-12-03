package darts

import "core:math"

score :: proc(x, y: f64) -> (score: int) {
	radius := math.hypot(x, y)

    switch {
        case radius <= 1:  score = 10
        case radius <= 5:  score = 5
        case radius <= 10: score = 1
    }

    return
}
