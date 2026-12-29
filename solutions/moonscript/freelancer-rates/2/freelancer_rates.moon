HOURS_PER_DAY = 8
DAYS_PER_MONTH = 22

daily_rate = (hourly_rate) -> HOURS_PER_DAY * hourly_rate

apply_discount = (before_discount, discount) ->
  before_discount * (1 - discount * 0.01)

monthly_rate = (hourly_rate, discount) ->
  discounted_daily_rate = apply_discount(daily_rate(hourly_rate), discount)
  math.ceil DAYS_PER_MONTH * discounted_daily_rate

days_in_budget = (budget, hourly_rate, discount) ->
  discounted_daily_rate = apply_discount(daily_rate(hourly_rate), discount)
  math.floor budget / discounted_daily_rate

{
  :daily_rate
  :apply_discount
  :monthly_rate
  :days_in_budget
}
