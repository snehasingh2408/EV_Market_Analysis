CREATE TABLE ev_population (
    state VARCHAR(5),
    model_year INTEGER,
    make TEXT,
    ev_type TEXT,
    electric_range INTEGER,
    base_msrp NUMERIC,
    legislative_district TEXT,
    eligibility TEXT
);

SELECT * FROM ev_population;

-- QUERY 1 (Manufacturing Performance Leaderboard)
-- Which brands are the engineering leaders in battery range?

CREATE OR REPLACE VIEW v_manufacturer_performance AS
SELECT make, COUNT(*) AS vehicle_count, ROUND(AVG(electric_range), 2) AS avg_range
FROM ev_population
WHERE electric_range > 0
GROUP BY make
HAVING COUNT(*) > 50;

SELECT * FROM v_manufacturer_performance ORDER BY avg_range DESC;

-- QUERY 2 (Yearly Innovation Trends)  
-- Is battery technology actually improving every year?

CREATE OR REPLACE VIEW v_yearly_innovation AS
SELECT model_year, COUNT(*) AS total_cars, ROUND(AVG(electric_range), 2) AS average_range
FROM ev_population
WHERE electric_range > 0
GROUP BY model_year;

SELECT * FROM v_yearly_innovation ORDER BY model_year ASC;

-- QUERY 3 (Battery Range Segmentation)
-- What is the market split between "Long Range" and "Urban" vehicles?

CREATE OR REPLACE VIEW v_battery_tiers AS
SELECT 
    CASE 
        WHEN electric_range >= 250 THEN 'Long Range (High Performance)'
        WHEN electric_range BETWEEN 100 AND 249 THEN 'Standard Range'
        ELSE 'Short Range (Urban)'
    END AS range_category,
    COUNT(*) AS total_count
FROM ev_population
WHERE electric_range > 0
GROUP BY 1;

SELECT * FROM v_battery_tiers ORDER BY total_count DESC;

-- QUERY 4 (Technology Type Comparison)
-- How much more range do pure Electric Vehicles (BEV) as compared to Hybrids (PHEV)?

CREATE OR REPLACE VIEW v_ev_type_comparison AS
SELECT ev_type, COUNT(*) AS count, ROUND(AVG(electric_range), 2) AS mean_range
FROM ev_population
WHERE electric_range > 0
GROUP BY ev_type;

SELECT * FROM v_ev_type_comparison;

-- QUERY 5 (Value Analysis)
-- Does paying more for a "Luxury" EV actually get you a better battery?

CREATE OR REPLACE VIEW v_price_segments AS
SELECT 
    CASE 
        WHEN base_msrp > 60000 THEN 'Luxury (>60k)'
        WHEN base_msrp BETWEEN 1 AND 60000 THEN 'Economy/Mid'
        ELSE 'Price Not Listed'
    END AS price_tier,
    COUNT(*) AS unit_count,
    ROUND(AVG(electric_range), 2) AS avg_range
FROM ev_population
WHERE electric_range > 0
GROUP BY 1;

SELECT * FROM v_price_segments ORDER BY avg_range DESC;

-- QUERY 6 (Government Eligibility Analysis)
-- Are cars that meet "Clean Fuel" standards significantly better in range?

CREATE OR REPLACE VIEW v_eligibility_impact AS
SELECT eligibility, COUNT(*) AS vehicle_count, ROUND(AVG(electric_range), 2) AS avg_range
FROM ev_population
WHERE electric_range > 0
GROUP BY eligibility;

SELECT * FROM v_eligibility_impact ORDER BY avg_range DESC;

-- QUERY 7 (Data Quality Audit)
-- What percentage of the data is missing verified range vaues?

CREATE OR REPLACE VIEW v_data_audit AS
SELECT 
    model_year, 
    COUNT(*) AS total_units,
    SUM(CASE WHEN electric_range = 0 THEN 1 ELSE 0 END) AS missing_range_data,
    ROUND(SUM(CASE WHEN electric_range = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS percent_missing
FROM ev_population
GROUP BY model_year;

SELECT * FROM v_data_audit ORDER BY model_year DESC;
