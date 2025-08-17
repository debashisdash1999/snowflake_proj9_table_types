--  TASK 1: Permanent Tables
-- Use the demo warehouse
USE WAREHOUSE demo;

-- Create a database for sales data
CREATE OR REPLACE DATABASE sales_db;

-- Create a permanent table for sales data
CREATE OR REPLACE TABLE sales_data (
    order_id INTEGER,
    customer_id INTEGER,
    customer_name STRING,
    order_date DATE,
    product STRING,
    quantity INTEGER,
    price FLOAT,
    complete_address STRING
);

-- Create a named stage pointing to the S3 bucket
CREATE OR REPLACE STAGE s3_stage
URL='s3://snowflake-hands-on-data/sample_data_basic/sales_sample_data.csv'
CREDENTIALS = ( AWS_KEY_ID = 88888888888 
                AWS_SECRET_KEY = 88888888888
                );

-- Load data from the stage into the sales_data table
COPY INTO sales_data
FROM @s3_stage
FILE_FORMAT = (TYPE = 'CSV' FIELD_DELIMITER = ',' SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"');

-- Verify the data has been loaded correctly
SELECT * FROM sales_data;

-- Drop the created stage, table, and database
DROP TABLE IF EXISTS sales_data;
DROP STAGE IF EXISTS s3_stage;
DROP DATABASE IF EXISTS sales_db;



--  TASK 2: Temporary Tables 
-- Use the demo warehouse
USE WAREHOUSE demo;

-- Create a database for sales data
CREATE OR REPLACE DATABASE sales_db_temp;

-- Create a temporary table for sales data
CREATE OR REPLACE TEMPORARY TABLE temp_sales_data (
    order_id INTEGER,
    customer_id INTEGER,
    customer_name STRING,
    order_date DATE,
    product STRING,
    quantity INTEGER,
    price FLOAT,
    complete_address STRING
);

-- Create a named stage pointing to the S3 bucket
CREATE OR REPLACE STAGE s3_temp_stage
URL='s3://snowflake-hands-on-data/sample_data_basic/sales_sample_data.csv'
CREDENTIALS = ( AWS_KEY_ID = 8888888888888
                AWS_SECRET_KEY = 888888888888888888
                );

-- Load data from the stage into the temp_sales_data table
COPY INTO temp_sales_data
FROM @s3_temp_stage
FILE_FORMAT = (TYPE = 'CSV' FIELD_DELIMITER = ',' SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"');

-- Verify the data has been loaded correctly
SELECT * FROM temp_sales_data;

--Check after Logout and Relogin
SELECT * FROM temp_sales_data;



--  TASK 3: Transient Tables
-- Step 1: Use the demo warehouse
USE WAREHOUSE demo;

-- Step 2: Create a database for transient sales data
CREATE OR REPLACE DATABASE sales_db_transient;

-- Step 3: Create a transient table for sales data
CREATE OR REPLACE TRANSIENT TABLE transient_sales_data (
    order_id INTEGER,
    customer_id INTEGER,
    customer_name STRING,
    order_date DATE,
    product STRING,
    quantity INTEGER,
    price FLOAT,
    complete_address STRING
);

-- Step 4: Create a named stage pointing to the S3 bucket
CREATE OR REPLACE STAGE s3_transient_stage
URL='s3://snowflake-hands-on-data/sample_data_basic/sales_sample_data.csv'
CREDENTIALS = ( AWS_KEY_ID = 8888888888888888 
                AWS_SECRET_KEY = 88888888888888888
              );

-- Step 5: Load data from the stage into the transient_sales_data table
COPY INTO transient_sales_data
FROM @s3_transient_stage
FILE_FORMAT = (TYPE = 'CSV' FIELD_DELIMITER = ',' SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"');

-- Step 6: Verify that the data has been loaded correctly
SELECT * FROM transient_sales_data;



--  TASK 4: External Tables
-- Use the demo warehouse
USE WAREHOUSE demo;

-- Create a database for external sales data
CREATE OR REPLACE DATABASE sales_db_external;

-- Create an external stage pointing to the S3 bucket
CREATE OR REPLACE STAGE s3_stage
URL='s3://snowflake-hands-on-data/sample_data_basic/'
CREDENTIALS = ( AWS_KEY_ID = 88888888888888
                AWS_SECRET_KEY = 8888888888888888
              );

-- Create an external table for sales data
CREATE OR REPLACE EXTERNAL TABLE external_sales_data
LOCATION = @s3_stage
FILE_FORMAT = (TYPE = 'CSV' FIELD_DELIMITER = ',' SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"');

-- Query the external table to verify data access
SELECT * FROM external_sales_data;

-- Drop the external table, stage, and database
DROP EXTERNAL TABLE IF EXISTS external_sales_data;
DROP STAGE IF EXISTS s3_stage;
DROP DATABASE IF EXISTS sales_db_external;
