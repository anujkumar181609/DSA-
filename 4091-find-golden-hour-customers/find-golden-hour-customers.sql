# Write your MySQL query statement below
SELECT customer_id, COUNT(order_id) AS total_orders, ROUND(SUM(
    CASE WHEN TIME(order_timestamp) BETWEEN "11:00:00" AND "14:00:00" OR
    TIME(order_timestamp) BETWEEN "18:00:00" AND "21:00:00" THEN 1 ELSE 0 END)*100.0/COUNT(order_id)
) AS peak_hour_percentage, 

ROUND(AVG(order_rating),2) AS average_rating FROM restaurant_orders
GROUP BY customer_id
HAVING total_orders>=3 AND average_rating>=4 AND COUNT(order_rating)*100.0/COUNT(order_id)>=50 AND  peak_hour_percentage>=60
ORDER BY average_rating DESC, customer_id DESC