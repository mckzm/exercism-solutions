score = (x, y) ->
  r_squared = (x * x) + (y * y)

  if r_squared <= 1 then return 10
  if r_squared <= 25 then return 5
  if r_squared <= 100 then return 1
  return 0

{ :score }
