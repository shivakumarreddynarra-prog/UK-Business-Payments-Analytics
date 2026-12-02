-- UK Business Payments Analytics | SQL Server
USE UK_Business_Payments;
GO
-- Combine payer and payee roles without multiplying fact rows.
WITH flows AS (
 SELECT payer_sic AS sic_code,SUM(payment_value_gbp) AS outgoing_gbp,CAST(0 AS DECIMAL(38,2)) AS incoming_gbp FROM dbo.vw_reported_payments_2025 GROUP BY payer_sic
 UNION ALL
 SELECT payee_sic,CAST(0 AS DECIMAL(38,2)),SUM(payment_value_gbp) FROM dbo.vw_reported_payments_2025 GROUP BY payee_sic
), totals AS (
 SELECT sic_code,CAST(SUM(outgoing_gbp) AS DECIMAL(28,2)) AS outgoing_gbp,CAST(SUM(incoming_gbp) AS DECIMAL(28,2)) AS incoming_gbp FROM flows GROUP BY sic_code
)
SELECT t.sic_code,s.industry_name,outgoing_gbp,incoming_gbp,incoming_gbp-outgoing_gbp AS net_flow_gbp,
 CAST(100.0*outgoing_gbp/NULLIF(SUM(outgoing_gbp) OVER(),0) AS DECIMAL(18,2)) AS outgoing_share_pct
FROM totals t LEFT JOIN dbo.sic_lookup_clean s ON t.sic_code=s.sic_code ORDER BY net_flow_gbp DESC;
-- Net payment flow is not profit. Reconcile independently grouped totals.
WITH o AS (SELECT payer_sic,SUM(payment_value_gbp) AS amount FROM dbo.vw_reported_payments_2025 GROUP BY payer_sic),
i AS (SELECT payee_sic,SUM(payment_value_gbp) AS amount FROM dbo.vw_reported_payments_2025 GROUP BY payee_sic)
SELECT a.outgoing_gbp,b.incoming_gbp,b.incoming_gbp-a.outgoing_gbp AS difference_gbp
FROM (SELECT CAST(SUM(amount) AS DECIMAL(28,2)) AS outgoing_gbp FROM o) a
CROSS JOIN (SELECT CAST(SUM(amount) AS DECIMAL(28,2)) AS incoming_gbp FROM i) b;
-- Industry Jan-Dec change; missing months are not treated as zero.
WITH m AS (SELECT payer_sic, SUM(CASE WHEN MONTH(payment_month)=1 THEN payment_value_gbp END) AS jan_gbp,
 SUM(CASE WHEN MONTH(payment_month)=12 THEN payment_value_gbp END) AS dec_gbp FROM dbo.vw_reported_payments_2025 GROUP BY payer_sic)
SELECT m.payer_sic,s.industry_name,jan_gbp,dec_gbp,CAST(dec_gbp AS DECIMAL(28,2))-CAST(jan_gbp AS DECIMAL(28,2)) AS change_gbp,
 CAST(100.0*(CAST(dec_gbp AS DECIMAL(28,2))-CAST(jan_gbp AS DECIMAL(28,2)))/NULLIF(jan_gbp,0) AS DECIMAL(18,2)) AS growth_pct
FROM m LEFT JOIN dbo.sic_lookup_clean s ON m.payer_sic=s.sic_code ORDER BY growth_pct DESC;
