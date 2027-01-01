/*
PROJECT: Educational Institution Financial Performance Analysis – FY 2025
SCRIPT: 06 - Fee Collection Analysis
PLATFORM: Microsoft SQL Server (SSMS 22)
*/

-- 1. Monthly fee invoicing, collections and outstanding balances.
SELECT
    financial_month,
    SUM(fees_invoiced_ngn) AS fees_invoiced,
    SUM(fees_collected_ngn) AS fees_collected,
    SUM(outstanding_fees_ngn) AS outstanding_fees
FROM dbo.fee_collection_clean
GROUP BY financial_month
ORDER BY financial_month;


-- 2. Monthly fee collection rate.
SELECT
    financial_month,
    SUM(fees_invoiced_ngn) AS total_invoiced,
    SUM(fees_collected_ngn) AS total_collected,
    ROUND(
        100.0 * SUM(fees_collected_ngn)
        / NULLIF(SUM(fees_invoiced_ngn), 0),
        2
    ) AS collection_rate_percentage
FROM dbo.fee_collection_clean
GROUP BY financial_month
ORDER BY financial_month;


-- 3. Annual fee collection summary.
SELECT
    SUM(fees_invoiced_ngn) AS total_fees_invoiced,
    SUM(fees_collected_ngn) AS total_fees_collected,
    SUM(outstanding_fees_ngn) AS total_outstanding_fees,
    ROUND(
        100.0 * SUM(fees_collected_ngn)
        / NULLIF(SUM(fees_invoiced_ngn), 0),
        2
    ) AS annual_collection_rate_percentage
FROM dbo.fee_collection_clean;
