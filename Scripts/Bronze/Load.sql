-- Run from the repository root with: psql -d postgres -f Scripts/Bronze/Bronze_Load.sql
-- psql connects to datawarehouse below; \copy reads CSV files as the local user. */
-- This script appends CSV data to the bronze tables. Running it again will create
-- duplicate records unless you truncate the tables first.


\set ON_ERROR_STOP on
\connect datawarehouse

\copy bronze.crm_cust_info FROM 'Datasets/source_crm/cust_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',')
\copy bronze.crm_prd_info FROM 'Datasets/source_crm/prd_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',')
\copy bronze.crm_sales_details FROM 'Datasets/source_crm/sales_details.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',')
\copy bronze.erp_loc_a101 FROM 'Datasets/source_erp/LOC_A101.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',')
\copy bronze.erp_cust_az12 FROM 'Datasets/source_erp/CUST_AZ12.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',')
\copy bronze.erp_px_cat_g1v2 FROM 'Datasets/source_erp/PX_CAT_G1V2.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',')
