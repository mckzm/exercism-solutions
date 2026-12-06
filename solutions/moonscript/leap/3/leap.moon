divisible_by = (n, m) ->
  n % m == 0

leap_year = (year) ->
  divisible_by(year, 4) and (not divisible_by(year, 100) or divisible_by(year, 400))

return leap_year
