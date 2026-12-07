# UK Train Rides: railway ticket sales and punctuality (Power BI)

An end-to-end analytics project on 31,653 UK railway ticket transactions, journeys from 1 January to 30 April 2024: cleaning in Power Query, a star-schema model with DAX measures, and a five-page Power BI dashboard.

Built as the DEPI Data Analysis graduation project. Team: Mohamed Hassan Elsayed Elazab (leader), Mohamed Ali, Hosam Ahmed.

My part: the data cleaning, the star-schema model and its relationships, the DAX measures, and the dashboard pages with their filters.

## The numbers

| Metric | Value |
|---|---|
| Tickets | 31,653 |
| Revenue | £741,921 |
| Average ticket price | £23.44 |
| On time | 86.8% (27,481) |
| Delayed | 7.24% (2,292) |
| Cancelled | 5.94% (1,880) |
| Average delay when delayed | 42.2 minutes |
| Refund requests | 1,118 (£38,702, 5.2% of revenue) |

## What the data says

- **Weather is the biggest delay cause**: 927 of the 2,292 delays (40.4%). Technical issue 20.6%, signal failure 19.7%, staffing 15.5%, traffic 3.8%.
- **Two stations carry most of the delay**: Liverpool Lime Street (900 delayed trips) and Manchester Piccadilly (672) hold 69% of all delayed journeys, from 32% of the tickets.
- **One route is the problem**: Liverpool Lime Street to London Euston, where 80.1% of its 1,097 tickets were delayed or cancelled.
- **First class pays**: 9.7% of the tickets, 20.1% of the revenue, at £48.86 average against £20.72 for standard.
- **London Kings Cross is the revenue centre**: £199,650, 26.9% of the total.
- **Refunds track disruption exactly**: every one of the 1,118 refund requests sits on a delayed (546) or cancelled (572) journey. None on an on-time journey.
- **Demand peaks at 18:00 and 06:00**, about 3,110 tickets each.

Full tables by month, station, route, class and cause: [analysis/key_findings.md](analysis/key_findings.md).

## The dashboard

Five pages in `UK_Train_Rides.pbix`:

| Page | What it answers |
|---|---|
| Home | The headline numbers: tickets, revenue, average price, on-time rate |
| Executive Overview | Revenue and demand by class and station |
| Operations Analytics | On time, delayed and cancelled, and why |
| Station Insights | Revenue and punctuality by station and route |
| Delay Solutions | Delay rate by station, cause and class, revenue lost to delay, and the gap to a 5% target |

Slicers on year, ticket class, purchase type, journey status and station filter the pages.

## Screenshots

| Home | Executive Overview |
|---|---|
| ![Home](screenshots/01-home.png) | ![Executive Overview](screenshots/02-executive-overview.png) |

| Operations Analytics | Station Insights |
|---|---|
| ![Operations Analytics](screenshots/03-operations-analytics.png) | ![Station Insights](screenshots/04-station-insights.png) |

| Delay Solutions | |
|---|---|
| ![Delay Solutions](screenshots/05-delay-solutions.png) | |

The report file itself is in the repository and opens in Power BI Desktop.

## The model

Star schema: one fact table (31,653 rows, one per ticket) and ten dimensions, eight value dimensions plus departure station and arrival station, all many-to-one to the fact table in a single direction. A DAX date table on the journey date carries the year slicers. Tables, relationships and the full measure list: [data_model.md](data_model.md).

## How the DAX works

Measures are computed from the data instead of stored as columns, so they follow every slicer:

| Measure | How it works |
|---|---|
| Total Revenue | SUM of the price column |
| Total Tickets | COUNTROWS of the fact table |
| On-Time Rate % | DIVIDE(on-time trips, total tickets) |
| Delay Rate | DIVIDE(delayed trips, total tickets) |
| Avg Delay Minutes | average of actual arrival minus scheduled arrival, in minutes, over delayed journeys |
| Revenue Lost to Delay | CALCULATE over the revenue of delayed journeys |
| Delay Reason Share % | each cause over all delays, with ALL() on the reason dimension so the denominator does not collapse when one cause is selected |
| Delay Target Gap | delay rate minus the 5% target |

DIVIDE is used for every ratio so a zero denominator returns blank instead of an error, and CALCULATE changes the filter context wherever a measure needs a condition.

## Cleaning, in Power Query inside the .pbix

1. `railway.csv` loaded: 18 columns, 31,653 rows, no duplicate transaction IDs, headers promoted and types set (date, time, whole number for price).
2. Blank `Reason for Delay` filled with "No Disruption" for the 27,481 on-time journeys, since an on-time journey has no cause.
3. Eight value dimensions built (pick the column, remove duplicates, add an index key). The station query is staged once and copied for departure and arrival, which gives ten dimensions.
4. Dimensions merged back into the fact query by value. The fact keeps the keys and drops the text columns.
5. The same schema is enforced in SQL Server by `sql/01_star_schema_constraints.sql`: primary keys on the dimension tables and twelve foreign keys from the fact table.

## Known limitations

- The arrival station dimension holds the 12 departure stations, but the data has 32 arrival stations. 3,286 tickets (10.4%) arrive somewhere without a dimension row, so arrival-station visuals undercount them.
- The eight delay-reason spellings are not merged in the model (Weather and Weather Conditions, Staffing and Staff Shortage, Signal Failure written two ways), so the reason dimension has 9 values instead of 6. The figures in this README and in `analysis/` merge them.
- `Dim Date Journey` and `Dim Date Purchase` are not related to the fact table. The year slicers read the related `Dim date` instead.
- One measure, `Revenue by journe Date`, points at a table that is not in the model and cannot evaluate.
- The visuals show amounts with a dollar sign because the measures carry no currency format and Power BI falls back to the report locale. The data is in pounds.
- The report reads `railway.csv` from a local path, so the data source has to be re-pointed after download.

## Open it

1. Download `UK_Train_Rides.pbix` and `railway.csv`.
2. Open the .pbix in Power BI Desktop.
3. Transform data > Data source settings, point the `railway.csv` source at where you saved it, then refresh.

## Files

```
README.md                            this file
UK_Train_Rides.pbix                  the report: Power Query, model, DAX, 5 pages
railway.csv                          raw dataset
data_model.md                        tables, relationships and the measure list
analysis/key_findings.md             the analysis behind the numbers above
sql/01_star_schema_constraints.sql   star schema in SQL Server
data/forecast_may_2024.*             May 2024 forecast and its method
screenshots/                         the five dashboard pages
UK_Train_Rides_Docs.pdf              project documentation
UK_Train_Rides_Presentation.pptx     final presentation
UK_Train_Rides_Infographic.png       project infographic
```
