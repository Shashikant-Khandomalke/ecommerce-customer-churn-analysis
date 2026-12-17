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

WITH base AS (
    SELECT
        Churn,
        CASE WHEN Tenure <= 3 THEN '0-3'
             WHEN Tenure <= 12 THEN '4-12'
             ELSE '13+' END AS tenure_group,
        CASE WHEN CashbackAmount > (SELECT AVG(CashbackAmount) FROM customers)
             THEN 'Above average' ELSE 'Below average' END AS cashback_level
    FROM customers
)

-- Finding: churn falls as cashback rises (25.07% in the lowest quartile vs 10.95% in the highest).
-- Tenure and cashback are correlated (r = 0.47), so the effect is checked within tenure groups.
SELECT
    tenure_group,
    cashback_level,
    COUNT(*) AS customers,
    ROUND(AVG(Churn) * 100, 2) AS churn_rate
FROM base
GROUP BY tenure_group, cashback_level
ORDER BY tenure_group, cashback_level;

-- Finding: churn falls as cashback rises (25.07% in the lowest quartile vs 10.95% in the highest).
-- But tenure and cashback are correlated (r = 0.47). Within tenure groups the gap is about 1 pt
-- (4-12, 13+) or reversed (0-3), so the overall effect is mostly explained by tenure.