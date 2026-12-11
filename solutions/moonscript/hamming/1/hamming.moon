distance = (strand1, strand2) ->
  error('strands must be of equal length') if #strand1 ~= #strand2

  hamming = 0
  for i = 1, #strand1
    hamming += 1 if  strand1\byte(i) ~= strand2\byte(i)
  
  hamming

{ :distance }
