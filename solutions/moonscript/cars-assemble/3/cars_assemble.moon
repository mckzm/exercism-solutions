BASE_PRODUCTION_RATE = 221

production_rate_per_hour = (speed) ->
  success_rate = switch speed
    when 1, 2, 3, 4 then 1.0
    when 5, 6, 7, 8 then 0.9
    when 9, 10 then 0.77
    else 0.0

  success_rate * speed * BASE_PRODUCTION_RATE

working_items_per_minute = (speed) -> 
  math.floor production_rate_per_hour(speed) / 60

speed_band = (speed) ->
  switch speed
    when 0 then 'idle'
    when 1, 2, 3, 4 then 'low'
    when 5, 6, 7, 8 then 'medium'
    when 9, 10 then 'high'
    else 'unknown'

{
  :production_rate_per_hour
  :working_items_per_minute
  :speed_band
}
