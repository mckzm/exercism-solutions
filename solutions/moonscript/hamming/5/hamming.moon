distance = (strand1, strand2) ->
  assert(#strand1 == #strand2, 'strands must be of equal length')
  #[i for i = 1, #strand1 when strand1\byte(i) ~= strand2\byte(i)]

{ :distance }
