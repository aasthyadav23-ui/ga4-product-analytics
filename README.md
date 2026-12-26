# GA4 E-Commerce Product Analytics

Funnel, retention and conversion analysis on 270K users of Google Merchandise Store GA4 data using BigQuery SQL, Python and Power BI.

**Key finding:** Only 4.3% of users who viewed a product completed a purchase.
The biggest drop was between viewing an item and adding it to the cart (79.5% left).

## Data
Google Merchandise Store GA4 sample (BigQuery public dataset),
1 Nov 2020 to 31 Jan 2021, 270,154 users, 4.3M events.

## Questions
1. Where do users drop off between viewing a product and buying?
2. Do users come back (weekly retention)?
3. Does mobile convert differently from desktop?

## 1. Funnel (unique users, steps in order)

| Step | Users | % of previous step | % of all viewers |
|---|---|---|---|
| view_item | 61,252 | n/a | 100% |
| add_to_cart | 12,536 | 20.5% | 20.5% |
| begin_checkout | 4,729 | 37.7% | 7.7% |
| purchase | 2,637 | 55.8% | 4.3% |

Note: counting users without checking the order of steps gave 9,715 users at
begin_checkout. Checking order cut it to 4,729.

## 2. Retention
![Retention heatmap](images/retention_heatmap.png)

Most new users do not come back: pooled week-1 retention is **3.8%**
(2.4% to 6.2% depending on the cohort), and by week 4 it is around 1% or lower.
Cohorts from mid-December had the lowest week-1 retention and it recovered
in January. The reason is not known from this data.

## 3. Mobile vs desktop

| Device | Viewed | Purchased | View to purchase |
|---|---|---|---|
| desktop | 35,697 | 1,494 | 4.19% |
| mobile | 24,160 | 1,084 | 4.49% |

Chi-square test: chi2 = 3.18, p = 0.0746. The difference is not significant at
the 0.05 level, so it could be chance. This is not a true A/B test: users
chose their own device, they were not randomly assigned.

## Progress
- [x] Data exploration (sql/01 to 04)
- [x] Ordered funnel (sql/05)
- [x] Purchase data quality check (sql/06)
- [x] Funnel by device (sql/07)
- [x] Retention cohorts (sql/08, retention_cohorts.ipynb)
- [x] Significance test (device_significance.ipynb)
- [ ] Funnel by traffic source
- [ ] Dashboard and recommendations

More details and data problems found: see [data_notes.md](data_notes.md).
