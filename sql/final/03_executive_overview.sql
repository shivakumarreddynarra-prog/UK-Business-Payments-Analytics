-- UK Business Payments Analytics | SQL Server
USE UK_Business_Payments;
GO
-- Annual KPIs; average is weighted by transaction volume.
SELECT SUM(payment_value_gbp) AS total_payment_gbp, SUM(CAST(transaction_count AS BIGINT)) AS total_transactions,
 CAST(SUM(payment_value_gbp)/NULLIF(SUM(CAST(transaction_count AS BIGINT)),0) AS DECIMAL(18,2)) AS avg_payment_gbp
FROM dbo.vw_reported_payments_2025;
-- Top five payer and payee industries.
SELECT TOP (5) p.payer_sic, s.industry_name, SUM(p.payment_value_gbp) AS outgoing_gbp
FROM dbo.vw_reported_payments_2025 p LEFT JOIN dbo.sic_lookup_clean s ON p.payer_sic=s.sic_code
GROUP BY p.payer_sic,s.industry_name ORDER BY outgoing_gbp DESC,p.payer_sic;
SELECT TOP (5) p.payee_sic, s.industry_name, SUM(p.payment_value_gbp) AS incoming_gbp
FROM dbo.vw_reported_payments_2025 p LEFT JOIN dbo.sic_lookup_clean s ON p.payee_sic=s.sic_code
GROUP BY p.payee_sic,s.industry_name ORDER BY incoming_gbp DESC,p.payee_sic;
