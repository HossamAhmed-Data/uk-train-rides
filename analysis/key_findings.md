# Key findings

Every figure below is computed from `railway.csv` (31,653 tickets, journeys 1 January to 30 April 2024). The delay-reason spellings are merged here (Weather and Weather Conditions, Staffing and Staff Shortage, the two Signal Failure spellings); the Power BI model keeps them separate, which is listed in the README under known limitations.

## Headline

| Metric | Value |
|---|---|
| Tickets | 31,653 |
| Revenue | £741,921 |
| Average ticket price | £23.44 |
| On Time | 27,481 (86.82%) |
| Delayed | 2,292 (7.24%) |
| Cancelled | 1,880 (5.94%) |
| Average delay when delayed | 42.21 minutes (median 37) |
| Refund requests | 1,118 (£38,702, 5.2% of revenue) |

## Revenue by month

| Month | Tickets | Revenue |
|---|---|---|
| January 2024 | 8,111 | £199,618 |
| February 2024 | 7,644 | £159,374 |
| March 2024 | 8,117 | £195,147 |
| April 2024 | 7,781 | £187,782 |

## Revenue by departure station

| Station | Tickets | Revenue | Share of revenue | On-time rate |
|---|---|---|---|---|
| London Kings Cross | 4,229 | £199,650 | 26.9% | 92.0% |
| Liverpool Lime Street | 4,561 | £135,274 | 18.2% | 75.1% |
| London Euston | 4,954 | £112,045 | 15.1% | 89.6% |
| London Paddington | 4,500 | £83,842 | 11.3% | 90.6% |
| Manchester Piccadilly | 5,650 | £75,314 | 10.2% | 82.5% |
| London St Pancras | 3,891 | £62,957 | 8.5% | 92.5% |
| Birmingham New Street | 2,136 | £38,116 | 5.1% | 87.5% |
| York | 927 | £19,546 | 2.6% | 87.6% |
| Reading | 594 | £10,127 | 1.4% | 95.1% |
| Oxford | 144 | £2,859 | 0.4% | 85.4% |
| Edinburgh Waverley | 51 | £2,093 | 0.3% | 0.0% |
| Bristol Temple Meads | 16 | £98 | 0.0% | 100.0% |

## Ticket class, type, channel and payment

| Cut | Tickets | Revenue | Average price |
|---|---|---|---|
| Ticket Class: Standard | 28,595 | £592,522 | £20.72 |
| Ticket Class: First Class | 3,058 | £149,399 | £48.86 |
| Ticket Type: Advance | 17,561 | £309,274 | £17.61 |
| Ticket Type: Off-Peak | 8,752 | £223,338 | £25.52 |
| Ticket Type: Anytime | 5,340 | £209,309 | £39.20 |
| Purchase Type: Online | 18,521 | £382,754 | £20.67 |
| Purchase Type: Station | 13,132 | £359,167 | £27.35 |
| Payment Method: Credit Card | 19,136 | £469,511 | £24.54 |
| Payment Method: Contactless | 10,834 | £219,444 | £20.26 |
| Payment Method: Debit Card | 1,683 | £52,966 | £31.47 |

## Delay causes (delayed journeys)

| Cause | Delayed journeys | Share of delays |
|---|---|---|
| Weather | 927 | 40.4% |
| Technical Issue | 472 | 20.6% |
| Staffing | 355 | 15.5% |
| Signal Failure | 242 | 10.6% |
| Signal failure | 209 | 9.1% |
| Traffic | 87 | 3.8% |

## Cancellation causes (cancelled journeys)

| Cause | Cancelled journeys |
|---|---|
| Staffing | 454 |
| Weather | 445 |
| Signal Failure | 281 |
| Signal failure | 238 |
| Technical Issue | 235 |
| Traffic | 227 |

## Delay by departure station

| Station | Tickets | Delayed | Cancelled | Disrupted share |
|---|---|---|---|---|
| Liverpool Lime Street | 4,561 | 900 | 234 | 24.9% |
| Manchester Piccadilly | 5,650 | 672 | 315 | 17.5% |
| London Euston | 4,954 | 259 | 256 | 10.4% |
| Birmingham New Street | 2,136 | 140 | 128 | 12.5% |
| London Kings Cross | 4,229 | 131 | 208 | 8.0% |
| London Paddington | 4,500 | 66 | 357 | 9.4% |
| York | 927 | 58 | 57 | 12.4% |
| Edinburgh Waverley | 51 | 51 | 0 | 100.0% |
| Oxford | 144 | 15 | 6 | 14.6% |
| Bristol Temple Meads | 16 | 0 | 0 | 0.0% |
| London St Pancras | 3,891 | 0 | 290 | 7.5% |
| Reading | 594 | 0 | 29 | 4.9% |

Those two stations hold 1,572 of the 2,292 delayed journeys (68.6%), from 32.3% of the tickets.

## Worst routes (at least 200 tickets)

| Route | Tickets | Delayed | Cancelled | Disrupted share |
|---|---|---|---|---|
| Liverpool Lime Street to London Euston | 1,097 | 780 | 99 | 80.1% |
| Manchester Piccadilly to London Euston | 345 | 240 | 3 | 70.4% |
| Birmingham New Street to Manchester Piccadilly | 224 | 96 | 18 | 50.9% |
| York to Doncaster | 211 | 27 | 11 | 18.0% |
| Manchester Piccadilly to Liverpool Lime Street | 4,628 | 354 | 290 | 13.9% |
| London Paddington to Oxford | 485 | 0 | 63 | 13.0% |

## Refunds

| Journey status | Refund requests | Value |
|---|---|---|
| Cancelled | 572 | £12,537 |
| Delayed | 546 | £26,165 |

Every refund request sits on a delayed or cancelled journey. There are none on on-time journeys.

## Demand by hour of departure

| Departure hour | Tickets |
|---|---|
| 18:00 | 3,113 |
| 06:00 | 3,112 |
| 17:00 | 2,888 |
| 07:00 | 2,795 |
| 16:00 | 2,301 |
| 08:00 | 2,179 |

## May 2024 forecast

A one-month forecast is in `data/forecast_may_2024.csv`, rebuilt from `railway.csv` by `data/forecast_may_2024.py`. Method and assumptions: `data/forecast_may_2024_method.md`. The Power BI report does not contain a forecast table or measure; the forecast is a separate output.
