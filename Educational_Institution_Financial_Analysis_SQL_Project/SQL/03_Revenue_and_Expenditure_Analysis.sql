/*
PROJECT: Educational Institution Financial Performance Analysis – FY 2025
SCRIPT: 03 - Revenue and Expenditure Analysis
PLATFORM: Microsoft SQL Server (SSMS 22)
*/

-- 1. Transaction count and amount by transaction type.
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount_ngn) AS total_amount
FROM dbo.transactions_clean
GROUP BY transaction_type
ORDER BY transaction_type;


-- 2. Revenue and expenditure by department and transaction type.
SELECT
    department,
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount_ngn) AS total_amount
FROM dbo.transactions_clean
GROUP BY
    department,
    transaction_type
ORDER BY
    department,
    transaction_type;


-- 3. Revenue and expenditure by account category.
-- Use this output to identify the main revenue sources and cost drivers.
SELECT
    transaction_type,
    account_category,
    COUNT(*) AS transaction_count,
    SUM(amount_ngn) AS total_amount
FROM dbo.transactions_clean
GROUP BY
    transaction_type,
    account_category
ORDER BY
    transaction_type,
    total_amount DESC;
