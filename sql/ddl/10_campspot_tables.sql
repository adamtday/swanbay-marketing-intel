-- 10_campspot_tables.sql
CREATE TABLE IF NOT EXISTS swanbay_marketing.campspot_reservations_stg (
  reservation_id STRING,
  stay_date DATE,
  booked_nights INT64,
  unit_type STRING,
  channel STRING,
  revenue NUMERIC,
  adr NUMERIC,
  updated_at TIMESTAMP,
  created_at TIMESTAMP
) PARTITION BY DATE(stay_date);

CREATE TABLE IF NOT EXISTS swanbay_marketing.campspot_reservations
LIKE swanbay_marketing.campspot_reservations_stg
PARTITION BY DATE(stay_date)
CLUSTER BY unit_type, channel;