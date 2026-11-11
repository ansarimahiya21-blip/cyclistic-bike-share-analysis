-- ============================================================
-- Cyclistic Bike-Share Case Study | Data Integrity Checks
-- Dataset: January 2024 source table
-- Purpose: Assess data completeness, quality, consistency, and validity
-- ============================================================

-- NOTE:
-- These checks are diagnostic. 
-- They identify potential issues; they do not modify or delete records.
-- Update the table reference to run the checks on another month
-- or on the combined dataset.


-- ------------------------------------------------------------
-- 01. Check the number of records in the source table
-- ------------------------------------------------------------

SELECT
  COUNT(*) AS total_records
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 02. Check for missing ride IDs
-- ------------------------------------------------------------
-- ride_id is the record identifier

SELECT
  COUNTIF(ride_id IS NULL) AS null_ride_id
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 03. Identify duplicate ride IDs
-- ------------------------------------------------------------
-- Groups records by ride_id and returns IDs occurring more than once

SELECT
  ride_id,
  COUNT(*) AS occurrences
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`
GROUP BY ride_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC


-- ------------------------------------------------------------
-- 04. Validate categorical values: bike type and rider type
-- ------------------------------------------------------------
-- Lists the distinct values present in these fields
-- Helps identify inconsistencies in values, such as misspellings,
-- white spaces and inconsistent formatting

SELECT DISTINCT
  rideable_type
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`

-- ------------------------------------------------------------

SELECT DISTINCT
  member_casual
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 05. Check missing bike type and rider type values
-- ------------------------------------------------------------
-- Missing categorical values may affect grouping and comparisons
-- between members and casual riders

SELECT
  COUNTIF(rideable_type IS NULL) AS null_rideable_type,
  COUNTIF(member_casual IS NULL) AS null_customer_type
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`