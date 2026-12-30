-- Define the four poetry club door policy functions below and export them
-- in the module table returned at the bottom of this file.

-- 1. front_door_response (takes line)
front_door_response = (line) -> line\sub 1, 1

-- 2. front_door_password (takes word)
front_door_password = (word) -> word\sub(1, 1)\upper! .. word\sub(2)\lower!

-- 3. back_door_response (takes line)
back_door_response = (line) -> line\sub -1

-- 4. back_door_password (takes word)
back_door_password = (word) -> front_door_password(word) .. ', please'

{
  :front_door_response
  :front_door_password
  :back_door_response
  :back_door_password
}
