# Write your MySQL query statement below
SELECT DISTINCT l1.id, l1.visit_date, (l1.people) AS people FROM Stadium l1, Stadium l2, Stadium l3
WHERE l1.people>=100 AND l2.people>=100 AND l3.people>=100 AND(
(l1.id= l2.id-1 AND l2.id= l3.id-1) OR
(l1.id= l2.id+1 AND l1.id= l3.id-1) OR
(l1.id= l2.id+1 AND l2.id= l3.id+1) )
ORDER BY l1.visit_date ASC;