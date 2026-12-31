-- NYC Mobility Intelligence Lakehouse
-- Gold Layer Analytics

-- 1. Monthly Taxi Analytics
SELECT *
FROM nyc_mobility.gold.monthly_taxi_analytics
ORDER BY year, month, taxi_type;

-- 2. Citi Bike Analytics
SELECT *
FROM nyc_mobility.gold.citibike_analytics
ORDER BY year, month, member_casual;

-- 3. Taxi Pickups by Borough
SELECT *
FROM nyc_mobility.gold.taxi_zone_analytics
ORDER BY total_pickups DESC;
