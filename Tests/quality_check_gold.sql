-- Quality Check for Customers Dimension
-- Check for Nulls or Duplicates in Surrogate key
-- Expectation: No Result
SELECT
customer_key,
COUNT(*)
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1 OR customer_key IS NULL;

-- Check for Duplicates created by the joins
-- Expectation: No Result
SELECT
customer_id,
COUNT(*)
FROM gold.dim_customers
GROUP BY customer_id
HAVING COUNT(*) > 1 OR customer_id IS NULL;

-- Data Standardization & Consistency Check
-- Expectation: Male, Female, n/a
SELECT DISTINCT gender
FROM gold.dim_customers;

-- Expectation: Full country names or n/a, no NULL
SELECT DISTINCT country
FROM gold.dim_customers
ORDER BY country;




-- Quality Check for Products Dimension
-- Check for Nulls or Duplicates in Surrogate key
-- Expectation: No Result
SELECT
product_key,
COUNT(*)
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1 OR product_key IS NULL;

-- Check for more than one current version of a product
-- Expectation: No Result
SELECT
product_number,
COUNT(*)
FROM gold.dim_products
GROUP BY product_number
HAVING COUNT(*) > 1 OR product_number IS NULL;

-- Check for products without a category
-- Expectation: 7 products, all CO_PE (pedals, not present in the ERP source)
SELECT
category_id,
COUNT(*)
FROM gold.dim_products
WHERE category IS NULL
GROUP BY category_id;




-- Quality Check for Sales Fact
-- Check for sales without a matching customer or product
-- Expectation: No Result
SELECT
f.order_number,
f.customer_key,
f.product_key
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.customer_key = c.customer_key
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
WHERE c.customer_key IS NULL OR p.product_key IS NULL;

-- Check that the joins did not add or drop any sales
-- Expectation: Both counts are equal
SELECT
(SELECT COUNT(*) FROM silver.crm_sales_details) AS silver_rows,
(SELECT COUNT(*) FROM gold.fact_sales) AS gold_rows;

-- Check for invalid date order
-- Expectation: No Result
SELECT
*
FROM gold.fact_sales
WHERE order_date > ship_date OR order_date > due_date;

-- Sales = Quantity * Price
-- Negative, Zero or Null Sales are not allowed
-- Expectation: No Result
SELECT
sales_amount,
quantity,
price
FROM gold.fact_sales
WHERE sales_amount != quantity * price
    OR sales_amount IS NULL OR quantity IS NULL OR price IS NULL
    OR sales_amount <= 0 OR quantity <= 0 OR price <= 0
ORDER BY sales_amount, quantity, price;
