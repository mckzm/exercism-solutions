class Ring
  new: (@radius=0, @score=0) =>

class Board
  new: (pairs={}) =>
    @rings = [Ring r[1], r[2] for r in *pairs]

board = Board {{1, 10}, {25, 5}, {100, 1}}

score = (x, y) ->
  r_squared = x^2 + y^2
  return r.score for r in *board.rings when r_squared <= r.radius
  0

{ :score }
