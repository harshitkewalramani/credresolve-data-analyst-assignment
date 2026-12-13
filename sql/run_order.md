# SQL run order

Run from the `CredResolve_Final_Technical` root with DuckDB:

1. `sql/01_raw_audit/01_inventory.sql`
2. `sql/02_staging/01_cast_and_contracts.sql`
3. `sql/03_clean/01_payment_dedup.sql`
4. `sql/04_golden/01_golden_reconciliation.sql`
5. `sql/04_golden/02_golden_keys.sql`
6. `sql/05_metrics/01_recovery_rate.sql`
7. `sql/05_metrics/02_feb_mar_mom.sql`
8. `sql/05_metrics/03_contact_rate.sql`
9. `sql/05_metrics/04_channel_conversion_v2.sql`
10. `sql/06_forensics/01_payment_reference_reuse.sql`
11. `sql/06_forensics/02_ptp_maturity_anomalies.sql`
12. `sql/06_forensics/03_disposition_anomalies.sql`
13. `sql/06_forensics/04_timestamp_anomalies.sql`
14. `sql/07_driver_analysis/01_feb_mar_volume.sql`
15. `sql/07_driver_analysis/02_dpd_decomposition.sql`
16. `sql/08_counterfactual/01_identifiability_check.sql`

The repository intentionally separates strict Golden data from the versioned analytical convention `feature/recovery_payment_base_v1.csv` used to reproduce the locked Feb-Mar gross recovery figure.
