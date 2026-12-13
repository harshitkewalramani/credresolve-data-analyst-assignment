SELECT
  COUNT(*) AS rows,
  SUM(CASE WHEN CAST(recorded_at AS TIMESTAMP) < CAST(event_at AS TIMESTAMP) THEN 1 ELSE 0 END) AS recorded_before_event
FROM read_csv_auto('golden/golden_status_history.csv');
