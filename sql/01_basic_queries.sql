CREATE DATABASE ecommerce_churn;
USE ecommerce_churn;

CREATE TABLE customers (
    CustomerID INT PRIMARY KEY,
    Churn INT,
    Tenure DECIMAL(8,2),
    PreferredLoginDevice VARCHAR(30),
    CityTier INT,
    WarehouseToHome DECIMAL(8,2),
    PreferredPaymentMode VARCHAR(30),
    Gender VARCHAR(10),
    HourSpendOnApp DECIMAL(8,2),
    NumberOfDeviceRegistered INT,
    PreferedOrderCat VARCHAR(30),
    SatisfactionScore INT,
    MaritalStatus VARCHAR(15),
    NumberOfAddress INT,
    Complain INT,
    OrderAmountHikeFromlastYear DECIMAL(8,2),
    CouponUsed DECIMAL(8,2),
    OrderCount DECIMAL(8,2),
    DaySinceLastOrder DECIMAL(8,2),
    CashbackAmount DECIMAL(8,2),
    IsNewCustomer INT,
    CashbackPerOrder DECIMAL(8,2),
    HighRiskSegment INT
);

SELECT COUNT(*) FROM customers;
SELECT * FROM customers LIMIT 5;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT
	COUNT(*) AS total_customers,
    SUM(Churn) as Churned,
    round(avg(Churn) * 100,2) as churn_rate
FROM customers;

SELECT count(*) as complained_customers
from customers
where Complain = 1;

SELECT
	Complain,
    COUNT(*) AS customers,
    sum(Churn) as churned,
    ROUND(AVG(Churn)*100,2) AS churn_rate
FROM customers
GROUP BY Complain
ORDER BY churn_rate DESC;

SELECT
	CASE
		WHEN Tenure <= 3 THEN '0-3'
        WHEN Tenure <= 6 THEN '4-6'
        WHEN Tenure <= 12 THEN '7-12'
        WHEN Tenure <= 24 THEN '13-24'
        ELSE '25+'
	END AS tenure_group,
    COUNT(*) AS customers,
    SUM(Churn) AS churned,
    ROUND(AVG(Churn) * 100, 2) AS churn_rate
FROM customers
GROUP BY tenure_group
ORDER BY MIN(Tenure);

SELECT
	PreferedOrderCat,
    COUNT(*) AS customers,
    SUM(Churn) AS churned,
    ROUND(AVG(Churn) * 100,2) AS churn_rate
FROM customers
GROUP BY PreferedOrderCat
ORDER BY churn_rate DESC;

SELECT
	PreferredPaymentMode,
	COUNT(*) AS customers,
    ROUND(AVG(Churn)*100,2) AS churn_rate
FROM customers
GROUP BY PreferredPaymentMode
HAVING churn_rate > 16.84
ORDER BY churn_rate DESC;

SELECT
	COUNT(*) AS customers,
    SUM(Churn) AS churned,
    ROUND(AVG(Churn)*100,2) AS churn_rate
FROM customers
WHERE MaritalStatus = 'Single' AND Tenure <= 3;

SELECT
	HighRiskSegment,
    COUNT(*) AS customers,
    SUM(Churn) AS churned,
    ROUND(AVG(Churn)*100,2) AS churn_rate
FROM customers
GROUP BY HighRiskSegment;


















