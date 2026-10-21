-- 01_create_table.sql

CREATE DATABASE IF NOT EXISTS superstore_db;
USE superstore_db;

DROP TABLE IF EXISTS superstore;

CREATE TABLE superstore (
    row_id            INT PRIMARY KEY,
    order_id          VARCHAR(20),
    order_date        DATE,
    ship_date         DATE,
    ship_mode         VARCHAR(20),
    customer_id       VARCHAR(20),
    segment           VARCHAR(20),
    city              VARCHAR(50),
    state             VARCHAR(50),
    region            VARCHAR(20),
    product_id        VARCHAR(20),
    category          VARCHAR(30),
    sub_category      VARCHAR(30),
    product_name      VARCHAR(255),
    sales             DECIMAL(12,4),
    quantity          INT,
    discount          DECIMAL(4,2),
    profit            DECIMAL(12,4),
    order_year        INT,
    order_month       INT,
    month_name        VARCHAR(10),
    `year_month`      VARCHAR(10),
    ship_days         INT,
    profit_margin_pct DECIMAL(8,4)
);

-- Load the cleaned CSV 
LOAD DATA LOCAL INFILE 'C:/Projects/Superstorre-sales-dashboard/Data/Cleaned/Superstore_Cleaned.csv'
INTO TABLE superstore
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Verify the load
SELECT COUNT(*) AS total_rows FROM superstore;  