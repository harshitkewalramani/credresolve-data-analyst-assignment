SELECT payment_reference, COUNT(*) AS rows, COUNT(DISTINCT account_id) AS accounts,
       COUNT(DISTINCT amount) AS amounts
FROM read_csv_auto('golden/golden_payments.csv')
WHERE payment_reference IS NOT NULL AND payment_reference <> ''
GROUP BY 1
HAVING COUNT(DISTINCT account_id) > 1
ORDER BY rows DESC, payment_reference;
