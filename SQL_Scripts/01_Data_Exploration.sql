CREATE DATABASE Ecommerce_Analysis;

USE Ecommerce_Analysis;

SELECT name
FROM sys.databases
WHERE name = 'Ecommerce_Analysis';

SELECT TOP 10 *
FROM customers;

SELECT TOP 10 *
FROM order_items;

SELECT TOP 10 *
FROM payments;

SELECT TOP 10 *
FROM reviews;

SELECT TOP 10 *
FROM sellers;

SELECT TOP 10 *
FROM category_translation;

DELETE FROM category_translation
WHERE product_category_name = 'product_category_name'
AND product_category_name_english = 'product_category_name_english';

USE Ecommerce_Analysis;

CREATE TABLE location
(
    geolocation_zip_code_prefix VARCHAR(10),
    geolocation_lat FLOAT NULL,
    geolocation_lng FLOAT NULL,
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);

SELECT TOP 5 *
FROM dbo.location;

SELECT COLUMN_NAME, IS_NULLABLE, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'location';

SELECT COUNT(*) AS TotalRecords
FROM dbo.location_raw;

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN geolocation_lat IS NULL THEN 1 ELSE 0 END) AS MissingLatitude,
    SUM(CASE WHEN geolocation_lng IS NULL THEN 1 ELSE 0 END) AS MissingLongitude
FROM dbo.location_raw;

SELECT TOP 10 *
FROM orders;

SELECT TOP 10 *
FROM products;

--Database exploration (EDA)

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

drop table employees;

--total records in each table
SELECT 'customers' AS TableName, COUNT(*) AS TotalRecords FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'location_raw', COUNT(*) FROM location_raw
UNION ALL
SELECT 'category_translation', COUNT(*) FROM category_translation;

--Explore Table Columns
SELECT *
FROM customers;

SELECT * 
FROM orders;

SELECT * 
FROM order_items;
