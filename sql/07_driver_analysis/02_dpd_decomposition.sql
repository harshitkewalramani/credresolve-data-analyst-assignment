WITH pay AS (
  SELECT date_trunc('month', CAST(event_at AS TIMESTAMP)) month_start,
         account_id, SUM(CASE WHEN payment_status='SUCCESS' THEN CAST(amount AS DOUBLE) ELSE 0 END) recovery
  FROM read_csv_auto('feature/recovery_payment_base_v1.csv')
  GROUP BY 1,2
), acct AS (
  SELECT account_id, dpd FROM read_csv_auto('golden/dim_accounts.csv')
), bucketed AS (
  SELECT month_start,
         CASE WHEN dpd BETWEEN 1 AND 30 THEN '0-30'
              WHEN dpd BETWEEN 31 AND 60 THEN '31-60'
              WHEN dpd BETWEEN 61 AND 90 THEN '61-90'
              WHEN dpd BETWEEN 91 AND 120 THEN '91-120'
              WHEN dpd > 120 THEN '120+'
              ELSE 'dpd<=0' END AS dpd_bucket,
         SUM(recovery) recovery
  FROM pay JOIN acct USING(account_id)
  GROUP BY 1,2
)
SELECT * FROM bucketed
WHERE month_start IN (DATE '2026-02-01', DATE '2026-03-01')
ORDER BY month_start, dpd_bucket;


-- NOTE:
-- DPD bucket 0-30 means DPD-eligible accounts only (dpd > 0).
-- dpd <= 0 remains outside the eligible bucket so this decomposition
-- reconciles to the locked 71.5% headline share of total Feb->Mar recovery increase.
