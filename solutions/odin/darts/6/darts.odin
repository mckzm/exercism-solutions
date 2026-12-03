package darts

import "core:math"

Ring :: struct {
    radius: f64,
    score: int,
}

Board :: struct {
    rings: [3]Ring,
}

Throw :: struct {
    radius: f64,
}

BOARD :: Board{
    rings = {
        {radius = 1, score = 10},
        {radius = 5, score = 5},
        {radius = 10, score = 1},
    }
}

score :: proc(x, y: f64) -> (score: int) {
    throw := Throw{math.hypot(x, y)}

    for ring in BOARD.rings {
        if throw.radius <= ring.radius {
            score = ring.score
            break
        }
    }

    return
}
