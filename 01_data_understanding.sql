-- 01_data_understanding.sql
-- Purpose: Understand structure, size, and quality of EV population data

-- 1. Total rows
SELECT COUNT(*) AS total_rows
FROM electric_vehicle_population;

-- 2. Preview data
SELECT *
FROM electric_vehicle_population
LIMIT 10;

-- 3. Check distinct vehicle makes
SELECT DISTINCT make
FROM electric_vehicle_population
ORDER BY make;

-- 4. Model year range
SELECT 
    MIN(model_year) AS min_year,
    MAX(model_year) AS max_year
FROM electric_vehicle_population;


-- 5. Electric vehicle type distribution
SELECT electric_vehicle_type, COUNT(*) AS count
FROM electric_vehicle_population
GROUP BY electric_vehicle_type
ORDER BY count DESC;

-- 6. Check nulls in key columns
SELECT
    SUM(CASE WHEN vin IS NULL THEN 1 ELSE 0 END) AS null_vin,
    SUM(CASE WHEN model_year IS NULL THEN 1 ELSE 0 END) AS null_model_year,
    SUM(CASE WHEN electric_range IS NULL THEN 1 ELSE 0 END) AS null_electric_range
FROM electric_vehicle_population;
