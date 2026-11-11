-- ============================================================
-- Cyclistic Bike-Share Case Study | Business Analysis
-- Dataset: Cleaned and consolidated data (January 2024 - December 2025)
-- Purpose: Compare bike type preferences between casual riders and members
-- ============================================================

-- Note:
-- During exploratory data analysis (EDA), electric scooter rides were
-- found to have negligible representation and inconsistent data availability.
-- Therefore, they are excluded from the bike type analysis.

-- ------------------------------------------------------------
-- 01. Comparing riding volume by bike type
-- ------------------------------------------------------------
-- Business question: Do members and casual riders prefer different bike types?

SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS total_rides
FROM
  cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025
WHERE rideable_type != 'electric_scooter'
GROUP BY
  member_casual,
  rideable_type
ORDER BY
  member_casual,
  total_rides DESC