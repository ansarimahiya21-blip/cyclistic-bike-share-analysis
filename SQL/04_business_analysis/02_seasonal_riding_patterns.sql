-- ============================================================
-- Cyclistic Bike-Share Case Study | Business Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: Compare seasonal ride volume and average ride duration between 
--          casual riders and annual members
-- ============================================================


-- ------------------------------------------------------------
-- 01. Compare seasonal riding volume
-- ------------------------------------------------------------
-- Business question: Which seasons are most popular among members and casual riders?

SELECT
  member_casual,
  CASE
  WHEN EXTRACT(MONTH FROM started_at) IN (3,4,5)
  THEN 'Spring'
  WHEN EXTRACT(MONTH FROM started_at) IN (6,7,8)
  THEN 'Summer'
  WHEN EXTRACT(MONTH FROM started_at) IN (9,10,11)
  THEN 'Autumn'
  ELSE 'Winter'
  END AS ride_season,
  COUNT(*) AS total_rides
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY 
  ride_season,
  member_casual
ORDER BY 
  member_casual,
  total_rides DESC


-- ------------------------------------------------------------
-- 02. Compare average ride duration by seasons
-- ------------------------------------------------------------
-- Business question: How does ride duration change across seasons?

SELECT
  member_casual,
  CASE
    WHEN EXTRACT(MONTH FROM started_at) IN (3, 4, 5)
      THEN 'Spring'
    WHEN EXTRACT(MONTH FROM started_at) IN (6, 7, 8)
      THEN 'Summer'
    WHEN EXTRACT(MONTH FROM started_at) IN (9, 10, 11)
      THEN 'Autumn'
    ELSE 'Winter'
  END AS season,
  ROUND(
    AVG(TIMESTAMP_DIFF(ended_at, started_at, SECOND)) / 60, 2
  ) AS avg_ride_duration_minutes
FROM
  `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
WHERE
  started_at < ended_at
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 86400
GROUP BY
  member_casual,
  season
ORDER BY
  member_casual,
  avg_ride_duration_minutes DESC