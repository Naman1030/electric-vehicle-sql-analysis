-- Project: Electric Vehicle Population Analysis
-- Focus: Comparison between BEV and PHEV vehicles
-- Goal: Understand differences in adoption and electric range

-- 03_adoption_and_range_analysis.sql
-- Objective: Analyze EV adoption trends and electric range patterns

-- 1. Year-wise total EV adoption
SELECT
    model_year,
    COUNT(*) AS total_vehicles
FROM electric_vehicle_population
GROUP BY model_year
ORDER BY model_year;

-- 2. Adoption split by vehicle type (BEV vs PHEV)
SELECT
    model_year,
    electric_vehicle_type,
    COUNT(*) AS vehicle_count
FROM electric_vehicle_population
GROUP BY model_year, electric_vehicle_type
ORDER BY model_year, electric_vehicle_type;

-- 3. Average electric range by vehicle type (exclude zero range)
SELECT
    electric_vehicle_type,
    ROUND(AVG(electric_range), 2) AS avg_electric_range
FROM electric_vehicle_population
WHERE electric_range > 0
GROUP BY electric_vehicle_type
ORDER BY avg_electric_range DESC;

-- 4. BEV electric range trend over time
SELECT
    model_year,
    ROUND(AVG(electric_range), 2) AS avg_bev_range
FROM electric_vehicle_population
WHERE electric_vehicle_type LIKE '%BEV%'
  AND electric_range > 0
GROUP BY model_year
ORDER BY model_year;

-- Key Insights:
-- 1. EV adoption remains minimal before 2010 and increases sharply after 2011.
-- 2. BEVs consistently outnumber PHEVs in later years, indicating preference for full electric vehicles.
-- 3. Average BEV electric range increases over time, reflecting improvements in battery technology.
-- 4. Temporary dips in average range coincide with market expansion years where lower-range models enter.
