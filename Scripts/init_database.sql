-- Creates the datawarehouse database and its three schemas
CREATE DATABASE datawarehouse;
\c datawarehouse
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;
