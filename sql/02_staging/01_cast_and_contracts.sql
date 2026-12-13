-- Staging contract pattern. The delivered Golden V2 package is the materialized implementation.
-- This file documents the deterministic staging intent.

-- IDs remain VARCHAR. Event/date fields are parsed to TIMESTAMP/DATE.
-- Amounts are DECIMAL(18,2).
-- Contract violations are flagged, not dropped.

SELECT
    payment_id::VARCHAR AS payment_id,
    account_id::VARCHAR AS account_id,
    TRY_CAST(event_at AS TIMESTAMP) AS event_at,
    TRY_CAST(amount AS DECIMAL(18,2)) AS amount,
    payment_status::VARCHAR AS payment_status,
    payment_method::VARCHAR AS payment_method
FROM read_csv_auto('raw_snapshot/payments.csv');
