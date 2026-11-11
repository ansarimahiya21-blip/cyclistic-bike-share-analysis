-- ============================================================
-- Cyclistic Bike-Share Case Study | Data Integrity Checks
-- Dataset: May/June 2024 source tables
-- Purpose: Identify cross-month duplicate records
-- ============================================================

-- NOTE:
-- These checks are diagnostic. 
-- They identify potential issues; they do not modify or delete records.
-- Update the table reference to run the checks on another month
-- or on the combined dataset.


-- ------------------------------------------------------------
-- 01. Check whether ride IDs appear in both May and June tables
-- ------------------------------------------------------------
-- The timestamp review for June source table found 211 rides with start dates in May
-- This query counts the distinct ride IDs shared between the May and June 
-- source tables to verify the overlap

SELECT
  COUNT(DISTINCT may.ride_id) AS shared_ride_ids
FROM `cyclistic-bike-share-512316.2024_2025.05-2024` AS may
JOIN `cyclistic-bike-share-512316.2024_2025.06-2024` AS june
  ON may.ride_id = june.ride_id


-- ------------------------------------------------------------
-- 02. Verify shared May-June records
-- ------------------------------------------------------------
-- Confirms overlapping records by comparing May timestamps to June
-- timestamps truncated to seconds, along with bike and rider types

SELECT
  COUNT(DISTINCT may.ride_id) AS matching_shared_ride_ids
FROM `cyclistic-bike-share-512316.2024_2025.05-2024` AS may
JOIN `cyclistic-bike-share-512316.2024_2025.06-2024` AS june
  ON may.ride_id = june.ride_id
WHERE may.started_at = TIMESTAMP_TRUNC(june.started_at, SECOND)
  AND may.ended_at = TIMESTAMP_TRUNC(june.ended_at, SECOND)
  AND may.rideable_type = june.rideable_type
  AND may.member_casual = june.member_casual