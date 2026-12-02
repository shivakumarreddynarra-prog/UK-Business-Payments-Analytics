-- UK Business Payments Analytics | SQL Server
USE UK_Business_Payments;
GO
-- Monthly trends, weighted averages, MoM growth and cumulative payments.
WITH monthly AS (
 SELECT payment_month, SUM(payment_value_gbp) AS total_gbp,
 SUM(CAST(transaction_count AS BIGINT)) AS transactions
 FROM dbo.vw_reported_payments_2025 GROUP BY payment_month
), trends AS (
 SELECT *, LAG(total_gbp) OVER(ORDER BY payment_month) AS previous_gbp,
 LAG(payment_month) OVER(ORDER BY payment_month) AS previous_month FROM monthly
)
SELECT payment_month,total_gbp,transactions,
 CAST(total_gbp/NULLIF(transactions,0) AS DECIMAL(18,2)) AS avg_payment_gbp,
 previous_gbp, CASE WHEN DATEDIFF(month,previous_month,payment_month)=1 THEN
 CAST(100.0*(CAST(total_gbp AS DECIMAL(28,2))-CAST(previous_gbp AS DECIMAL(28,2)))/NULLIF(previous_gbp,0) AS DECIMAL(18,2)) END AS mom_growth_pct,
 SUM(total_gbp) OVER(ORDER BY payment_month ROWS UNBOUNDED PRECEDING) AS ytd_gbp,
 CAST(total_gbp/DAY(EOMONTH(payment_month)) AS DECIMAL(18,2)) AS avg_daily_gbp
FROM trends ORDER BY payment_month;
-- Jan-Dec change is not year-on-year growth.
WITH m AS (SELECT payment_month,SUM(payment_value_gbp) AS total_gbp FROM dbo.vw_reported_payments_2025 GROUP BY payment_month),
a AS (SELECT MAX(total_gbp) AS highest_month_gbp, MIN(total_gbp) AS lowest_month_gbp,
 MAX(CASE WHEN MONTH(payment_month)=1 THEN total_gbp END) AS jan_gbp,
 MAX(CASE WHEN MONTH(payment_month)=12 THEN total_gbp END) AS dec_gbp FROM m)
SELECT *, CAST(100.0*(CAST(dec_gbp AS DECIMAL(28,2))-CAST(jan_gbp AS DECIMAL(28,2)))/NULLIF(jan_gbp,0) AS DECIMAL(18,2)) AS jan_dec_growth_pct FROM a;
