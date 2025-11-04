-- merge_campspot_reservations.sql
MERGE swanbay_marketing.campspot_reservations T
USING swanbay_marketing.campspot_reservations_stg S
ON T.reservation_id = S.reservation_id
WHEN MATCHED AND S.updated_at > T.updated_at THEN
  UPDATE SET
    stay_date = S.stay_date,
    booked_nights = S.booked_nights,
    unit_type = S.unit_type,
    channel = S.channel,
    revenue = S.revenue,
    adr = S.adr,
    updated_at = S.updated_at
WHEN NOT MATCHED THEN
  INSERT ROW;