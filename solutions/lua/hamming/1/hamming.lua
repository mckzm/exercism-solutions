local Hamming = {}

function Hamming.compute(a, b)
  if #a ~= #b then error("strands must be of equal length") end

  local distance = 0
  for i = 1, #a do
    local ch_a = a:sub(i, i)
    local ch_b = b:sub(i, i)
    if ch_a ~= ch_b then distance = distance + 1 end
  end

  return distance
end

return Hamming
