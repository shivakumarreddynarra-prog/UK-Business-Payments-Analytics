-- UK Business Payments Analytics | SQL Server
-- Non-destructive setup. Existing tables are preserved.
IF DB_ID('UK_Business_Payments') IS NULL
    CREATE DATABASE UK_Business_Payments;
GO
USE UK_Business_Payments;
GO
IF OBJECT_ID('dbo.payments_2025', 'U') IS NULL
CREATE TABLE dbo.payments_2025 (
 payer_sic VARCHAR(2) NOT NULL, payee_sic VARCHAR(2) NOT NULL,
 payment_month DATE NOT NULL, payment_value_gbp DECIMAL(18,2) NULL,
 transaction_count INT NULL, payment_status VARCHAR(20) NOT NULL
);
IF OBJECT_ID('dbo.sic_lookup_clean', 'U') IS NULL
CREATE TABLE dbo.sic_lookup_clean (
 sic_code VARCHAR(2) PRIMARY KEY, industry_name NVARCHAR(255),
 section_code VARCHAR(2), section_name NVARCHAR(255)
);
GO
-- For a fresh database only: import the processed CSVs using SSMS Import Data
-- or BULK INSERT. Match the column order above, preserve leading zeros,
-- and import empty numeric fields as NULL. Verify UTF-8 and line endings.
-- Do not import again into populated tables.
-- Example (edit server-accessible path before uncommenting):
-- BULK INSERT dbo.payments_2025 FROM 'C:\path\payments_2025_clean.csv'
-- WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001', KEEPNULLS);
-- Import the cleaned SIC lookup into dbo.sic_lookup_clean as well.
GO
CREATE OR ALTER VIEW dbo.vw_reported_payments_2025 AS
SELECT payer_sic, payee_sic, payment_month, payment_value_gbp, transaction_count
FROM dbo.payments_2025
WHERE payment_status = 'Reported' AND payer_sic <> '00' AND payee_sic <> '00'
AND payment_month >= '20250101' AND payment_month < '20260101';
GO
