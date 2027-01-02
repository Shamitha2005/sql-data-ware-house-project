
/*
==========================================================
Script Name  : Create Bronze Layer Tables
Layer        : Bronze
Purpose      : Create tables to store raw CRM and ERP data
==========================================================

This script:
1. Checks whether tables already exist.
2. Drops existing tables.
3. Creates new tables with the required columns.
4. Prepares the Bronze Layer for raw data ingestion.

WARNING:
Existing table data will be deleted when the tables are dropped.
==========================================================
*/


-- =============================================
-- CRM TABLES
-- =============================================


-- 1. CRM Customer Information
-- Purpose: Stores raw customer details from the CRM source.

IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;

CREATE TABLE bronze.crm_cust_info
(
    cst_id INT,
    cst_key NVARCHAR(50),
    cst_firstname NVARCHAR(50),
    cst_lastname NVARCHAR(50),
    cst_material_status NVARCHAR(50),
    cst_gndr NVARCHAR(50),
    cst_create_date DATE
);
GO


-- 2. CRM Product Information
-- Purpose: Stores raw product details from the CRM source.

IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;

CREATE TABLE bronze.crm_prd_info
(
    prd_id INT,
    prd_key NVARCHAR(50),
    prd_nm NVARCHAR(50),
    prd_cost INT,
    prd_line NVARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt DATETIME
);
GO


-- 3. CRM Sales Details
-- Purpose: Stores raw sales transaction details from the CRM source.

IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;

CREATE TABLE bronze.crm_sales_details
(
    sls_ord_num NVARCHAR(50),
    sls_prd_key NVARCHAR(50),
    sls_cust_id INT,
    sls_order_dt INT,
    sls_ship_dt INT,
    sls_due_dt INT,
    sls_Sales INT,
    sls_quantity INT,
    sls_price INT
);
GO


-- =============================================
-- ERP TABLES
-- =============================================


-- 4. ERP Customer Information
-- Purpose: Stores customer demographic details from ERP.

IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE bronze.erp_cust_az12;

CREATE TABLE bronze.erp_cust_az12
(
    cid NVARCHAR(50),
    bdate DATE,
    gen NVARCHAR(50)
);
GO


-- 5. ERP Location Information
-- Purpose: Stores customer country and location details from ERP.

IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE bronze.erp_loc_a101;

CREATE TABLE bronze.erp_loc_a101
(
    cid NVARCHAR(50),
    cntry NVARCHAR(50)
);
GO


-- 6. ERP Product Category Information
-- Purpose: Stores product category, subcategory,
-- and maintenance details from ERP.

IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE bronze.erp_px_cat_g1v2;

CREATE TABLE bronze.erp_px_cat_g1v2
(
    id NVARCHAR(50),
    cat NVARCHAR(50),
    subcat NVARCHAR(50),
    maintenance NVARCHAR(20)
);
GO


-- =============================================
-- END OF BRONZE TABLE CREATION
-- =============================================
