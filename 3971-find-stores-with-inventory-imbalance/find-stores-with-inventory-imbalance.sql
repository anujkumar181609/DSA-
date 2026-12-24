# Write your MySQL query statement below
SELECT s.store_id, s.store_name, s.location, (SELECT x.product_name FROM inventory x WHERE x.store_id= s.store_id ORDER BY x.price DESC LIMIT 1) AS most_exp_product,
(SELECT x.product_name FROM inventory x WHERE x.store_id= s.store_id  ORDER BY x.price ASC LIMIT 1) AS cheapest_product,
ROUND((SELECT x.quantity FROM inventory x WHERE s.store_id= x.store_id ORDER BY x.price ASC LIMIT 1)/
(SELECT x.quantity FROM inventory x WHERE s.store_id= x.store_id ORDER BY x.price DESC LIMIT 1),2) AS imbalance_ratio  FROM stores s
JOIN inventory i
ON s.store_id= i.store_id
GROUP BY s.store_id
HAVING COUNT(i.inventory_id)>=3 AND (SELECT x.quantity FROM inventory x WHERE s.store_id= x.store_id ORDER BY x.price ASC LIMIT 1)>
(SELECT x.quantity FROM inventory x WHERE s.store_id= x.store_id ORDER BY x.price DESC LIMIT 1)
ORDER BY imbalance_ratio DESC, s.store_name ASC