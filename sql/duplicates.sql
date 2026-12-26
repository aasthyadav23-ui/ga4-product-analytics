SELECT ecommerce.transaction_id AS txn,
       COUNT(*) AS times_seen
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE event_name = 'purchase'
GROUP BY txn
HAVING COUNT(*) > 1
ORDER BY times_seen DESC
LIMIT 20;
