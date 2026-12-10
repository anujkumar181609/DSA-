# Write your MySQL query statement below
SELECT t1.stock_name, SUM(CASE WHEN operation="Sell" THEN price ELSE -price END) AS capital_gain_loss FROM Stocks t1
GROUP BY t1.stock_name