/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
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


-- Departmental margin, revenue share and expense ratio.
WITH Departmental AS (
    SELECT
        department,
        SUM(CASE WHEN transaction_type = 'Revenue'
                 THEN amount_ngn ELSE 0 END) AS total_revenue,
        SUM(CASE WHEN transaction_type = 'Expense'
                 THEN amount_ngn ELSE 0 END) AS total_expenses
    FROM dbo.transactions_clean
    GROUP BY department
)
SELECT
    department,
    total_revenue,
    total_expenses,
    total_revenue - total_expenses AS operating_surplus,
    ROUND(
        100.0 * (total_revenue - total_expenses)
        / NULLIF(total_revenue, 0), 2
    ) AS surplus_margin_percentage,
    ROUND(
        100.0 * total_revenue
        / NULLIF(SUM(total_revenue) OVER (), 0), 2
    ) AS revenue_share_percentage,
    ROUND(
        100.0 * total_expenses
        / NULLIF(total_revenue, 0), 2
    ) AS expense_ratio_percentage
FROM Departmental
ORDER BY operating_surplus DESC;


-- Per-student performance for the three teaching departments.
-- Enrolled students come from the fee collection dataset
-- (Primary 420, Junior Secondary 310, Senior Secondary 270; total 1,000).
WITH Departmental AS (
    SELECT
        department,
        SUM(CASE WHEN transaction_type = 'Revenue'
                 THEN amount_ngn ELSE 0 END) AS total_revenue,
        SUM(CASE WHEN transaction_type = 'Expense'
                 THEN amount_ngn ELSE 0 END) AS total_expenses
    FROM dbo.transactions_clean
    GROUP BY department
),
Enrolment AS (
    SELECT department, MAX(enrolled_students) AS enrolled_students
    FROM dbo.fee_collection_clean
    GROUP BY department
)
SELECT
    D.department,
    E.enrolled_students,
    ROUND(D.total_revenue / NULLIF(E.enrolled_students, 0), 2) AS revenue_per_student,
    ROUND(D.total_expenses / NULLIF(E.enrolled_students, 0), 2) AS expense_per_student,
    ROUND((D.total_revenue - D.total_expenses)
          / NULLIF(E.enrolled_students, 0), 2) AS surplus_per_student
FROM Departmental AS D
INNER JOIN Enrolment AS E
    ON D.department = E.department
ORDER BY surplus_per_student DESC;
