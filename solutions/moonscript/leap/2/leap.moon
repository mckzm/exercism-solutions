div_by = (n, m) ->
  n % m == 0

leap_year = (year) ->
  div_by(year, 4) and (not div_by(year, 100) or div_by(year, 400))

return leap_year
