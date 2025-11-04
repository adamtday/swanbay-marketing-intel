-- vw_opportunities.sql (starter; refine later)
CREATE OR REPLACE VIEW swanbay_marketing.vw_opportunities AS
SELECT
  r.stay_date,
  SAFE_DIVIDE(SUM(r.booked_nights), COUNT(r.reservation_id)) AS avg_nights,
  SUM(r.revenue) AS revenue,
  ANY_VALUE(0) AS occupancy_dummy,
  0 AS priority
FROM swanbay_marketing.campspot_reservations r
WHERE r.stay_date BETWEEN CURRENT_DATE() AND DATE_ADD(CURRENT_DATE(), INTERVAL 45 DAY)
GROUP BY r.stay_date;