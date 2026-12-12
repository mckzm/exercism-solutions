raindrops = { {3, 'Pling'}, {5, 'Plang'}, {7, 'Plong'}}

return (num) ->
  sounds = table.concat [v for {k, v} in *raindrops when num % k == 0]
  sounds ~= '' and sounds or tostring num

