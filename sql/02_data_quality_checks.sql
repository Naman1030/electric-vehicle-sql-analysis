-- check duplicate VINs
SELECT vin, COUNT(*)
FROM electric_vehicle_population
GROUP BY vin
HAVING COUNT(*) > 1;

-- check unrealistic model years
SELECT model_year, COUNT(*)
FROM electric_vehicle_population
GROUP BY model_year
ORDER BY model_year;

-- check zero or negative electric range
SELECT COUNT(*) 
FROM electric_vehicle_population
WHERE electric_range <= 0;

ALTER TABLE electric_vehicle_population
ADD COLUMN electric_range_clean INT;

UPDATE electric_vehicle_population
SET electric_range_clean =
    CASE
        WHEN electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
             AND electric_range > 0 THEN electric_range
        ELSE NULL
    END;
