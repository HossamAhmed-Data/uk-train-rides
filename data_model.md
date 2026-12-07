# Data model and measures

`UK_Train_Rides.pbix` uses a star schema: one fact table of ticket transactions and ten dimension tables, all many-to-one to the fact table in a single direction. The dimension queries are built in Power Query. The same schema is enforced as a relational model in SQL Server by `sql/01_star_schema_constraints.sql`.

## Tables

| Table | Type | Contains |
|---|---|---|
| `Fact` | Fact, 31,653 rows | Price, purchase and journey dates and times, actual arrival time, Transaction ID, and 10 dimension keys |
| `Dim Departure Station` | Dimension, 12 rows | Departure Station Name + key |
| `Dim Arrival Station` | Dimension, 12 rows | Arrival Station Name + key |
| `Dim PurchaseType` | Dimension, 2 rows | Online, Station |
| `Dim Payment Method` | Dimension, 3 rows | Contactless, Credit Card, Debit Card |
| `Dim Railcard` | Dimension, 4 rows | None, Adult, Disabled, Senior |
| `Dim Ticket Class` | Dimension, 2 rows | Standard, First Class |
| `Dim Ticket Type` | Dimension, 3 rows | Advance, Off-Peak, Anytime |
| `Dim Journey Status` | Dimension, 3 rows | On Time, Delayed, Cancelled |
| `Dim Delay Reason` | Dimension, 9 rows | Weather, Weather Conditions, Technical Issue, Signal Failure (two spellings), Staffing, Staff Shortage, Traffic, No Disruption |
| `Dim Refund` | Dimension, 2 rows | Refund Request Yes / No |
| `Dim Date Journey` | DAX calendar, 731 days | 2023-01-01 to 2024-12-31: Date, Year, Month, Month Name, Quarter |
| `Dim Date Purchase` | DAX calendar, 122 days | 2023-12-01 to 2024-03-31: Date, Year, Month, Month Name, Quarter |
| `Dim date` | DAX date table, 128 dates | 2023-12-08 to 2024-04-30: Date, Year. Related to `Fact` on `Date of Journey`; the Year slicers use it |
| `Measures (2)` | Measures only | Holds the 15 DAX measures, no data |

## Relationships

Eleven relationships, all many-to-one from `Fact`, single direction, active: the eight value dimensions, `Dim Departure Station`, `Dim Arrival Station`, and `Dim date` on `Fact[Date of Journey]` = `Dim date[Date]`.

`Dim Date Journey` and `Dim Date Purchase` have no relationship to `Fact`, so they filter nothing. The four Year slicers are bound to `Dim date`.

```
Dim Departure Station --+
Dim Arrival Station ----+
Dim PurchaseType -------+
Dim Payment Method -----+
Dim Railcard -----------+----> Fact (1 row per ticket)
Dim Ticket Class -------+
Dim Ticket Type --------+
Dim Journey Status -----+
Dim Delay Reason -------+
Dim Refund -------------+
Dim date ---------------+  on Fact[Date of Journey]
```

## DAX measures (table `Measures (2)`)

| Measure | What it does |
|---|---|
| Total Revenue | SUM of `Fact[Price]` |
| Total Revenue All | Total revenue of the whole dataset, with `ALL(Fact)` |
| Total Tickets | COUNTROWS of `Fact` in the current filter |
| Total Trips | COUNTROWS of `Fact` in the current filter |
| AVG Ticket price | AVERAGE of `Fact[Price]` |
| On-Time Trips | trips with status On Time |
| Delay Trips | trips with status Delayed |
| Cancelled Trips | trips with status Cancelled |
| On-Time Rate % | DIVIDE(on-time trips, total tickets) |
| Delay Rate | DIVIDE(delay trips, total tickets) |
| Delay Reason Share % | each cause over all delay trips, with `ALL` on `Dim Delay Reason` so the denominator stays the full set |
| Avg Delay Minutes | average of `Actual Arrival Time` minus `Arrival Time` in minutes, over delayed trips that have an actual arrival time |
| Revenue Lost to Delay | revenue of delayed trips. Cancelled trips are not included |
| Delay Target Gap | delay rate minus 0.05, the 5% delay target |
| Revenue by journe Date | refers to a table, `Role Playing Dim`, that is not in the model, so it does not evaluate |

## Data preparation

Cleaning happens in Power Query inside the pbix. There are no notebooks.

1. `railway.csv` loaded, headers promoted, column types set (text, date, time, whole number for price).
2. Blank `Reason for Delay` (27,481 on-time journeys) labelled `No Disruption`.
3. Eight value dimension queries built: pick the column, remove duplicates, add an index key. One station query staged and copied for departure and arrival.
4. Each dimension merged back into the `Fact` query by value. The fact keeps the keys and drops the text columns.

## SQL Server schema

`sql/01_star_schema_constraints.sql` builds the same star schema as a relational model in SQL Server (database `railway`, T-SQL). It drops any foreign keys already on `Fact`, casts the key columns to INT and the two date columns to DATE, adds a primary key to each of the twelve dimension tables, then creates the twelve foreign keys from `Fact`. There the two calendar tables are real tables with a DATE key rather than DAX tables, and `Dim date` (the table the Year slicers use) is not part of the script. The script builds the model only. The analysis runs in Power BI.
