-- UK Business Payments Analytics | SQL Server
USE UK_Business_Payments;
GO
-- Status coverage and missing numeric values (all source records).
SELECT payment_status, COUNT_BIG(*) AS records, COUNT(payment_value_gbp) AS numeric_values,
 COUNT(transaction_count) AS numeric_counts FROM dbo.payments_2025 GROUP BY payment_status;
-- Duplicate grain: expect no rows.
SELECT payer_sic, payee_sic, payment_month, COUNT(*) AS duplicate_count
FROM dbo.payments_2025 GROUP BY payer_sic, payee_sic, payment_month HAVING COUNT(*) > 1;
-- Lookup integrity: expect no unmatched codes in analytical scope.
SELECT DISTINCT p.payer_sic, p.payee_sic FROM dbo.vw_reported_payments_2025 p
LEFT JOIN dbo.sic_lookup_clean a ON p.payer_sic=a.sic_code
LEFT JOIN dbo.sic_lookup_clean b ON p.payee_sic=b.sic_code
WHERE a.sic_code IS NULL OR b.sic_code IS NULL;
SELECT COUNT_BIG(*) AS analysis_rows, COUNT(DISTINCT payment_month) AS months,
 SUM(CASE WHEN payment_value_gbp IS NULL OR transaction_count IS NULL THEN 1 ELSE 0 END) AS missing_numeric_rows,
 SUM(CASE WHEN transaction_count=0 AND payment_value_gbp>0 THEN 1 ELSE 0 END) AS positive_value_zero_count_rows
FROM dbo.vw_reported_payments_2025;
SELECT payment_month, COUNT_BIG(*) AS records FROM dbo.payments_2025 GROUP BY payment_month ORDER BY payment_month;
