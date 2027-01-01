/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
SCRIPT: 01 - Data Overview and Validation
PLATFORM: Microsoft SQL Server (SSMS 22)

PURPOSE:
Inspect the imported tables, confirm row counts, check transaction IDs,
and validate fee collection reconciliation.

NOTE:
The project assumes the three cleaned tables already exist in the
current SQL Server database:
  dbo.transactions_clean
  dbo.budget_clean
  dbo.fee_collection_clean

If your tables are not in dbo, adjust the schema prefix accordingly.
*/

-- 1. Inspect table columns and data types.
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'transactions_clean',
    'budget_clean',
    'fee_collection_clean'
)
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;


-- 2. Confirm record counts.
SELECT
    'transactions_clean' AS table_name,
    COUNT(*) AS total_rows
FROM dbo.transactions_clean

UNION ALL

SELECT
    'budget_clean',
    COUNT(*)
FROM dbo.budget_clean

UNION ALL

SELECT
    'fee_collection_clean',
    COUNT(*)
FROM dbo.fee_collection_clean;


-- 3. Check duplicate transaction IDs.
-- Expected: no rows, if transaction_id is intended to be unique.
SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM dbo.transactions_clean
GROUP BY transaction_id
HAVING COUNT(*) > 1;


-- 4. Check fee collection reconciliation.
-- Expected reconciliation_difference: 0.
SELECT
    SUM(fees_invoiced_ngn) AS total_invoiced,
    SUM(fees_collected_ngn) AS total_collected,
    SUM(outstanding_fees_ngn) AS total_outstanding,
    SUM(fees_invoiced_ngn)
        - SUM(fees_collected_ngn)
        - SUM(outstanding_fees_ngn) AS reconciliation_difference
FROM dbo.fee_collection_clean;


-- 5. Check transaction types.
SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(amount_ngn) AS total_amount
FROM dbo.transactions_clean
GROUP BY transaction_type
ORDER BY transaction_type;


-- 6. Check for NULL or blank values in key columns.
-- Expected: 0 in every column.
SELECT
    SUM(CASE WHEN transaction_id IS NULL OR transaction_id = '' THEN 1 ELSE 0 END) AS missing_transaction_id,
    SUM(CASE WHEN department IS NULL OR department = '' THEN 1 ELSE 0 END) AS missing_department,
    SUM(CASE WHEN account_category IS NULL OR account_category = '' THEN 1 ELSE 0 END) AS missing_account_category,
    SUM(CASE WHEN amount_ngn IS NULL THEN 1 ELSE 0 END) AS missing_amount
FROM dbo.transactions_clean;


-- 7. Check for negative or zero amounts.
-- Expected: no rows.
SELECT transaction_id, transaction_type, amount_ngn
FROM dbo.transactions_clean
WHERE amount_ngn <= 0;


-- 8. Check transaction dates agree with the financial month.
-- Expected: 0.
SELECT COUNT(*) AS date_month_mismatches
FROM dbo.transactions_clean
WHERE FORMAT(transaction_date, 'yyyy-MM') <> financial_month;


-- 9. Row-level fee reconciliation (totals alone can hide offsetting errors).
-- Expected: no rows.
SELECT financial_month, department,
       fees_invoiced_ngn - fees_collected_ngn - outstanding_fees_ngn AS row_difference
FROM dbo.fee_collection_clean
WHERE fees_invoiced_ngn - fees_collected_ngn - outstanding_fees_ngn <> 0;


-- 10. Check the grain of the budget and fee tables for duplicates.
-- Expected: no rows from either query.
SELECT financial_month, department, transaction_type, account_category,
       COUNT(*) AS duplicate_count
FROM dbo.budget_clean
GROUP BY financial_month, department, transaction_type, account_category
HAVING COUNT(*) > 1;

SELECT financial_month, department, COUNT(*) AS duplicate_count
FROM dbo.fee_collection_clean
GROUP BY financial_month, department
HAVING COUNT(*) > 1;
