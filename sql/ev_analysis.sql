-- EV Charging Infrastructure Analysis
-- Database: ev_analytics
-- Tool: MySQL Workbench
-- Records: 789
-- Purpose: Validate Python EDA and support Power BI KPIs


CREATE DATABASE ev_analytics;

USE ev_analytics;

CREATE TABLE ev_stations (
    station_name VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    operator VARCHAR(100),
    usage_type VARCHAR(100),
    connector_type VARCHAR(100),
    power_kw DECIMAL(6,2),
    charger_category VARCHAR(20)
);


-- Total charging stations
SELECT COUNT(*) AS total_stations
FROM ev_stations;

-- States covered
SELECT COUNT(DISTINCT state) AS states_covered
FROM ev_stations;

-- Cities covered
SELECT COUNT(DISTINCT city) AS cities_covered
FROM ev_stations;

-- State-wise charging infrastructure
SELECT
    state,
    COUNT(*) AS station_count
FROM ev_stations
GROUP BY state
ORDER BY station_count DESC;

-- Top charging station operators
SELECT
    operator,
    COUNT(*) AS total_stations
FROM ev_stations
GROUP BY operator
ORDER BY total_stations DESC
LIMIT 5;

-- Fast vs Slow chargers
SELECT
    charger_category,
    COUNT(*) AS station_count
FROM ev_stations
GROUP BY charger_category;

-- Average charging power by state
SELECT
    state,
    ROUND(AVG(power_kw), 2) AS avg_power_kws
FROM ev_stations
GROUP BY state
ORDER BY avg_power_kw DESC;