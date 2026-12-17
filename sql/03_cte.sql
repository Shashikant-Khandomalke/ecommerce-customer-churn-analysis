WITH tenure_summary AS (
	SELECT
		CASE
			WHEN Tenure <= 3 THEN '0-3'
            WHEN Tenure <= 6 THEN '4-6'
            WHEN Tenure <= 12 THEN '7-12'
            WHEN Tenure <= 24 THEN '13-24'
            ELSE '25+'
		END AS tenure_group,
        MIN(Tenure) AS min_tenure,
        COUNT(*) AS customers,
        SUM(Churn) AS churned
	FROM customers
    GROUP BY tenure_group
)
SELECT
	tenure_group,
    customers,
    churned,
    ROUND(churned / customers * 100, 2) AS churn_rate,
    ROUND(churned / (SELECT SUM(churned) FROM tenure_summary)* 100,2) AS share_of_all_churn
FROM tenure_summary
ORDER BY min_tenure;