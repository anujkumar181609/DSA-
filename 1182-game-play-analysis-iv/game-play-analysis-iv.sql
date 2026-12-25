# Write your MySQL query statement below
SELECT ROUND(COUNT(DISTINCT player_id)/(SELECT COUNT(DISTINCT player_id) FROM Activity),2) AS fraction FROM Activity
WHERE (player_id, DATE_SUB(event_date, INTERVAL 1 DAY)) IN(
    SELECT x.player_id, MIN(x.event_date) FROM Activity x
    GROUP BY x.player_id
)