SELECT COUNT(*) AS ptp_maturity_anomalies
FROM read_csv_auto('golden/golden_ptp.csv')
WHERE promised_date > DATE '2026-08-08'
  AND upper(status) IN ('KEPT','BROKEN','CANCELLED');
