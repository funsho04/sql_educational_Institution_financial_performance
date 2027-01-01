/*
PROJECT: Educational Institution Financial Performance Analysis – FY 2025
SCRIPT: 04 - Departmental Financial Performance
PLATFORM: Microsoft SQL Server (SSMS 22)
*/

-- Departmental revenue, expenses and operating surplus.
SELECT
    department,

    SUM(CASE
        WHEN transaction_type = 'Revenue'
        THEN amount_ngn ELSE 0
    END) AS total_revenue,

    SUM(CASE
        WHEN transaction_type = 'Expense'
        THEN amount_ngn ELSE 0
    END) AS total_expenses,

    SUM(CASE
        WHEN transaction_type = 'Revenue'
        THEN amount_ngn
        WHEN transaction_type = 'Expense'
        THEN -amount_ngn
        ELSE 0
    END) AS operating_surplus

FROM dbo.transactions_clean
GROUP BY department
ORDER BY operating_surplus DESC;
