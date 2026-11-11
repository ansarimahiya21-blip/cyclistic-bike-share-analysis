-- ============================================================
-- Cyclistic Bike-Share Case Study | Exploratory Data Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: To understand the composition, and general distribution patterns 
--          of the data before proceeding to business analysis
-- ============================================================


-- ------------------------------------------------------------
-- 01. Ride distribution by customer type
-- ------------------------------------------------------------
-- Compares total rides and percentage distribution between casual riders and annual members

SELECT
  DISTINCT member_casual,
  COUNT(*) AS total_rides,
  ROUND(
    (COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2      
  ) AS ride_distribution_by_percent
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY member_casual


-- ------------------------------------------------------------
-- 02. Ride distribution by bike type
-- ------------------------------------------------------------
-- Gives an overview of ride volumes by bike types

-- Note:
-- Electric scooter rides were recorded in only one month of the dataset,
-- with negligible representation compared to other bike types.
-- Therefore, they are excluded from the bike type analysis.

SELECT
  DISTINCT rideable_type,
  COUNT(*) AS total_rides,
  ROUND(
    (COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2      
  ) AS ride_distribution_by_percent
FROM `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
GROUP BY rideable_type
ORDER BY total_rides DESC