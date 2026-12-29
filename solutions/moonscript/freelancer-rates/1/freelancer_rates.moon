-- Define the four freelancer rate functions below and export them
-- in the module table returned at the bottom of this file.

-- 1. daily_rate (takes hourly_rate)
daily_rate = (hourly_rate) -> 8 * hourly_rate

-- 2. apply_discount (takes before_discount, discount)
apply_discount = (before_discount, discount) ->
  before_discount * (1 - discount * 0.01)

-- 3. monthly_rate (takes hourly_rate, discount)
monthly_rate = (hourly_rate, discount) ->
  discounted_daily_rate = apply_discount(daily_rate(hourly_rate), discount)
  math.ceil 22 * discounted_daily_rate

-- 4. days_in_budget (takes budget, hourly_rate, discount)
days_in_budget = (budget, hourly_rate, discount) ->
  discounted_daily_rate = apply_discount(daily_rate(hourly_rate), discount)
  math.floor budget / discounted_daily_rate

{:daily_rate, :apply_discount, :monthly_rate, :days_in_budget}
