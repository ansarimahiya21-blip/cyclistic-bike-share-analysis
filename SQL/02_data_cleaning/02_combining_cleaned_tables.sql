-- ============================================================
-- Cyclistic Bike-Share Case Study | Data Cleaning & Preparation
-- Dataset: Cleaned monthly tables (January 2024 - December 2025)
-- Purpose: Combine the cleaned monthly tables into one analysis-ready table
-- ============================================================


-- ------------------------------------------------------------
-- 01. Combine cleaned monthly tables (January 2024 - December 2025)
-- ------------------------------------------------------------
-- Each cleaned monthly table follows the same schema
-- Cross-month duplicate handling has already been completed during monthly preparation

CREATE TABLE
  `cyclistic-bike-share-512316.cleaned_2024_2025.combined_2024_2025`
AS

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_01_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_02_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_03_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_04_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_05_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_06_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_07_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_08_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_09_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_10_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_11_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_12_2024`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_01_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_02_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_03_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_04_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_05_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_06_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_07_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_08_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_09_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_10_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_11_2025`
UNION ALL

SELECT * FROM `cyclistic-bike-share-512316.cleaned_2024_2025.cleaned_12_2025`