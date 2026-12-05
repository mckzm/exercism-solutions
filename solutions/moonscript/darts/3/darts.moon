class Ring
  new: (@radius=0, @score=0) =>

class Board
  new: (pairs={}) =>
    @rings = [Ring r[1], r[2], r[3] for r in *pairs]

board = Board {{1, 10}, {25, 5}, {100, 1}}

score = (x, y) ->
  r_squared = (x * x) + (y * y)

  for r in *board.rings
    return r.score if r_squared <= r.radius
 
  return 0

{ :score }
