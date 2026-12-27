# SQL Data Warehouse Project

## Overview

This project demonstrates the design and implementation of a modern **SQL-based Data Warehouse**, following industry-standard data engineering practices.

The objective is to consolidate sales data from two source systems (ERP and CRM), transform raw data into a structured and reliable format, and build a centralized data warehouse that supports efficient analytical querying and reporting.

## Project Architecture

The data warehouse follows a **Medallion Architecture**, consisting of three layers:

- **Bronze Layer:** Stores raw data ingested directly from CSV source files.
- **Silver Layer:** Cleans, standardizes, and transforms raw data, resolving data quality issues.
- **Gold Layer:** Contains business-ready data organized into a dimensional model (Star Schema) for analytical workloads.

## Project Requirements

### 1. Data Engineering

**Objective:** Build a modern data warehouse using SQL to consolidate sales data from ERP and CRM systems.

**Specifications:**

- **Data Sources:** Import data from two source systems (ERP and CRM) provided as CSV files.
- **Data Ingestion:** Load source data into the Bronze layer.
- **Data Quality:** Identify and resolve data quality issues, including missing values, duplicates, and inconsistent data.
- **Data Transformation:** Clean, standardize, and integrate data in the Silver layer.
- **Data Modeling:** Develop a business-ready dimensional model in the Gold layer using a Star Schema.
- **Scope:** Focus on the latest available dataset; historical data tracking and historization are not required.
- **Documentation:** Provide clear documentation of the architecture, data flow, and data model.

## Technologies Used

- **Database:** PostgreSQL
- **Language:** SQL
- **Data Sources:** CSV Files
- **Architecture:** Medallion Architecture (Bronze, Silver, Gold)
- **Data Modeling:** Star Schema

## Repository Structure

```text
sql-data-warehouse/
│
├── datasets/          # Source CSV datasets
│
├── scripts/
│   ├── bronze/        # Raw data ingestion
│   ├── silver/        # Data cleansing and transformation
│   └── gold/          # Analytical data models
│
├── docs/              # Project documentation
│
└── README.md
```

## License

This project is licensed under the [MIT License](LICENSE). You are free to use, modify, and distribute this project with proper attribution.
