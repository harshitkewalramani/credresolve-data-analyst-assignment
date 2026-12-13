WITH d AS (SELECT * FROM read_csv_auto('clean/call_dispositions_flagged.csv'))
SELECT disposition_anomaly_flag, COUNT(*) AS rows
FROM d
GROUP BY 1
ORDER BY 1;
