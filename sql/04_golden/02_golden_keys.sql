-- Key rules documented as a queryable audit of the Golden package.

SELECT 'account_id' AS key_name, 'provisional analytical spine' AS treatment
UNION ALL SELECT 'borrower_id', 'unresolved/non-canonical; never use for identity-level joins'
UNION ALL SELECT 'agent_id', 'unresolved/non-canonical; never use for agent-level aggregation'
UNION ALL SELECT 'source_system + source_record_id', 'lineage key retained throughout';
