-- Define the three Cars, Assemble! functions below and export them
-- in the module table returned at the bottom of this file.

BASE_PRODUCTION_RATE = 221

-- 1. production_rate_per_hour (takes speed)
production_rate_per_hour = (speed) ->
  switch speed
    when 1, 2, 3, 4
      speed * BASE_PRODUCTION_RATE * 1.0
    when 5, 6, 7, 8
      speed * BASE_PRODUCTION_RATE * 0.9
    when 9, 10
      speed * BASE_PRODUCTION_RATE * 0.77
    else
      0.0

-- 2. working_items_per_minute (takes speed)
working_items_per_minute = (speed) -> 
  math.floor(production_rate_per_hour(speed) / 60)

-- 3. speed_band (takes speed)
speed_band = (speed) ->
  switch speed
    when 0
      'idle'
    when 1, 2, 3, 4
      'low'
    when 5, 6, 7, 8
      'medium'
    when 9, 10
      'high'
    else
      'unknown'

{
  :production_rate_per_hour
  :working_items_per_minute
  :speed_band
}
