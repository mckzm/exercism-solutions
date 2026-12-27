class Darts {
  static score(x,y) {
    var board = Board.new()
    var hypot = x * x + y * y
    
    for (r in board.rings) {
      if (hypot <= r.radius) return r.score
    }

    return 0
  }
}

class Board {
  construct new() {
    _rings = [
      Ring.new(1, 10),
      Ring.new(25, 5),
      Ring.new(100, 1),
    ]
  }

  rings { _rings }
}

class Ring {
  construct new(radius, score) {
    _radius = radius
    _score = score
  }

  radius { _radius }
  score { _score }
}