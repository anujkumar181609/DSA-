# Write your MySQL query statement below
SELECT x.user_id, (SELECT s.plan_name FROM subscription_events s WHERE s.user_id= x.user_id ORDER BY s.event_date DESC LIMIT 1) AS current_plan,
(SELECT s.monthly_amount  FROM subscription_events s WHERE s.user_id= x.user_id ORDER BY s.event_date DESC LIMIT 1) AS current_monthly_amount ,
MAX(x.monthly_amount) AS max_historical_amount,
DATEDIFF(MAX(x.event_date),MIN(x.event_date)) AS days_as_subscriber  FROM subscription_events x
GROUP BY x.user_id
HAVING SUM(x.event_type="downgrade")>0 AND  (current_monthly_amount*100/max_historical_amount)<50 AND 
days_as_subscriber>=60 AND current_plan IS NOT NULL
ORDER BY days_as_subscriber DESC, x.user_id ASC;