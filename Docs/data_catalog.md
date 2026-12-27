# Data Catalog for Gold Layer

## Overview
The Gold Layer is the business-level data representation, structured to support analytical and reporting use cases. It consists of two **dimension views** and one **fact view**, built on top of the Silver tables.

---

### 1. **gold.dim_customers**
- **Purpose:** Stores customer details enriched with demographic and geographic data.
- **Grain:** One row per customer.
- **Columns:**

| Column Name     | Data Type   | Description                                                                                          |
|-----------------|-------------|------------------------------------------------------------------------------------------------------|
| customer_key    | BIGINT      | Surrogate key uniquely identifying each customer row. Generated when the view is queried.            |
| customer_id     | INT         | Unique numerical identifier assigned to each customer in the CRM (e.g., 11000).                      |
| customer_number | VARCHAR(50) | Alphanumeric identifier of the customer, used to join CRM and ERP data (e.g., 'AW00011000').         |
| first_name      | VARCHAR(50) | The customer's first name.                                                                           |
| last_name       | VARCHAR(50) | The customer's last name or family name.                                                             |
| country         | VARCHAR(50) | The customer's country of residence (e.g., 'Australia'), or 'n/a' if unknown.                        |
| marital_status  | VARCHAR(50) | The marital status of the customer ('Married', 'Single', or 'n/a' if unknown).                       |
| gender          | VARCHAR     | The gender of the customer ('Male', 'Female', 'n/a'). CRM value first, ERP value if CRM has none.    |
| birthdate       | DATE        | The customer's date of birth (e.g., 1971-10-06). NULL if the source date was in the future.          |
| create_date     | DATE        | The date when the customer record was created in the CRM.                                            |

---

### 2. **gold.dim_products**
- **Purpose:** Provides information about the products and their attributes.
- **Grain:** One row per current product. Older versions of a product are excluded.
- **Columns:**

| Column Name    | Data Type    | Description                                                                                         |
|----------------|--------------|-----------------------------------------------------------------------------------------------------|
| product_key    | BIGINT       | Surrogate key uniquely identifying each product row. Generated when the view is queried.            |
| product_id     | INT          | Unique identifier assigned to the product in the CRM.                                               |
| product_number | VARCHAR(50)  | Alphanumeric code representing the product (e.g., 'BK-R93R-62').                                    |
| product_name   | VARCHAR(100) | Descriptive name of the product, including details such as type, color, and size.                   |
| category_id    | VARCHAR(50)  | Identifier of the product's category, taken from the CRM product key (e.g., 'CO_RF').               |
| category       | VARCHAR(50)  | High-level classification of the product (e.g., 'Bikes', 'Components'). NULL for category 'CO_PE'.  |
| subcategory    | VARCHAR(50)  | More detailed classification within the category. NULL for category 'CO_PE'.                         |
| maintenance    | VARCHAR(50)  | Whether the product requires maintenance ('Yes', 'No'). NULL for category 'CO_PE'.                  |
| cost           | INT          | The cost of the product in whole currency units. 0 if the source value was missing.                 |
| product_line   | VARCHAR(50)  | The product line ('Mountain', 'Road', 'Touring', 'Other Sales', or 'n/a').                          |
| start_date     | DATE         | The date from which this version of the product is valid.                                           |

> Category 'CO_PE' (pedals, 7 products) does not exist in the ERP category file.

---

### 3. **gold.fact_sales**
- **Purpose:** Stores transactional sales data for analytical purposes.
- **Grain:** One row per product in an order.
- **Columns:**

| Column Name  | Data Type   | Description                                                                                            |
|--------------|-------------|--------------------------------------------------------------------------------------------------------|
| order_number | VARCHAR(50) | Alphanumeric identifier of the sales order (e.g., 'SO54496'). Repeats when an order has several items. |
| product_key  | BIGINT      | Surrogate key linking the sale to `gold.dim_products`.                                                 |
| customer_key | BIGINT      | Surrogate key linking the sale to `gold.dim_customers`.                                                |
| order_date   | DATE        | The date when the order was placed. NULL for 19 rows with an invalid source date.                      |
| ship_date    | DATE        | The date when the order was shipped to the customer.                                                   |
| due_date     | DATE        | The date when the order was due.                                                                       |
| sales_amount | INT         | Total value of the line item in whole currency units (quantity × price).                               |
| quantity     | INT         | Number of units of the product ordered.                                                                |
| price        | INT         | Price per unit in whole currency units.                                                                |
