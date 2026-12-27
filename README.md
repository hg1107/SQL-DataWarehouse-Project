# SQL Data Warehouse Project

A data warehouse in **PostgreSQL** that combines sales data from two source systems (CRM and ERP) into a clean **star schema**, ready for analysis.

![Data architecture](Docs/data_architecture.png)

## Architecture

The warehouse follows the **Medallion Architecture**:

| Layer      | Object type | What it does                                                             |
|------------|-------------|--------------------------------------------------------------------------|
| **Bronze** | Tables      | Loads the 6 CSV files as they are, using `COPY`                          |
| **Silver** | Tables      | Removes duplicates, fixes invalid values and standardizes codes          |
| **Gold**   | Views       | Joins CRM and ERP data into two dimensions and one fact                  |

Bronze and Silver are loaded by stored procedures (full load, truncate and insert). Gold is always up to date because it is made of views.

## Results

| Object               | Rows   |
|----------------------|--------|
| `gold.fact_sales`    | 60,398 |
| `gold.dim_customers` | 18,484 |
| `gold.dim_products`  | 295    |

Every sales row matches a customer and a product.

## Data Quality Issues Fixed

| Issue in the source                               | Rows   | Fix in the Silver layer                          |
|---------------------------------------------------|--------|--------------------------------------------------|
| Duplicate customers or missing customer ID        | 10     | Kept the latest record, dropped rows with no ID  |
| Product end date before start date                | 200    | Recalculated from the next version's start date  |
| Wrong, negative or missing sales and prices       | 35     | Recalculated using sales = quantity × price      |
| Invalid order dates                               | 19     | Set to NULL                                      |
| Birthdates in the future                          | 16     | Set to NULL                                      |
| ERP customer IDs with an extra `NAS` prefix       | 11,042 | Removed the prefix so they match the CRM         |

## Data Model

![Data model](Docs/data_model.png)

Every column is described in the [data catalog](Docs/data_catalog.md).

## How to Run

**You need:** PostgreSQL and a superuser role (`COPY` reads the files from the server).

1. Clone the repository:

   ```bash
   git clone https://github.com/hg1107/SQL-DataWarehouse-Project.git
   cd SQL-DataWarehouse-Project
   ```

2. Copy the CSV files to a folder the PostgreSQL server can read (Linux):

   ```bash
   sudo mkdir -p /srv/datawarehouse
   sudo cp -r Datasets /srv/datawarehouse/
   sudo chmod -R a+rX /srv/datawarehouse
   ```

3. Create the database, tables, procedures and views:

   ```bash
   export PGHOST=localhost PGUSER=postgres

   psql -d postgres -f Scripts/init_database.sql
   psql -d datawarehouse -f Scripts/Bronze/DDL.sql
   psql -d datawarehouse -f Scripts/Bronze/Load.sql
   psql -d datawarehouse -f Scripts/Silver/DDL.sql
   psql -d datawarehouse -f Scripts/Silver/data_cleaning.sql
   psql -d datawarehouse -f Scripts/Gold/DDL.sql
   ```

4. Load the data:

   ```bash
   psql -d datawarehouse -c "CALL bronze.load_bronze('/srv/datawarehouse/Datasets');"
   psql -d datawarehouse -c "CALL silver.load_silver();"
   ```

5. Run the quality checks. Each query has its expected result in a comment above it:

   ```bash
   psql -d datawarehouse -f Tests/quality_check_silver.sql
   psql -d datawarehouse -f Tests/quality_check_gold.sql
   ```

`Tests/quality_check.sql` runs on the raw Bronze data, so it is expected to find issues.

## Example Query

```sql
SELECT
    p.category,
    SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales f
JOIN gold.dim_products p
ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;
```

| category    | total_sales |
|-------------|-------------|
| Bikes       | 28,316,272  |
| Accessories | 700,262     |
| Clothing    | 339,716     |

## Repository Structure

```text
SQL-DataWarehouse-Project/
│
├── Datasets/
│   ├── source_crm/              # Customers, products, sales
│   └── source_erp/              # Birthdates, locations, categories
│
├── Diagrams/                    # Editable draw.io files
│
├── Docs/                        # Data catalog, naming conventions, diagrams
│
├── Scripts/
│   ├── init_database.sql        # Creates the database and schemas
│   ├── Bronze/                  # Raw tables and load procedure
│   ├── Silver/                  # Clean tables and cleaning procedure
│   └── Gold/                    # Star schema views
│
├── Tests/
│   ├── quality_check.sql        # Bronze checks
│   ├── quality_check_silver.sql
│   └── quality_check_gold.sql
│
├── LICENSE
└── README.md
```

## Documentation

- [Data catalog](Docs/data_catalog.md)
- [Naming conventions](Docs/naming_conventions.md)
- [Data flow](Docs/data_flow.png)
- [How the source tables connect](Docs/data_integration.png)
- [ETL methods used](Docs/ETL.png)

## Credits

Built by following the [SQL Data Warehouse project](https://github.com/DataWithBaraa/sql-data-warehouse-project) by **Baraa Khatib Salkini** ([Data With Baraa](https://www.youtube.com/@DataWithBaraa)). The datasets and project design come from his course. The original uses SQL Server; this version is written for PostgreSQL.

## License

Licensed under the [MIT License](LICENSE).
