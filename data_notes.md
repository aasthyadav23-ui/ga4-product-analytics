# Data Notes

Running notes on what I found while exploring the data. Updated as I go.

## Dataset
- Source: bigquery-public-data.ga4_obfuscated_sample_ecommerce
- Period: 2020-11-01 to 2021-01-31 (92 days)
- Total events: 4,295,584
- Total users: 270,154

## Event counts (unique users)
- page_view 269,792 | session_start 267,116 | first_visit 257,314
- view_item 61,252 | add_to_cart 12,545 | begin_checkout 9,715
- add_shipping_info 9,714 | add_payment_info 5,751 | purchase 4,419
- view_item_list has only 71 events, so it is excluded from the funnel

## Funnel (unique users, steps in order)
| Step | Users | % of previous step | % of all viewers |
|---|---|---|---|
| view_item | 61,252 | n/a | 100% |
| add_to_cart | 12,536 | 20.5% | 20.5% |
| begin_checkout | 4,729 | 37.7% | 7.7% |
| purchase | 2,637 | 55.8% | 4.3% |

- Counting users without checking order gave 9,715 at begin_checkout.
  Checking order cut it to 4,729.
- Biggest drop: view_item to add_to_cart (79.5% leave).
- Without order check, only 59% of users move from add_shipping_info
  (9,714) to add_payment_info (5,751). This is a hypothesis to test,
  not a proven cause.

## Devices (users)
- desktop 158,917 | mobile 109,195 | tablet 6,250
- Sum (274,362) is higher than total users (270,154): some users used
  more than one device and were counted in each group.
- Tablet is too small to compare, so I compare desktop vs mobile only.
- In the device funnel each user is assigned the device of their first event.

## Purchase data quality
- 5,692 purchase events, but only 4,451 distinct real order IDs
- 906 events (16%) have no real transaction ID ((not set) 883, null 23)
- About 335 duplicate events (example: order 119233 appears 4 times)
- The funnel counts users, so duplicates do not change funnel numbers.
  They would affect order counts and revenue.

## Open questions
- 4,419 users have a purchase event, but only 2,637 pass the ordered funnel.
  Why? Possible reasons: missing view_item or begin_checkout events,
  or events recorded in a different order. To investigate.

## Limitations
- Only 3 months of data, so long-term retention cannot be measured.
- Data is obfuscated, a sample of the real store.
- Traffic source is the user's first source, not per session.
