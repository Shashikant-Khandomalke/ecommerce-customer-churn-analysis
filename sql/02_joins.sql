CREATE TABLE customer_feedback AS
SELECT CustomerID, SatisfactionScore, Complain
FROM customers;

SELECT c.CustomerID, c.Churn, f.Complain, f.SatisfactionScore
FROM customers c
JOIN customer_feedback f
    ON c.CustomerID = f.CustomerID
LIMIT 5;

SELECT
	f.Complain,
    COUNT(*) AS customers,
    SUM(c.Churn) AS churned,
    ROUND(AVG(c.Churn)*100,2) AS churn_rate
FROM customers c
JOIN customer_feedback f
	ON c.CustomerID = f.CustomerID
GROUP BY f.Complain;



