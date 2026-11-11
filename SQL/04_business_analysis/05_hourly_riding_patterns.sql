-- ============================================================
-- Cyclistic Bike-Share Case Study | Business Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: Compare hourly riding patterns between casual riders and members
-- ============================================================


-- ------------------------------------------------------------
-- 01. Comparing preferred riding hours
-- ------------------------------------------------------------
-- Business question: At what times of the day do members and casual riders use bikes?

SELECT
  member_casual,
  EXTRACT(HOUR FROM started_at) AS ride_hour, 
  COUNT(*) AS total_rides
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY 
  ride_hour, 
  member_casual
ORDER BY
  member_casual,
  total_rides DESC