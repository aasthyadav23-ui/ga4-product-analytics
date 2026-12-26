SELECT
  COUNT(*) AS purchase_events,
  COUNT(DISTINCT IF(ecommerce.transaction_id NOT IN ('(not set)') AND ecommerce.transaction_id IS NOT NULL,
                    ecommerce.transaction_id, NULL)) AS distinct_orders,
  COUNTIF(ecommerce.transaction_id = '(not set)' OR ecommerce.transaction_id IS NULL) AS missing_id_events
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE event_name = 'purchase';
