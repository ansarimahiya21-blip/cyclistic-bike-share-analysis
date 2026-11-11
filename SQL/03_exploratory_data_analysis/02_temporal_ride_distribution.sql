-- ============================================================
-- Cyclistic Bike-Share Case Study | Exploratory Data Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: To understand the composition, and general distribution patterns 
--          of the data across time before proceeding to business analysis
-- ============================================================


-- ------------------------------------------------------------
-- 01. Ride distribution by duration category
-- ------------------------------------------------------------
-- -- Categorizes valid ride durations and compares ride distribution across duration groups

SELECT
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
    (COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2
  ) AS ride_percentage
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
WHERE 
  started_at < ended_at
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 86400
GROUP BY duration_category
ORDER BY total_rides DESC


-- ------------------------------------------------------------
-- 02. Ride distribution by year
-- ------------------------------------------------------------
-- Helps identify differences in overall ride volume between 2024 and 2025

SELECT
  EXTRACT(YEAR FROM started_at) AS ride_year,
  COUNT(*) AS total_rides,
  ROUND(
    (COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2      
  ) AS ride_distribution_by_percent
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY ride_year


-- ------------------------------------------------------------
-- 03. Ride distribution by month
-- ------------------------------------------------------------
-- Helps identify unusual fluctuations by comparing the same months across 2024 and 2025

SELECT
  EXTRACT(YEAR FROM started_at) AS ride_year,
  EXTRACT(MONTH FROM started_at) AS ride_month,
  COUNT(*) AS total_rides,
  ROUND(
    (COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2      
  ) AS ride_distribution_by_percent
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY
  ride_month,
  ride_year
ORDER BY
  ride_month,
  ride_year