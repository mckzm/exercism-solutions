-- Define the four lasagna helper functions below and export them
-- in the module table returned at the bottom of this file.

-- 1. expected_minutes_in_oven (takes no arguments)
expected_minutes_in_oven = -> 40

-- 2. remaining_minutes_in_oven (takes actual_minutes_in_oven)
remaining_minutes_in_oven = (actual_minutes_in_oven) ->
  expected_minutes_in_oven! - actual_minutes_in_oven

-- 3. preparation_time_in_minutes (takes number_of_layers)
preparation_time_in_minutes = (number_of_layers) -> 2 * number_of_layers

-- 4. elapsed_time_in_minutes (takes number_of_layers, actual_minutes_in_oven)
elapsed_time_in_minutes = (number_of_layers, actual_minutes_in_oven) ->
  preparation_time_in_minutes(number_of_layers) + actual_minutes_in_oven

{
  :expected_minutes_in_oven
  :remaining_minutes_in_oven
  :preparation_time_in_minutes
  :elapsed_time_in_minutes
}
