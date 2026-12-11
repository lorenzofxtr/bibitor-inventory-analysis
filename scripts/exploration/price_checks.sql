/*
===============================================================================
Exploration: Price checks (bronze layer)
===============================================================================
Purpose:
    Queries used to explore the Price column and the zero-cost purchase
    of Brand 2166 (The Macallan Double Cask 12).

Note:
    In bronze every column is text, so prices, quantities and dollars are
    converted with CAST before any comparison or calculation.
===============================================================================
*/

USE Bibitor;
GO

-- ============================================================================
-- 1. PO 11462: was Brand 2166 really bought at zero cost?
-- ----------------------------------------------------------------------------
-- Context:
--   Brand 2166 has Price 0 and PurchasePrice 0 in bronze.purchase_prices.
--   It was not in stock at the start of 2016 and came in through one
--   purchase order (PO 11462, 2016-08-02) with PurchasePrice 0 and Dollars 0.
--
-- Finding:
--   The invoice (2,437 units, $78,939.96, paid 2016-10-01) matches the sum
--   of all PO lines in bronze.purchases exactly. That sum includes the
--   420 Double Cask bottles at $0, so the vendor did not charge for them.
--   Likely a launch bonus. Why it was free: to confirm with accounting.
-- ============================================================================

-- 1a. The invoice for the PO
SELECT *
FROM bronze.invoice_purchases
WHERE PONumber = '11462';

-- 1b. What was in the PO, per product
SELECT
    Brand,
    Description,
    SUM(CAST(Quantity AS INT))          AS total_quantity,
    SUM(CAST(Dollars AS DECIMAL(10,2))) AS total_dollars
FROM bronze.purchases
WHERE PONumber = '11462'
GROUP BY Brand, Description;

-- 1c. PO total in purchases, to compare with the invoice
SELECT
    SUM(CAST(Quantity AS INT))          AS total_quantity,
    SUM(CAST(Dollars AS DECIMAL(10,2))) AS total_dollars
FROM bronze.purchases
WHERE PONumber = '11462';


-- ============================================================================
-- 2. Did prices change between the start and the end of the year?
-- ----------------------------------------------------------------------------
-- Finding:
--   1,740 of 6,603 products in both tables changed price (about 26%).
--   937 went up (avg +13.1%), 802 went down (avg -13.9%), overall +0.63%.
--   Brand 19138 is left out of the % because its price is 0 in beg.
--
-- Method:
--   Join beg and end on Store + Brand. Each product has one price in all
--   stores, so SELECT DISTINCT gives one row per product. The average is
--   taken per product in a CTE.
-- ============================================================================

-- 2a. How many products changed price (remove the WHERE to get the total)
SELECT COUNT(DISTINCT b.Brand) AS products
FROM bronze.beg_inventory b
JOIN bronze.end_inventory e
  ON b.Store = e.Store
 AND b.Brand = e.Brand
WHERE CAST(b.Price AS DECIMAL(10,2)) != CAST(e.Price AS DECIMAL(10,2));

-- 2b. How many went up / down, and by how much (change > 0 to < 0 for down)
WITH products AS (
    SELECT DISTINCT
        b.Brand,
        b.Price AS price_beg,
        e.Price AS price_end,
        (CAST(e.Price AS DECIMAL(10,2)) - CAST(b.Price AS DECIMAL(10,2)))
          / CAST(b.Price AS DECIMAL(10,2)) * 100 AS pct_change
    FROM bronze.beg_inventory b
    JOIN bronze.end_inventory e
      ON b.Store = e.Store
     AND b.Brand = e.Brand
    WHERE CAST(b.Price AS DECIMAL(10,2)) != CAST(e.Price AS DECIMAL(10,2))
      AND CAST(b.Price AS DECIMAL(10,2)) > 0
)
SELECT
    COUNT(*)        AS products,
    AVG(pct_change) AS avg_pct_change
FROM products
WHERE pct_change > 0;


-- ============================================================================
-- 3. Does the price list (purchase_prices) match the stock take prices?
-- ----------------------------------------------------------------------------
-- Finding:
--   beg vs price list: 2,667 of 8,094 products differ (33%).
--   end vs price list: 3,568 of 9,653 products differ (37%).
--   The price list matches neither, so it is likely from a different date.
-- ============================================================================

-- 3a. Products whose start-of-year price differs from the price list
--     (swap beg_inventory for end_inventory to check the end of the year)
SELECT DISTINCT
    b.Brand,
    b.Price AS price_beg,
    p.Price AS price_list
FROM bronze.beg_inventory b
JOIN bronze.purchase_prices p
  ON b.Brand = p.Brand
WHERE CAST(b.Price AS DECIMAL(10,2)) != CAST(p.Price AS DECIMAL(10,2))
  AND CAST(b.Price AS DECIMAL(10,2)) > 0;

-- 3b. Total products that match the price list (the denominator)
SELECT COUNT(DISTINCT b.Brand) AS products_beg
FROM bronze.beg_inventory b
JOIN bronze.purchase_prices p
  ON b.Brand = p.Brand;
