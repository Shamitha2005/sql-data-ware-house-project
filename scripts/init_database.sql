
/*
===============================================================================
                       CREATE DATABASE AND SCHEMAS
===============================================================================

Script Purpose:
    This script sets up the initial database structure by creating a dedicated
    database named DataWarehouse and organizing it into three schemas based
    on the Medallion Architecture.

Schemas:
    1. Bronze - Stores raw data extracted from source systems.
    2. Silver - Stores cleaned, transformed, and standardized data.
    3. Gold   - Stores business-ready data for reporting and analytics.

WARNING:
    - Ensure that a database named DataWarehouse does not already exist.
    - If the database already exists, the CREATE DATABASE statement will fail.
    - Make sure you have the necessary permissions before executing this script.

===============================================================================
*/

-- Switch to the master database
USE master;
GO

-- Create the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

-- Switch to the newly created DataWarehouse database
USE DataWarehouse;
GO

-- Create the Bronze schema for raw data
CREATE SCHEMA bronze;
GO

-- Create the Silver schema for cleaned and transformed data
CREATE SCHEMA silver;
GO

-- Create the Gold schema for business-ready analytical data
CREATE SCHEMA gold;
GO
