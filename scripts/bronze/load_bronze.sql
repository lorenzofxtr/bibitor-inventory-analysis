/*
=============================================================
Load: Bronze Tables
=============================================================
Purpose:
    Loads each CSV file into its bronze table.
    For every table: empty it (TRUNCATE), then load the file (BULK INSERT).
    Emptying first means the script can be re-run without duplicating rows.

Before running:
    - Run ddl_bronze.sql first.
    - Close the CSV files in Excel (an open file cannot be loaded).

BULK INSERT options (the same for every file):
    FORMAT = 'CSV'     understands quoted text (some names contain commas)
    FIRSTROW = 2       skips the header row
    FIELDQUOTE = '"'   text fields are wrapped in double quotes
    TABLOCK            faster load
*/

USE Bibitor;
GO

-- 1. Vendor invoices
TRUNCATE TABLE bronze.invoice_purchases;

BULK INSERT bronze.invoice_purchases
FROM 'C:\Users\loren\Documents\Carreira-Dados\bibitor\datasets\InvoicePurchases12312016.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', TABLOCK);


-- 2. Purchases (one row per item purchased, ~2.4 million rows)
TRUNCATE TABLE bronze.purchases;

BULK INSERT bronze.purchases
FROM 'C:\Users\loren\Documents\Carreira-Dados\bibitor\datasets\PurchasesFINAL12312016.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', TABLOCK);


-- 3. Sales
TRUNCATE TABLE bronze.sales;

BULK INSERT bronze.sales
FROM 'C:\Users\loren\Documents\Carreira-Dados\bibitor\datasets\SalesFINAL12312016.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', TABLOCK);


-- 4. Stock at the start of the year
TRUNCATE TABLE bronze.beg_inventory;

BULK INSERT bronze.beg_inventory
FROM 'C:\Users\loren\Documents\Carreira-Dados\bibitor\datasets\BegInvFINAL12312016.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', TABLOCK);


-- 5. Stock at the end of the year
TRUNCATE TABLE bronze.end_inventory;

BULK INSERT bronze.end_inventory
FROM 'C:\Users\loren\Documents\Carreira-Dados\bibitor\datasets\EndInvFINAL12312016.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', TABLOCK);


-- 6. Product catalogue and prices
TRUNCATE TABLE bronze.purchase_prices;

BULK INSERT bronze.purchase_prices
FROM 'C:\Users\loren\Documents\Carreira-Dados\bibitor\datasets\2017PurchasePricesDec.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', TABLOCK);
GO


-- Check: rows loaded must match rows expected
SELECT 'invoice_purchases' AS table_name, COUNT(*) AS rows_loaded, 5543 AS rows_expected FROM bronze.invoice_purchases
UNION ALL
SELECT 'purchases',       COUNT(*), 2372474 FROM bronze.purchases
UNION ALL
SELECT 'sales',           COUNT(*), 1048575 FROM bronze.sales
UNION ALL
SELECT 'beg_inventory',   COUNT(*), 206529  FROM bronze.beg_inventory
UNION ALL
SELECT 'end_inventory',   COUNT(*), 224489  FROM bronze.end_inventory
UNION ALL
SELECT 'purchase_prices', COUNT(*), 12261   FROM bronze.purchase_prices;
GO
