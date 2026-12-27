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
  static ringPairs() { __ring_pairs = [[1, 10], [25, 5], [100, 1]] }
    
  construct new() {
    _rings = Board.ringPairs().map {|p| Ring.new(p[0], p[1])}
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