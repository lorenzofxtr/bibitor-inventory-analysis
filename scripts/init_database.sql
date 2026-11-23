/*
=============================================================
Create Database and Schemas
=============================================================
Purpose:
    Creates the 'Bibitor' database and one schema per layer:
      - bronze: raw data, loaded as-is from the CSV files
      - silver: cleaned and standardised data
      - gold:   business-ready data for Power BI

Note:
    Run in SSMS connected to .\SQLEXPRESS.
    'USE Bibitor' before the CREATE SCHEMA statements is required;
    without it the schemas are created in master.
*/

USE master;
GO

CREATE DATABASE Bibitor;
GO

USE Bibitor;
GO

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
