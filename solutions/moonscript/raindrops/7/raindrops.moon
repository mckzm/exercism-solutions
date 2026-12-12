raindrops = (num) ->
  sounds = ''
  sounds = 'Pling' if num % 3 == 0
  sounds ..= 'Plang' if num % 5 == 0
  sounds ..= 'Plong' if num % 7 == 0
  sounds != '' and sounds or tostring num

raindrops
