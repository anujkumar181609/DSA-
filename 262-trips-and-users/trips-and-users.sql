# Write your MySQL query statement below
SELECT t.request_at AS Day, ROUND(SUM(status!="completed")/(COUNT(*)),2) AS "Cancellation Rate" FROM Trips t
JOIN Users u
ON t.client_id= u.users_id
JOIN Users v
ON t.driver_id= v.users_id
WHERE v.banned="No" AND u.banned="No" 
GROUP BY Day
HAVING DAY BETWEEN "2013-10-01" AND "2013-10-03"