-- The following script loads data into the bronze layer of the data warehouse from CSV files, if ran again, the data will be appended to the existing data in the tables, resulting in duplicate records. To avoid duplicates, you can truncate the tables before running this script again.

COPY bronze.crm_cust_info
FROM '/home/ghotra/Projects/Data Warehouse/Datasets/source_crm/cust_info.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);


SELECT * FROM bronze.crm_cust_info;


COPY bronze.crm_prd_info
FROM '/home/ghotra/Projects/Data Warehouse/Datasets/source_crm/prd_info.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);


SELECT * FROM bronze.crm_prd_info;


COPY bronze.crm_sales_details
FROM '/home/ghotra/Projects/Data Warehouse/Datasets/source_crm/sales_details.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,        
    DELIMITER ','
);


SELECT * FROM bronze.crm_sales_details;


COPY bronze.erp_loc_a101
FROM '/home/ghotra/Projects/Data Warehouse/Datasets/source_erp/loc_a101.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);  


SELECT * FROM bronze.erp_loc_a101;


COPY bronze.erp_cust_az12
FROM '/home/ghotra/Projects/Data Warehouse/Datasets/source_erp/cust_az12.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
); 


SELECT * FROM bronze.erp_cust_az12;


COPY bronze.erp_px_cat_g1v2
FROM '/home/ghotra/Projects/Data Warehouse/Datasets/source_erp/px_cat_g1v2.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);


SELECT * FROM bronze.erp_px_cat_g1v2;

select count(*) from bronze.crm_cust_info;