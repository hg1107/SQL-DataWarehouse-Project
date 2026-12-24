-- SQLBook: Markup
---
Create Database and Schemas
---

Script Purpose:
    This script creates a new database named 'DataWarehouse'. Additionally, the script sets up three schemas within the database: 'bronze', 'silver', and 'gold'.
-- SQLBook: Code
-- Active: 1792480199326@@localhost@5432@datawarehouse@public
CREATE DATABASE DataWarehouse;
-- SQLBook: Code
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;