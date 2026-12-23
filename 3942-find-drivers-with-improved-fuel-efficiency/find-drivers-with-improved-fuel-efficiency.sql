# Write your MySQL query statement below
SELECT d.driver_id, d.driver_name, ROUND((AVG(CASE WHEN trip_date BETWEEN "2023-01-01" AND "2023-06-30" THEN distance_km / fuel_consumed END)),2) AS first_half_avg, ROUND(
    (AVG(CASE WHEN trip_date BETWEEN "2023-07-01" AND "2023-12-31" THEN distance_km / fuel_consumed END)),2) AS second_half_avg,
ROUND((AVG(CASE WHEN trip_date BETWEEN "2023-07-01" AND "2023-12-31" THEN distance_km / fuel_consumed END))-(AVG(CASE WHEN trip_date BETWEEN "2023-01-01" AND "2023-06-30" THEN distance_km / fuel_consumed END)) ,2) AS efficiency_improvement  FROM trips t
JOIN drivers d
ON d.driver_id= t.driver_id
GROUP BY d.driver_id
HAVING first_half_avg IS NOT NULL AND second_half_avg IS NOT NULL AND efficiency_improvement>0
ORDER BY efficiency_improvement DESC, d.driver_name ASC