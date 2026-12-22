# Write your MySQL query statement below
SELECT p.patient_id, p.patient_name, p.age , DATEDIFF(MIN(c1.test_date),MIN(c.test_date)) AS recovery_time FROM covid_tests c
JOIN covid_tests c1
ON c1.patient_id= c.patient_id AND c1.result="Negative" AND c.result="Positive" AND c1.test_date> c.test_date 
JOIN patients p
ON p.patient_id = c.patient_id
GROUP BY p.patient_id
ORDER BY recovery_time ASC, patient_name  ASC