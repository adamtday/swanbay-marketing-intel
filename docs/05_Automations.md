# Make.com Scenarios (Spec)

## S1 — Campspot → BigQuery
1. Custom Webhook (validate X-Signature)
2. JSON Mapper (normalize keys)
3. Array aggregator (batch)
4. BigQuery: insert to `campspot_reservations_stg`
5. BigQuery: run SQL `merge_campspot_reservations.sql`
6. On error → email/Slack + write to `load_log`

## S2 — GA4 → BigQuery
- GA4 Data API → normalize → append to `ga4_pages`

## S3 — GSC → BigQuery
- Search Analytics → append to `gsc_queries`

## S4 — Google Ads → BigQuery
- Campaign/ad group/keyword metrics → `ads_performance`

## S5 — Ahrefs MCP → BigQuery
- HTTP call (MCP) → append to `ahrefs_keywords`

## S6 — Opportunities Miner
- BigQuery SQL join → write to `opportunities` (prioritized)

## S7 — Activation (approval gate)
- Webflow CMS create/update + Google Ads drafts → approval link

## S8 — Watchdog
- Row-count & anomaly detection; alert on ±20%
