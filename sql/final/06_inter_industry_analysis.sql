-- UK Business Payments Analytics | SQL Server
USE UK_Business_Payments;
GO
-- Flow type shares and weighted average transaction value.
WITH flows AS (
 SELECT CASE WHEN payer_sic=payee_sic THEN 'Within-industry' ELSE 'Between-industry' END AS flow_type,
 SUM(payment_value_gbp) AS total_gbp,SUM(CAST(transaction_count AS BIGINT)) AS transactions
 FROM dbo.vw_reported_payments_2025 GROUP BY CASE WHEN payer_sic=payee_sic THEN 'Within-industry' ELSE 'Between-industry' END
)
SELECT *, CAST(100.0*CAST(total_gbp AS DECIMAL(28,2))/NULLIF(SUM(total_gbp) OVER(),0) AS DECIMAL(18,2)) AS value_share_pct,
 CAST(100.0*transactions/NULLIF(SUM(transactions) OVER(),0) AS DECIMAL(18,2)) AS transaction_share_pct,
 CAST(total_gbp/NULLIF(transactions,0) AS DECIMAL(18,2)) AS avg_payment_gbp FROM flows;
-- All reported payer-payee pairs, including within-industry flows.
SELECT p.payer_sic,a.industry_name AS payer_industry,p.payee_sic,b.industry_name AS payee_industry,
 SUM(p.payment_value_gbp) AS total_gbp,SUM(CAST(p.transaction_count AS BIGINT)) AS transactions
FROM dbo.vw_reported_payments_2025 p LEFT JOIN dbo.sic_lookup_clean a ON p.payer_sic=a.sic_code
LEFT JOIN dbo.sic_lookup_clean b ON p.payee_sic=b.sic_code
GROUP BY p.payer_sic,a.industry_name,p.payee_sic,b.industry_name ORDER BY total_gbp DESC;
-- Top five annual payers x top five annual payees (long-form heatmap data).
WITH payers AS (SELECT TOP (5) payer_sic FROM dbo.vw_reported_payments_2025 GROUP BY payer_sic ORDER BY SUM(payment_value_gbp) DESC,payer_sic),
payees AS (SELECT TOP (5) payee_sic FROM dbo.vw_reported_payments_2025 GROUP BY payee_sic ORDER BY SUM(payment_value_gbp) DESC,payee_sic)
SELECT p.payer_sic,p.payee_sic,SUM(p.payment_value_gbp) AS total_gbp
FROM dbo.vw_reported_payments_2025 p JOIN payers a ON p.payer_sic=a.payer_sic JOIN payees b ON p.payee_sic=b.payee_sic
GROUP BY p.payer_sic,p.payee_sic ORDER BY p.payer_sic,p.payee_sic;
