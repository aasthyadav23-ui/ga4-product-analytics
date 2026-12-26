-- Sahi order mein funnel: view -> cart -> checkout -> purchase
WITH u AS (
  SELECT user_pseudo_id,
    MIN(IF(event_name='view_item', event_timestamp, NULL)) AS v,
    MIN(IF(event_name='add_to_cart', event_timestamp, NULL)) AS c,
    MIN(IF(event_name='begin_checkout', event_timestamp, NULL)) AS b,
    MIN(IF(event_name='purchase', event_timestamp, NULL)) AS p
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT
  COUNTIF(v IS NOT NULL) AS viewed,
  COUNTIF(c >= v) AS carted,
  COUNTIF(c >= v AND b >= c) AS checkout,
  COUNTIF(c >= v AND b >= c AND p >= b) AS purchased
FROM u;
