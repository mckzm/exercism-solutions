local TwoFer = {}

function TwoFer.two_fer(name)
  if name == nil or name == '' then name = 'you' end
  return 'One for ' .. name .. ', one for me.'
end

return TwoFer
