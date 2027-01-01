/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
SCRIPT: 00 - Create Database and Load Data
PLATFORM: Microsoft SQL Server (SSMS 22)

PURPOSE:
Create the project database and the three source tables, then load the
CSV files supplied in this repository so scripts 01-09 can be run in order.

BEFORE RUNNING:
1. Download/clone this repository.
2. Replace C:\Path\To\Repository in the BULK INSERT statements below with
   the folder path where you saved the repository, OR use the SSMS
   "Import Flat File" wizard on each CSV instead of the BULK INSERT block.
3. This script drops and recreates the three project tables, so re-running
   it reloads a clean copy of the dataset. It does not touch other tables.

NOTE: The dataset is synthetic, created for portfolio demonstration.
*/

IF DB_ID('Ambike_SQL_Project') IS NULL
    CREATE DATABASE Ambike_SQL_Project;
GO

USE Ambike_SQL_Project;
GO

SET DATEFORMAT mdy;  -- transaction_date in the CSV is M/D/YYYY
GO

DROP TABLE IF EXISTS dbo.transactions_clean;
DROP TABLE IF EXISTS dbo.budget_clean;
DROP TABLE IF EXISTS dbo.fee_collection_clean;
GO

CREATE TABLE dbo.transactions_clean (
    transaction_id   VARCHAR(20)   NOT NULL,
    transaction_date DATE          NOT NULL,
    financial_month  CHAR(7)       NOT NULL,  -- YYYY-MM
    department       VARCHAR(50)   NOT NULL,
    transaction_type VARCHAR(20)   NOT NULL,  -- Revenue / Expense
    account_category VARCHAR(60)   NOT NULL,
    gl_Account_code  VARCHAR(10)   NOT NULL,
    amount_ngn       DECIMAL(18,2) NOT NULL,
    payment_method   VARCHAR(30)   NOT NULL,
    reference        VARCHAR(20)   NOT NULL
);

CREATE TABLE dbo.budget_clean (
    financial_month   CHAR(7)       NOT NULL,
    department        VARCHAR(50)   NOT NULL,
    transaction_type  VARCHAR(20)   NOT NULL,
    account_category  VARCHAR(60)   NOT NULL,
    gl_account_code   VARCHAR(10)   NOT NULL,
    budget_amount_ngn DECIMAL(18,2) NOT NULL
);

CREATE TABLE dbo.fee_collection_clean (
    financial_month    CHAR(7)       NOT NULL,
    department         VARCHAR(50)   NOT NULL,
    enrolled_students  INT           NOT NULL,
    fees_invoiced_ngn  DECIMAL(18,2) NOT NULL,
    fees_collected_ngn DECIMAL(18,2) NOT NULL,
    outstanding_fees_ngn DECIMAL(18,2) NOT NULL
);
GO

-- Replace the folder path below with your local repository path.
BULK INSERT dbo.transactions_clean
FROM 'C:\Path\To\Repository\Educational_Institution_Financial_Analysis_SQL_Project\transactions_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, TABLOCK);

BULK INSERT dbo.budget_clean
FROM 'C:\Path\To\Repository\Educational_Institution_Financial_Analysis_SQL_Project\budget_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, TABLOCK);

BULK INSERT dbo.fee_collection_clean
FROM 'C:\Path\To\Repository\Educational_Institution_Financial_Analysis_SQL_Project\fee_collection_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, TABLOCK);
GO

-- Verify the load. Expected: 660 / 660 / 36.
SELECT 'transactions_clean' AS table_name, COUNT(*) AS total_rows FROM dbo.transactions_clean
UNION ALL
SELECT 'budget_clean', COUNT(*) FROM dbo.budget_clean
UNION ALL
SELECT 'fee_collection_clean', COUNT(*) FROM dbo.fee_collection_clean;
GO
