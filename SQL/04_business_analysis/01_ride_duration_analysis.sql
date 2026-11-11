-- ============================================================
-- Cyclistic Bike-Share Case Study | Business Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: Compare ride duration statistics and ride volume distributions 
--          across duration categories for casual riders and annual members
-- ============================================================

-- Note:
-- Rides with zero or negative durations are excluded from duration-based analysis
-- because they do not represent valid ride durations and may distort the results.


-- ------------------------------------------------------------
-- 01. Ride duration statistics
-- ------------------------------------------------------------
-- Comparing average and median ride durations for casual riders and members
-- Business question: Do casual riders take longer rides than annual members?

SELECT
  member_casual,
  ROUND(
    AVG(TIMESTAMP_DIFF(ended_at, started_at, SECOND)) / 60, 2
    ) AS avg_ride_duration_minutes,
  ROUND(
    APPROX_QUANTILES(TIMESTAMP_DIFF(ended_at, started_at, SECOND), 100)[OFFSET(50)] / 60, 2
    ) AS median_ride_duration_minutes
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
WHERE 
  started_at < ended_at 
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 86400
GROUP BY member_casual


-- ------------------------------------------------------------
-- 02. Compare ride volume across duration categories
-- ------------------------------------------------------------
-- Business question: What ride durations are most common among casual riders and members?

SELECT
  member_casual,
  CASE
  WHEN TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 600
  THEN 'Under 10 minutes'
  WHEN TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 1800
  THEN 'Under 30 minutes'
  WHEN TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 3600
  THEN 'Under 1 hour'
  WHEN TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 7200
  THEN 'Under 2 hours'
  ELSE '2 hours or more'
  END AS duration_category,
  COUNT(*) AS total_rides,
  ROUND(
    (COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY member_casual)) * 100, 2
  ) AS ride_percentage
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
WHERE 
  started_at < ended_at
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 86400
GROUP BY 
  member_casual,
  duration_category
ORDER BY 
  member_casual,
  total_rides DESC