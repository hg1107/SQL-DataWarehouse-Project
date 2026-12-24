# Layers:

### Bronze: Ingest
- Definition --> Raw, unprocessed data as is from source
- Objective --> Traceability and debugging
- Object type --> Tables
- Load Method --> Full load
- Transformation --> None
- Data Modelling --> None
- Target audience --> Data engineers


### Silver: Clean
- Definition --> Clean and standardized data
- Objective --> Prepare data for analysis
- Object type --> Tables
- Load Method --> Full load
- Transformation --> Data cleaning, standardization, normalization, enrichment, derived columns
- Data Modelling --> None
- Target audience --> Data Analysts, engineers


### Gold: Business
- Definition --> Business ready data
- Objective --> Provide data to be consumed for reporting and analytics
- Object type --> Views
- Load Method --> None
- Transformation --> Data integration, aggregation, business logic and rules
- Data Modelling --> start schema, aggregated objects, flat tables
- Target audience --> Data analysts, business users

<br><br>

# General Principles:
- Naming Convention --> snake_case
- Languages --> Use english for all names
- Avoid Words --> Not to use SQL reserved words as object names
