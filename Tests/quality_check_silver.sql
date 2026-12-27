-- Quality Check for CRM Customer Info Table
-- Check for Nulls or Duplicates in Primary key
-- Expectation: No Result
SELECT
cst_id,
COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;

-- Check for unwanted Spaces
-- Expectation: No Result
SELECT cst_firstname
FROM silver.crm_cust_info
WHERE cst_firstname != TRIM(cst_firstname);

SELECT cst_lastname
FROM silver.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname);

-- Data Standardization & Consistency Check
-- Expectation: Male, Female, n/a
SELECT DISTINCT cst_gndr
FROM silver.crm_cust_info;

-- Expectation: Single, Married (n/a if the source value is missing)
SELECT DISTINCT cst_marital_status
FROM silver.crm_cust_info;




-- Quality Check for CRM Product Info Table
-- Check for Nulls or Duplicates in Primary key
-- Expectation: No Result
SELECT
prd_id,
COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

-- Check for unwanted Spaces
-- Expectation: No Result
SELECT prd_nm
FROM silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

-- Check for Nulls or Negative numbers
-- Expectation: No Result
SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost IS NULL OR prd_cost < 0;

-- Data Standardization & Consistency Check
-- Expectation: Mountain, Road, Touring, Other Sales, n/a
SELECT DISTINCT prd_line
FROM silver.crm_prd_info;

-- Check for invalid dates (end date before start date)
-- Expectation: No Result
SELECT
*
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;

-- Check for more than one current version of a product
-- Expectation: No Result
SELECT
prd_key,
COUNT(*)
FROM silver.crm_prd_info
WHERE prd_end_dt IS NULL
GROUP BY prd_key
HAVING COUNT(*) > 1;

-- Check for categories missing from the ERP category table
-- Expectation: Only CO_PE (pedals, not present in the ERP source)
SELECT DISTINCT cat_id
FROM silver.crm_prd_info
WHERE cat_id NOT IN (SELECT id FROM silver.erp_px_cat_g1v2);




-- Quality Check for CRM Sales Info Table
-- Check for Duplicates (one row per order and product)
-- Expectation: No Result
SELECT
sls_ord_num,
sls_prd_key,
COUNT(*)
FROM silver.crm_sales_details
GROUP BY sls_ord_num, sls_prd_key
HAVING COUNT(*) > 1;

-- Check for missing order dates
-- Expectation: 19 (invalid in the source, set to NULL)
SELECT
COUNT(*)
FROM silver.crm_sales_details
WHERE sls_order_dt IS NULL;

-- Check for invalid date order
-- Expectation: No Result
SELECT
*
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt;

-- Sales = Quantity * Price
-- Negative, Zero or Null Sales are not allowed
-- Expectation: No Result
SELECT
sls_sales,
sls_quantity,
sls_price
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
    OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
    OR sls_sales <= 0 OR sls_quantity <= 0 OR sls_price <= 0
ORDER BY sls_sales, sls_quantity, sls_price;

-- Check for sales without a matching product or customer
-- Expectation: No Result
SELECT sls_prd_key
FROM silver.crm_sales_details
WHERE sls_prd_key IS NULL
    OR sls_prd_key NOT IN (SELECT prd_key FROM silver.crm_prd_info);

SELECT sls_cust_id
FROM silver.crm_sales_details
WHERE sls_cust_id IS NULL
    OR sls_cust_id NOT IN (SELECT cst_id FROM silver.crm_cust_info);




-- Quality Check for ERP Customer Info Table
-- Check for Nulls or Duplicates in Primary key
-- Expectation: No Result
SELECT
cid,
COUNT(*)
FROM silver.erp_cust_az12
GROUP BY cid
HAVING COUNT(*) > 1 OR cid IS NULL;

-- Check for ids that do not match a CRM customer
-- Expectation: No Result
SELECT cid
FROM silver.erp_cust_az12
WHERE cid NOT IN (SELECT cst_key FROM silver.crm_cust_info);

-- Check for invalid dates (birthdate in the future)
-- Expectation: No Result
SELECT
bdate
FROM silver.erp_cust_az12
WHERE bdate > CURRENT_DATE;

-- Data Standardization & Consistency Check
-- Expectation: Male, Female, n/a
SELECT DISTINCT gen
FROM silver.erp_cust_az12;




-- Quality Check for ERP Location Table
-- Check for Nulls or Duplicates in Primary key
-- Expectation: No Result
SELECT
cid,
COUNT(*)
FROM silver.erp_loc_a101
GROUP BY cid
HAVING COUNT(*) > 1 OR cid IS NULL;

-- Check for ids that do not match a CRM customer
-- Expectation: No Result
SELECT cid
FROM silver.erp_loc_a101
WHERE cid NOT IN (SELECT cst_key FROM silver.crm_cust_info);

-- Data Standardization & Consistency Check
-- Expectation: Full country names or n/a, no codes such as DE or US
SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry;




-- Quality Check for ERP Product Category Table
-- Check for Nulls or Duplicates in Primary key
-- Expectation: No Result
SELECT
id,
COUNT(*)
FROM silver.erp_px_cat_g1v2
GROUP BY id
HAVING COUNT(*) > 1 OR id IS NULL;

-- Check for unwanted Spaces
-- Expectation: No Result
SELECT
*
FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance);

-- Data Standardization & Consistency Check
-- Expectation: Yes, No
SELECT DISTINCT maintenance
FROM silver.erp_px_cat_g1v2;
