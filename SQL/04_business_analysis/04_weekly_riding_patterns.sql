-- ============================================================
-- Cyclistic Bike-Share Case Study | Business Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: Compare weekly riding patterns, weekday vs. weekend usage, and 
--          average ride durations between casual riders and annual members
-- ============================================================


-- ------------------------------------------------------------
-- 01. Compare rides by day of the week
-- ------------------------------------------------------------
-- Business question: Which days are most popular among casual riders and members?

SELECT
  member_casual,
  FORMAT_TIMESTAMP('%A', started_at) AS day_of_week,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_of_week_num, 
  COUNT(*) AS total_rides,
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY 
  day_of_week_num,
  day_of_week, 
  member_casual
ORDER BY
  total_rides DESC


-- ------------------------------------------------------------
-- 02. Compare weekday and weekend usage
-- ------------------------------------------------------------
-- Business question: Are casual riders more likely to ride on weekends than members?

SELECT
  member_casual,
  CASE
  WHEN EXTRACT(DAYOFWEEK FROM started_at) in (1, 7)
  THEN 'weekend'
  ELSE 'weekday'
  END AS dayofweek_type,
  COUNT(*) AS total_rides,
  ROUND(
    (COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY member_casual)) * 100, 2
  ) AS ride_percentage
FROM
  cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025
GROUP BY
  member_casual,
  dayofweek_type


-- ------------------------------------------------------------
-- 03. Compare average ride duration by day of the week
-- ------------------------------------------------------------
-- Business question: On which days do casual riders and members take longer rides?

SELECT
  member_casual,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_of_week_num,
  FORMAT_TIMESTAMP('%A', started_at) AS day_of_week,
  ROUND(
    AVG(TIMESTAMP_DIFF(ended_at, started_at, SECOND)) / 60, 2
  ) AS avg_ride_duration_minutes
FROM
  `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`

-- excluding zero and negative duration rides, and rides longer than 24 hours
-- for ride duration analysis

WHERE
  started_at < ended_at
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 86400
GROUP BY
  member_casual,
  day_of_week_num,
  day_of_week
ORDER BY
  member_casual,
  avg_ride_duration_minutes DESC