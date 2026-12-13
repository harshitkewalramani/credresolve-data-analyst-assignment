-- CredResolve | Raw audit
-- DuckDB dialect. Run from repository root.

SELECT 'borrowers' AS table_name, COUNT(*) AS rows FROM read_csv_auto('raw_snapshot/borrowers.csv')
UNION ALL SELECT 'accounts', COUNT(*) FROM read_csv_auto('raw_snapshot/accounts.csv')
UNION ALL SELECT 'agents', COUNT(*) FROM read_csv_auto('raw_snapshot/agents.csv')
UNION ALL SELECT 'agent_sessions', COUNT(*) FROM read_csv_auto('raw_snapshot/agent_sessions.csv')
UNION ALL SELECT 'campaigns', COUNT(*) FROM read_csv_auto('raw_snapshot/campaigns.csv')
UNION ALL SELECT 'daily_targeting', COUNT(*) FROM read_csv_auto('raw_snapshot/daily_targeting.csv')
UNION ALL SELECT 'calls', COUNT(*) FROM read_csv_auto('raw_snapshot/calls.csv')
UNION ALL SELECT 'call_attempts', COUNT(*) FROM read_csv_auto('raw_snapshot/call_attempts.csv')
UNION ALL SELECT 'call_dispositions', COUNT(*) FROM read_csv_auto('raw_snapshot/call_dispositions.csv')
UNION ALL SELECT 'whatsapp_events', COUNT(*) FROM read_csv_auto('raw_snapshot/whatsapp_events.csv')
UNION ALL SELECT 'sms_events', COUNT(*) FROM read_csv_auto('raw_snapshot/sms_events.csv')
UNION ALL SELECT 'field_visits', COUNT(*) FROM read_csv_auto('raw_snapshot/field_visits.csv')
UNION ALL SELECT 'promises_to_pay', COUNT(*) FROM read_csv_auto('raw_snapshot/promises_to_pay.csv')
UNION ALL SELECT 'payments', COUNT(*) FROM read_csv_auto('raw_snapshot/payments.csv')
UNION ALL SELECT 'vendor_telephony', COUNT(*) FROM read_csv_auto('raw_snapshot/vendor_telephony.csv')
UNION ALL SELECT 'complaints', COUNT(*) FROM read_csv_auto('raw_snapshot/complaints.csv')
UNION ALL SELECT 'account_status_history', COUNT(*) FROM read_csv_auto('raw_snapshot/account_status_history.csv')
ORDER BY table_name;
