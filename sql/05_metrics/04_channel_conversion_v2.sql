-- Versioned channel conversion: first touch per account, then payment within 7 days.
-- Rates are descriptive and closely clustered; this ranking does NOT establish a reliable channel winner.
-- Reads the already-materialized versioned attribution results.
SELECT
  touch_type AS channel,
  COUNT(DISTINCT account_id) AS touched_accounts,
  COUNT(DISTINCT CASE WHEN attribution_status='ATTRIBUTED' THEN account_id END) AS converted_accounts,
  COUNT(DISTINCT CASE WHEN attribution_status='ATTRIBUTED' THEN account_id END) * 1.0
    / NULLIF(COUNT(DISTINCT account_id),0) AS conversion_rate
FROM read_csv_auto('attribution/attribution_results.csv')
WHERE attribution_version='channel_conversion_v2'
GROUP BY 1
ORDER BY conversion_rate DESC;
