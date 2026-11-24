/*
=============================================================
DDL: Bronze Tables
=============================================================
Purpose:
    Creates the bronze tables, one per CSV file.
    Every column is NVARCHAR on purpose: bronze keeps the raw data
    exactly as it arrives, so the load never fails because of a type.
    Proper data types are defined later, in the silver layer.

    Re-runnable: drops each table first if it already exists.
*/

USE Bibitor;
GO

DROP TABLE IF EXISTS bronze.invoice_purchases;
CREATE TABLE bronze.invoice_purchases (
    VendorNumber    NVARCHAR(50),
    VendorName      NVARCHAR(100),
    InvoiceDate     NVARCHAR(50),
    PONumber        NVARCHAR(50),
    PODate          NVARCHAR(50),
    PayDate         NVARCHAR(50),
    Quantity        NVARCHAR(50),
    Dollars         NVARCHAR(50),
    Freight         NVARCHAR(50),
    Approval        NVARCHAR(100)
);
GO

DROP TABLE IF EXISTS bronze.purchases;
CREATE TABLE bronze.purchases (
    InventoryId     NVARCHAR(100),
    Store           NVARCHAR(50),
    Brand           NVARCHAR(50),
    Description     NVARCHAR(200),
    Size            NVARCHAR(50),
    VendorNumber    NVARCHAR(50),
    VendorName      NVARCHAR(100),
    PONumber        NVARCHAR(50),
    PODate          NVARCHAR(50),
    ReceivingDate   NVARCHAR(50),
    InvoiceDate     NVARCHAR(50),
    PayDate         NVARCHAR(50),
    PurchasePrice   NVARCHAR(50),
    Quantity        NVARCHAR(50),
    Dollars         NVARCHAR(50),
    Classification  NVARCHAR(50)
);
GO

DROP TABLE IF EXISTS bronze.sales;
CREATE TABLE bronze.sales (
    InventoryId     NVARCHAR(100),
    Store           NVARCHAR(50),
    Brand           NVARCHAR(50),
    Description     NVARCHAR(200),
    Size            NVARCHAR(50),
    SalesQuantity   NVARCHAR(50),
    SalesDollars    NVARCHAR(50),
    SalesPrice      NVARCHAR(50),
    SalesDate       NVARCHAR(50),
    Volume          NVARCHAR(50),
    Classification  NVARCHAR(50),
    ExciseTax       NVARCHAR(50),
    VendorNo        NVARCHAR(50),
    VendorName      NVARCHAR(100)
);
GO

DROP TABLE IF EXISTS bronze.beg_inventory;
CREATE TABLE bronze.beg_inventory (
    InventoryId     NVARCHAR(100),
    Store           NVARCHAR(50),
    City            NVARCHAR(100),
    Brand           NVARCHAR(50),
    Description     NVARCHAR(200),
    Size            NVARCHAR(50),
    onHand          NVARCHAR(50),
    Price           NVARCHAR(50),
    startDate       NVARCHAR(50)
);
GO

DROP TABLE IF EXISTS bronze.end_inventory;
CREATE TABLE bronze.end_inventory (
    InventoryId     NVARCHAR(100),
    Store           NVARCHAR(50),
    City            NVARCHAR(100),
    Brand           NVARCHAR(50),
    Description     NVARCHAR(200),
    Size            NVARCHAR(50),
    onHand          NVARCHAR(50),
    Price           NVARCHAR(50),
    endDate         NVARCHAR(50)
);
GO

DROP TABLE IF EXISTS bronze.purchase_prices;
CREATE TABLE bronze.purchase_prices (
    Brand           NVARCHAR(50),
    Description     NVARCHAR(200),
    Price           NVARCHAR(50),
    Size            NVARCHAR(50),
    Volume          NVARCHAR(50),
    Classification  NVARCHAR(50),
    PurchasePrice   NVARCHAR(50),
    VendorNumber    NVARCHAR(50),
    VendorName      NVARCHAR(100)
);
GO
