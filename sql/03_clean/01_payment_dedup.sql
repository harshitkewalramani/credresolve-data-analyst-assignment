-- Exact duplicate identification for payments.
WITH p AS (
    SELECT *,
           md5(concat_ws('|',
               coalesce(payment_id,''), coalesce(account_id,''), coalesce(borrower_id,''),
               coalesce(event_at::VARCHAR,''), coalesce(payment_reference,''),
               coalesce(amount::VARCHAR,''), coalesce(payment_status,''),
               coalesce(payment_method,''), coalesce(provider_id,''))) AS row_hash
    FROM read_csv_auto('raw_snapshot/payments.csv')
)
SELECT payment_id, COUNT(*) AS duplicate_rows
FROM p
GROUP BY payment_id
HAVING COUNT(*) > 1
ORDER BY duplicate_rows DESC, payment_id;

-- Never use payment_reference as a deduplication key.
