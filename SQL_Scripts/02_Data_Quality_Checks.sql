--Data Cleaning using SQL
--Checking NULL values in customers

SELECT COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END)AS Missing_customer_id,
    SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END)AS Missing_customer_unique_id,
    SUM(CASE WHEN customer_zip_code_prefix IS NULL THEN 1 ELSE 0 END)AS Missing_customer_zip_code_prefix,
    SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END)AS Missing_customer_city,
    SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END)AS Missing_customer_state 
FROM Customers;

--Check NULL values in orders
SELECT
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS MissingOrderID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS MissingCustomerID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS MissingStatus,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS MissingOrderDate
FROM orders;

--Check duplicate customers
SELECT 
    Customer_id,
    COUNT(*) AS DuplicateCount
FROM Customers
GROUP BY Customer_id
HAVING COUNT(*) > 1;

--Check duplicate orders
SELECT
    order_id,
    COUNT(*) AS DuplicateCount
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

--Check product data

SELECT 
     COUNT(*) AS Total_Products,
SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END)AS Missing_product_id,
SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END)AS Missing_product_name,
SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END)AS Missing_product_name_length,
SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END)AS Missing_product_weight_g
FROM Products;

--Payment data quality

SELECT
    COUNT(*) AS TotalPayments,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS MissingOrderID,
    SUM(CASE WHEN payment_type IS NULL THEN 1 ELSE 0 END) AS MissingPaymentType,
    SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS MissingPaymentValue
FROM payments;

--checking  payment types
SELECT Payment_type,
     COUNT(*) AS TotalTransactions
FROM Payments
GROUP BY Payment_type
ORDER BY TotalTransactions DESC;

--Check the Sellers table
SELECT
    COUNT(*) AS TotalSellers,
    SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS MissingSellerID,
    SUM(CASE WHEN seller_city IS NULL THEN 1 ELSE 0 END) AS MissingCity,
    SUM(CASE WHEN seller_state IS NULL THEN 1 ELSE 0 END) AS MissingState
FROM sellers;

--check duplicate seller IDs
SELECT
    seller_id,
    COUNT(*) AS DuplicateCount
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

--Check the Reviews table
SELECT
    COUNT(*) AS TotalReviews,
    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS MissingReviewID,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS MissingOrderID,
    SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS MissingReviewScore
FROM reviews;

--check the review score distribution
SELECT
    review_score,
    COUNT(*) AS TotalReviews
FROM reviews
GROUP BY review_score
ORDER BY review_score;

--Check Order Items,one order can contain multiple products so we check from both order_id and order_item _id
SELECT
    order_id,
    order_item_id,
    COUNT(*) AS DuplicateCount
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

--Check the Order Items table
SELECT * FROM order_items

SELECT 
    COUNT(*)AS Total_order_item,
SUM(CASE WHEN ORDER_ID IS NULL THEN 1 ELSE 0 END) AS Missing_order_id,
SUM(CASE WHEN Product_iD IS NULL THEN 1 ELSE 0 END)AS Missing_Product_id,
SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END)ASMissing_seller_id ,
SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END)AS Missing_price,
SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END)AS Missing_fright_value
FROM order_items;
    
--Check duplicate order items
SELECT
    order_id,
    order_item_id,
    COUNT(*) AS DuplicateCount
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;
