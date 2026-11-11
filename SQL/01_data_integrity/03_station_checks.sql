-- ============================================================
-- Cyclistic Bike-Share Case Study | Data Integrity Checks
-- Dataset: January 2024 source table
-- Purpose: Assess station metadata for completeness and consistency
-- ============================================================

-- NOTE:
-- These checks are diagnostic. 
-- They identify potential issues; they do not modify or delete records.
-- Update the table reference to run the checks on another month
-- or on the combined dataset.


-- ------------------------------------------------------------
-- 01. Check missing station names and IDs
-- ------------------------------------------------------------
-- Counts missing start/end station metadata
-- Missing station details may limit station-level analysis

SELECT
  COUNTIF(start_station_name IS NULL) AS null_start_station_name,
  COUNTIF(start_station_id IS NULL) AS null_start_station_id,
  COUNTIF(end_station_name IS NULL) AS null_end_station_name,
  COUNTIF(end_station_id IS NULL) AS null_end_station_id
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 02. Identify station IDs linked to multiple station names
-- ------------------------------------------------------------
-- Highlights potential station metadata inconsistencies

SELECT
  start_station_id,
  COUNT(DISTINCT start_station_name) AS distinct_station_names
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`
WHERE start_station_id IS NOT NULL
  AND start_station_name IS NOT NULL
GROUP BY start_station_id
HAVING COUNT(DISTINCT start_station_name) > 1
ORDER BY distinct_station_names DESC