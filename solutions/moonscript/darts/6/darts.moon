class Ring
  new: (@radius=0, @score=0) =>

class Board
  new: (pairs={}) =>
    @rings = [Ring r[1], r[2] for r in *pairs]

  score: (r_squared) =>
    return r.score for r in *@rings when r_squared <= r.radius
    0

board = Board {{1, 10}, {25, 5}, {100, 1}}

score = (x, y) ->
  r_squared = x^2 + y^2
  board\score(r_squared)

{ :score }
