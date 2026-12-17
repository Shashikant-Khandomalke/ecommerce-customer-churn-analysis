SELECT
	PreferedOrderCat,
    ROUND(AVG(Churn)*100,2) AS churn_rate,
    RANK() OVER (ORDER BY AVG(Churn) DESC) AS churn_rank
FROM customers
GROUP BY PreferedOrderCat;

WITH cat_pay AS (
    SELECT
        PreferedOrderCat,
        PreferredPaymentMode,
        COUNT(*) AS customers,
        ROUND(AVG(Churn) * 100, 2) AS churn_rate
    FROM customers
    GROUP BY PreferedOrderCat, PreferredPaymentMode
)
SELECT
    PreferedOrderCat,
    PreferredPaymentMode,
    customers,
    churn_rate,
    RANK() OVER (PARTITION BY PreferedOrderCat ORDER BY churn_rate DESC) AS rank_in_category
FROM cat_pay
ORDER BY PreferedOrderCat, rank_in_category;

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
    LAG(ROUND(churned / customers * 100, 2)) OVER (ORDER BY min_tenure) AS prev_group_rate,
    SUM(churned) OVER (ORDER BY min_tenure) AS running_churned,
    ROUND(SUM(churned) OVER (ORDER BY min_tenure) / SUM(churned) OVER () * 100, 2) AS cumulative_share
FROM tenure_summary
ORDER BY min_tenure;