-- ============================================================
-- Cyclistic Bike-Share Case Study | Data Integrity Checks
-- Dataset: January 2024 source table
-- Purpose: Assess data completeness and identify potentially 
--          invalid ride durations
-- ============================================================

-- NOTE:
-- These checks are diagnostic. 
-- They identify potential issues; they do not modify or delete records.
-- Update the table reference to run the checks on another month
-- or on the combined dataset.


-- ------------------------------------------------------------
-- 01. Check missing ride start and end timestamps
-- ------------------------------------------------------------
-- Both timestamps are needed to calculate ride duration

SELECT
  COUNTIF(started_at IS NULL) AS null_start_time,
  COUNTIF(ended_at IS NULL) AS null_end_time
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 02. Count rides with negative or zero duration
-- ------------------------------------------------------------
-- Negative durations occur when ended_at precedes started_at
-- Zero-duration records have identical start and end timestamps
-- These should be flagged and excluded for duration-based analysis

SELECT
  COUNTIF(ended_at < started_at) AS negative_duration,
  COUNTIF(ended_at = started_at) AS zero_duration
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 03. Validate timestamps against the ride's assigned month
-- ------------------------------------------------------------
-- Checks whether start or end timestamps fall outside January 2024

SELECT
  COUNTIF(
    started_at < TIMESTAMP('2024-01-01 00:00:00')
    OR started_at >= TIMESTAMP('2024-02-01 00:00:00')
  ) AS start_not_jan,
  COUNTIF(
    ended_at < TIMESTAMP('2024-01-01 00:00:00')
    OR ended_at >= TIMESTAMP('2024-02-01 00:00:00')
  ) AS end_not_jan
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 04. Identify rides longer than 24 hours
-- ------------------------------------------------------------
-- Rides exceeding 86,400 seconds (24 hours) are flagged and excluded from 
-- duration-based calculations to prevent unusually long durations from skewing the results
-- This is an analytical screening threshold, not proof that a ride is invalid

SELECT
  COUNT(*) AS rides_over_24_hours
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`
WHERE TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400