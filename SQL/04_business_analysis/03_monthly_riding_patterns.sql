-- ============================================================
-- Cyclistic Bike-Share Case Study | Business Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: Compare monthly ride trends between casual riders and annual members
-- ============================================================


-- ------------------------------------------------------------
-- 01. Compare monthly rides by rider type
-- ------------------------------------------------------------
-- Business question: How does ride volume change throughout the year for each rider category?

SELECT
  member_casual,
  EXTRACT(YEAR FROM started_at) AS ride_year,
  EXTRACT(MONTH FROM started_at) AS ride_month,
  COUNT(*) AS total_rides
FROM
  cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025
GROUP BY
  member_casual,
  ride_year,
  ride_month
ORDER BY
  member_casual ASC,
  ride_year ASC,
  total_rides DESC