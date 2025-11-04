# Make Scenarios (module list & mappings)

## S1 Campspot → BQ
- Webhooks > Custom webhook (expects JSON payload with rows[])
- Tools > JSON (map fields to staging schema)
- BigQuery > Insert rows (staging)
- BigQuery > Run a query (MERGE from /sql/merges/merge_campspot_reservations.sql)
- Tools > Error handler (email/Slack + append load_log)

(Replicate structure for S2–S5 using the appropriate connectors.)