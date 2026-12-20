# Sales Performance MIS (Power BI)

One-page Power BI dashboard for a sales head: how sales, profit, orders and on-time delivery moved against the previous month, and where to look first.

![Dashboard](images/dashboard.png)

## Problem
Sales numbers sit in a flat order-line file. Managers need one page that answers: are we up or down vs last month, is margin holding, are orders arriving on time, and which category or shipping mode needs attention. It also has to be safe to read when the source data has problems.

## Solution
A single-page report on 178,396 order lines (63,629 orders, Jan 2015 – Dec 2017).
- **Opens on all data.** Pick one Report Month to compare that month with the previous month. The change line shows % for amounts and percentage points for margin, discount and on-time.
- **Slicers:** Report month, Shipping Mode, Category, Segment.
- **7 KPIs:** Sales, Profit, Margin %, Orders, Avg Order Value, Discount %, On-Time %.
- **Charts:** monthly sales with prior-year line, top 10 categories, margin and on-time trend, on-time % by shipping mode, bottom 5 products by profit.

## What the data shows (full period)
- Jan–Sep sales are flat: $9.20M (2015), $9.17M (2016), $9.60M (2017).
- Margin about 10.8%; discounts 10.1% of sales.
- Fishing is 19% of sales; the top 3 categories make up 42%.
- Only 43% of order lines arrive on time. First Class is 0% (late on every line), Second Class 20%, Same Day 52%, Standard 60%.

## Data quality notes
- **Structural break from 3 Oct 2017.** Before it, an order has about 3 lines and about 170 lines a day. From it, every order has 1 line and exactly 68–69 orders a day, and monthly sales fall while order counts stay level. The cause is not documented in the source. Oct–Dec 2017 is kept, flagged amber on the chart, and a warning shows when a selected period reaches it. Jan 2018 is excluded so 2015–2017 are full years.
- **Market and Order Region change by year** (for example USCA has $5.04M in 2016 and $0.02M in 2017). Geography is therefore left out of period comparisons.
- **Cancelled order lines** are excluded from on-time %.

## Method
- **Power Query:** keep 21 columns, set types (en-US dates), add `DaysLate` and `DeliveryResult` (On Time / Late / Cancelled), filter to orders up to 31 Dec 2017. Customer names, emails and addresses are not loaded. See `queries/Orders.m`.
- **Model:** `Orders` → `DimDate` (calendar), plus disconnected `Report Month` and `Period Type` tables.
- **DAX:** comparison windows via `SELECTEDVALUE`, `EOMONTH`/`EDATE` and `CALCULATE` with `REMOVEFILTERS`. See `dax/measures.dax`.

## KPI definitions
| KPI | Definition |
|---|---|
| Sales / Profit | Sum of `Sales` / `Order Profit Per Order` |
| Margin % | Profit ÷ Sales |
| Orders | Distinct `Order Id` |
| Avg Order Value | Sales ÷ Orders |
| Discount % | Item discount ÷ Sales |
| On-Time % | Order lines delivered on or before the scheduled days ÷ non-cancelled lines |

## Files
- `Sales_Performance_MIS.pbix`: the report
- `queries/Orders.m`: Power Query steps
- `dax/measures.dax`: measures

## Data
DataCo Smart Supply Chain for Big Data Analysis (Mendeley Data, CC BY 4.0), also on Kaggle. The source CSV is not included; download it and point the `Raw_DataCo` query at it.

Built by Shayantan Mitra
