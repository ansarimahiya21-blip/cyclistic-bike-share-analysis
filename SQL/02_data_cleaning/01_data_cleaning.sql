-- ============================================================
-- Cyclistic Bike-Share Case Study | Data Cleaning & Preparation
-- Dataset: Monthly source tables (January 2024 - December 2025)
-- Purpose: Prepare month-aligned tables
-- ============================================================

-- IMPORTANT:
-- The cleaning approach assigns each ride to the month in which it started.
-- A ride that starts in one month and ends in the next remains
-- assigned to its start month.
-- The source table remains unchanged.


-- ------------------------------------------------------------
-- 01. Create a cleaned table when no filtering or modification
--     is required
-- ------------------------------------------------------------
-- Example: January 2024 is copied as it is because this source data
-- does not require any row filtering or transformation

CREATE TABLE
  `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_01_2024`
AS
SELECT
  *
FROM `cyclistic-bike-share-512316.2024_2025.01-2024`


-- ------------------------------------------------------------
-- 02. Prepare a month-aligned table
-- ------------------------------------------------------------
-- Example: Build the August 2024 table from:
--   (a) rides in the August source table that started in August
--   (b) rides in the September source table that started in August

-- Note:
-- Ensure all source tables have the same schema before combining them

CREATE TABLE
  `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_08_2024`
AS
 
SELECT *
FROM `cyclistic-bike-share-512316.2024_2025.08-2024`
WHERE EXTRACT(MONTH FROM started_at) = 8

UNION ALL

SELECT *
FROM `cyclistic-bike-share-512316.2024_2025.09-2024`
WHERE EXTRACT(MONTH FROM started_at) = 8