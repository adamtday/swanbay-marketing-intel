# BigQuery Config

Dataset: swanbay_marketing
Partitioning: all fact tables by DATE
Clustering: choose 1–2 high-cardinality dims
Cost control: use DATE filters; avoid SELECT * in dashboards
