raindrops = (num) ->
  sounds = ''
  sounds ..= "Pling" if num % 3 == 0
  sounds ..= "Plang" if num % 5 == 0
  sounds ..= "Plong" if num % 7 == 0
  
  if sounds == '' "#{num}" else sounds

raindrops
