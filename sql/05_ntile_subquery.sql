WITH ranked AS (
	SELECT
		Churn,
        NTILE(4) OVER (ORDER BY CashbackAmount) AS cashback_quartile
	FROM customers
)
SELECT
	cashback_quartile,
    COUNT(*) AS customers,
    SUM(Churn) AS churned,
    ROUND(AVG(Churn)*100,2) AS churn_rate
FROM ranked
GROUP BY cashback_quartile
ORDER BY cashback_quartile;

SELECT
	CASE WHEN CashbackAmount > (SELECT AVG(CashbackAmount) FROM customers)
		THEN 'Above average' ELSE 'Below average' END AS cashback_level,
	COUNT(*) AS customers,
    ROUND(AVG(Churn)*100,2) AS churn_rate
FROM customers
GROUP BY cashback_level;