"""Rebuild data/forecast_may_2024.csv from railway.csv (stdlib only).

Method (same as the project proposal, section 5):
  * average rides per weekday over journeys 1 Jan - 30 Apr 2024, leaving out
    the 1st and 2nd of each month because those days sell far fewer tickets;
  * 1 May and 2 May are forecast from the mean of the 1st (and 2nd) of
    January, February, March and April;
  * the Standard / First Class split follows the observed mix of the whole
    dataset;
  * revenue = forecast rides x mean ticket price for the class.
Run from the repository root:  python3 data/forecast_may_2024.py
"""
import csv, collections, datetime, statistics

rows = list(csv.DictReader(open('railway.csv', encoding='utf-8-sig')))
CLASSES = ['Standard', 'First Class']

per_day = collections.Counter()
per_day_class = collections.defaultdict(collections.Counter)
price_sum, price_n = collections.Counter(), collections.Counter()
for r in rows:
    day = datetime.date.fromisoformat(r['Date of Journey'].strip())
    cls = r['Ticket Class'].strip()
    per_day[day] += 1
    per_day_class[day][cls] += 1
    price_sum[cls] += float(r['Price'])
    price_n[cls] += 1

days = sorted(per_day)
avg_price = {c: price_sum[c] / price_n[c] for c in CLASSES}
share = {c: price_n[c] / len(rows) for c in CLASSES}

weekday_avg = collections.defaultdict(list)
for day in days:
    if day.day in (1, 2):
        continue
    weekday_avg[day.weekday()].append(per_day[day])
weekday_avg = {k: statistics.mean(v) for k, v in weekday_avg.items()}

low_months = [1, 2, 3, 4]
low_1 = statistics.mean([per_day[datetime.date(2024, m, 1)] for m in low_months])
low_2 = statistics.mean([per_day[datetime.date(2024, m, 2)] for m in low_months])

with open('data/forecast_may_2024.csv', 'w', newline='') as f:
    out = csv.writer(f)
    out.writerow(['date', 'weekday', 'predicted_rides', 'standard_rides',
                  'first_class_rides', 'expected_revenue_gbp'])
    for day in (datetime.date(2024, 5, d) for d in range(1, 32)):
        rides = low_1 if day.day == 1 else low_2 if day.day == 2 else weekday_avg[day.weekday()]
        rides = round(rides)
        standard = round(rides * share['Standard'])
        first = rides - standard
        revenue = standard * avg_price['Standard'] + first * avg_price['First Class']
        out.writerow([day.isoformat(), day.strftime('%a'), rides, standard, first, '%.2f' % revenue])
