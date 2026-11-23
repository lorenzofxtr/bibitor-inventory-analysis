# Datasets

The CSV files are not stored in this repository (the largest is ~400 MB, above GitHub's file size limit).

**Source:** [Inventory Analysis Case Study on Kaggle](https://www.kaggle.com/datasets/bhanupratapbiswas/inventory-analysis-case-study) (Apache 2.0 licence).
Download the ZIP and extract the CSVs into this folder.

| File | Rows | Contents |
|---|---|---|
| BegInvFINAL12312016.csv | ~206k | Stock on hand per store at 1 Jan 2016 |
| EndInvFINAL12312016.csv | ~224k | Stock on hand per store at 31 Dec 2016 |
| PurchasesFINAL12312016.csv | ~2.37M | Purchases per item: vendor, PO, receiving, invoice and payment dates |
| InvoicePurchases12312016.csv | ~5.5k | Vendor invoices, including freight |
| SalesFINAL12312016.csv | 1,048,575 | Sales per item |
| 2017PurchasePricesDec.csv | ~12k | Product catalogue and prices |

## Known data quality issue

`SalesFINAL12312016.csv` has exactly 1,048,576 lines (including the header), which is Excel's row limit.
The file was truncated at the source: sales only cover January and part of February 2016,
while purchases cover the full year.
