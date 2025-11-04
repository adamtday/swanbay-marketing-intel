# Integrations Map (Mermaid)

```mermaid
flowchart LR
  A[Campspot Explorer → Webhook JSON] --> M(Make.com)
  GA[GA4] --> M
  GSC[GSC] --> M
  ADS[Google Ads] --> M
  AHR[Ahrefs MCP] --> M
  WF[Webflow CMS] --> M
  M -->|upsert| BQ[(BigQuery: swanbay_marketing)]
  BQ --> AI[AI Layer (Claude/ChatGPT)]
  AI --> ACT[Activation: Webflow/Ads]
```
