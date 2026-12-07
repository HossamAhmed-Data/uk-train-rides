# May 2024 forecast: method and totals

`data/forecast_may_2024.csv` is a daily forecast for May 2024: one row per day with the date, weekday, predicted rides, the Standard / First Class split of those rides, and the expected revenue.

## Where it comes from
Built from `railway.csv` (31,653 tickets, journeys 1 Jan to 30 Apr 2024) by `data/forecast_may_2024.py`. Run `python3 data/forecast_may_2024.py` from the repository root to rebuild the CSV; the output is deterministic and the committed file is exactly what that script produces.

## Method
1. Average rides per weekday over 1 Jan to 30 Apr 2024, leaving out the 1st and 2nd of each month. Those days sell far fewer tickets (66, 73 and 63 on 1 Jan, 1 Mar and 1 Apr) and would drag every weekday average down.
2. 1 and 2 May use the mean of the 1st and 2nd of January, February, March and April instead.
3. The Standard / First Class split follows the mix of the whole dataset: 90.34% Standard, 9.66% First Class.
4. Revenue = forecast rides x the mean ticket price of the class (Standard £20.72, First Class £48.86).
5. Rides are rounded to whole numbers per day and the class split is rounded to match, so the daily rows add up to the monthly totals.

## Back-test
The same method trained on January to March predicts April within 1.05% on the month total: 7,863 predicted against 7,781 actual. Mean absolute error is 19.2 rides a day, against 26.1 for a flat daily average.

## Totals for May 2024
- 8,112 rides, 261.7 a day
- 7,324 Standard rides and 788 First Class rides
- £190,260 expected revenue: about £6,305 on a normal day, £2,845 on 1 May and £4,319 on 2 May

## Limits
Only four months of history, so yearly seasonality cannot be learned and May bank holidays, weather and strikes are not in the model. Revenue is gross ticket price; refunds are not netted out.
