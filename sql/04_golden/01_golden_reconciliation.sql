-- Golden reconciliation using materialized V2 artifacts.

SELECT
  source_table,
  raw_rows,
  clean_rows,
  exact_duplicates_removed,
  quarantined_rows,
  golden_active_rows,
  raw_to_clean_check,
  clean_to_golden_check
FROM read_csv_auto('control/reconciliation_log.csv')
ORDER BY source_table;
