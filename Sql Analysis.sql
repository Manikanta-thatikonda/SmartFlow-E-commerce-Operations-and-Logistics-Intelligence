
-- SmartFlow Capstone Project
## Create Database

CREATE DATABASE IF NOT EXISTS SmartFlow_DB;

-- Select the SmartFlow database
USE SmartFlow_DB;

-- Verify database creation
SHOW DATABASES;

#verify three tables

USE SmartFlow_DB;

SHOW TABLES;

#verify imported records

SELECT COUNT(*) AS total_records
FROM access_logs;

#verify all three tables

USE SmartFlow_DB;

SHOW TABLES;

-- Verify record counts

SELECT COUNT(*) AS main_orders_records
FROM smartflow_main_cleaned;

SELECT COUNT(*) AS access_logs_records
FROM access_logs;

SELECT COUNT(*) AS dictionary_records
FROM smartflow_data_dictionary;

#SQL Analysis
USE smartflow_db;

SHOW TABLES;

#verify first 10 records
USE smartflow_db;

SELECT *
FROM smartflow_main_cleaned
LIMIT 10;

#table structure

#order status analysis
SELECT
    `Order Status`,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY `Order Status`
ORDER BY total_records DESC;

#Delivery status analysis
SELECT
    `Delivery Status`,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY `Delivery Status`
ORDER BY total_records DESC;

#product status analysis
SELECT
    `Product Status`,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY `Product Status`
ORDER BY total_records DESC;

#Product Status values
SELECT DISTINCT `Product Status`
FROM smartflow_main_cleaned;

#first five records
SELECT *
FROM smartflow_data_dictionary
LIMIT 5;

SELECT *
FROM smartflow_data_dictionary
WHERE `ï»¿FIELDS` LIKE '%Product Status%';

#Shipping Mode Analysis
SELECT
    `Shipping Mode`,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY `Shipping Mode`
ORDER BY total_records DESC;

#sales analysis
SELECT
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(AVG(Sales), 2) AS average_sales
FROM smartflow_main_cleaned;

#Profitability Analysis
SHOW COLUMNS
FROM smartflow_main_cleaned
LIKE '%Profit%';

SHOW COLUMNS
FROM smartflow_main_cleaned
LIKE '%Discount%';

SELECT
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit,
    ROUND(AVG(`Order Item Profit Ratio`), 4) AS average_profit_ratio
FROM smartflow_main_cleaned;

#Discount Analysis
SELECT
    ROUND(SUM(`Order Item Discount`), 2) AS total_discount,
    ROUND(AVG(`Order Item Discount`), 2) AS average_discount,
    ROUND(AVG(`Order Item Discount Rate`), 4) AS average_discount_rate
FROM smartflow_main_cleaned;

#Regional Sales Analysis
SELECT
    `Order Region`,
    ROUND(SUM(Sales), 2) AS total_sales,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY `Order Region`
ORDER BY total_sales DESC;

#Product Category Analysis
SELECT
    `Category Name`,
    ROUND(SUM(Sales), 2) AS total_sales,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY `Category Name`
ORDER BY total_sales DESC;

#Shipping Mode vs Delivery Status
SELECT
    `Shipping Mode`,
    `Delivery Status`,
    COUNT(*) AS total_records
FROM smartflow_main_cleaned
GROUP BY
    `Shipping Mode`,
    `Delivery Status`
ORDER BY
    `Shipping Mode`,
    total_records DESC;
    
    #calculate delivery percentages
  SELECT
    `Shipping Mode`,
    `Delivery Status`,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY `Shipping Mode`),
        2
    ) AS percentage
FROM smartflow_main_cleaned
GROUP BY
    `Shipping Mode`,
    `Delivery Status`
ORDER BY
    `Shipping Mode`,
    percentage DESC;  
    
    #verification query
  SELECT
    `Shipping Mode`,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN `Delivery Status` = 'Late delivery'
            THEN 1 ELSE 0
        END
    ) AS late_delivery_records,
    ROUND(
        SUM(
            CASE
                WHEN `Delivery Status` = 'Late delivery'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM smartflow_main_cleaned
GROUP BY `Shipping Mode`
ORDER BY late_delivery_percentage DESC;  

#SQL analysis
SELECT
    COUNT(DISTINCT `Order Id`) AS total_orders,
    ROUND(
        SUM(order_profit),
        2
    ) AS total_order_profit
FROM (
    SELECT
        `Order Id`,
        MAX(`Order Profit Per Order`) AS order_profit
    FROM smartflow_main_cleaned
    GROUP BY `Order Id`
) AS order_level;

#Verify profit consistency
SELECT
    COUNT(*) AS orders_with_profit_variation
FROM (
    SELECT
        `Order Id`
    FROM smartflow_main_cleaned
    GROUP BY `Order Id`
    HAVING MIN(`Order Profit Per Order`)
        <> MAX(`Order Profit Per Order`)
) AS profit_check;

#profit variation
SELECT
    `Order Id`,
    COUNT(*) AS item_records,
    MIN(`Order Profit Per Order`) AS minimum_profit,
    MAX(`Order Profit Per Order`) AS maximum_profit
FROM smartflow_main_cleaned
GROUP BY `Order Id`
HAVING MIN(`Order Profit Per Order`)
    <> MAX(`Order Profit Per Order`)
ORDER BY `Order Id`
LIMIT 5;

SELECT
    `Order Id`,
    `Order Item Id`,
    `Order Profit Per Order`,
    `Order Item Profit Ratio`,
    Sales
FROM smartflow_main_cleaned
WHERE `Order Id` IN (2, 4, 5, 7, 8)
ORDER BY
    `Order Id`,
    `Order Item Id`;
    
    #Dataset's field definitions
  SELECT
    `ï»¿FIELDS`,
    DESCRIPTION
FROM smartflow_data_dictionary
WHERE `ï»¿FIELDS` IN (
    'Order Profit Per Order',
    'Order Item Profit Ratio',
    'Order Item Id',
    'Sales'
);
#Order Item IDs are unique
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Item Id`) AS unique_order_items,
    COUNT(*) - COUNT(DISTINCT `Order Item Id`) AS duplicate_item_ids
FROM smartflow_main_cleaned;

SELECT
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit
FROM smartflow_main_cleaned;

#Final main dataset validation
USE SmartFlow_DB;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Item Id`) AS unique_order_items,
    COUNT(DISTINCT `Order Id`) AS unique_orders,

    SUM(CASE WHEN `Order Id` IS NULL
        THEN 1 ELSE 0 END) AS missing_order_ids,

    SUM(CASE WHEN `Order Item Id` IS NULL
        THEN 1 ELSE 0 END) AS missing_order_item_ids,

    SUM(CASE WHEN Sales IS NULL
        THEN 1 ELSE 0 END) AS missing_sales,

    SUM(CASE WHEN `Order Profit Per Order` IS NULL
        THEN 1 ELSE 0 END) AS missing_profit

FROM smartflow_main_cleaned;

#Validate the three SQL tables
USE SmartFlow_DB;

SELECT 'Main Dataset' AS dataset_name,
       COUNT(*) AS total_records
FROM smartflow_main_cleaned

UNION ALL

SELECT 'Access Logs',
       COUNT(*)
FROM access_logs

UNION ALL

SELECT 'Data Dictionary',
       COUNT(*)
FROM smartflow_data_dictionary;