--1. Order Analysis
-- Find the number of orders by order status.
SELECT
    order_status,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY order_status
ORDER BY TotalOrders DESC;

--Calculate the percentage of each order status.
SELECT
    order_status,
    COUNT(*) AS TotalOrders,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER()
        AS DECIMAL(5,2)
    ) AS Percentage
FROM orders
GROUP BY order_status
ORDER BY Percentage DESC;

--monthly order trends.
SELECT
    YEAR(order_purchase_timestamp) AS OrderYear,
    MONTH(order_purchase_timestamp) AS OrderMonth,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY OrderYear, OrderMonth;

--number of orders delivered successfully.
SELECT
    COUNT(*) AS DeliveredOrders
FROM orders
WHERE order_status = 'delivered';

--orders that were cancelled.
SELECT
    COUNT(*) AS CancelledOrders
FROM orders
WHERE order_status = 'canceled';

--2. Revenue Analysis
--Calculate total product revenue.
SELECT
    SUM(price) AS TotalProductRevenue
FROM order_items;

--Calculate total freight revenue.
SELECT
    SUM(freight_value) AS TotalFreight
FROM order_items;

--total order value including freight.
SELECT
    SUM(price + freight_value) AS TotalOrderValue
FROM order_items;

--Find the average order value.
SELECT
    AVG(OrderTotal) AS AverageOrderValue
FROM (
    SELECT
        order_id,
        SUM(price + freight_value) AS OrderTotal
    FROM order_items
    GROUP BY order_id
) AS OrderSummary;

--monthly product revenue.
SELECT
    YEAR(o.order_purchase_timestamp) AS OrderYear,
    MONTH(o.order_purchase_timestamp) AS OrderMonth,
    SUM(oi.price) AS MonthlyRevenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY OrderYear, OrderMonth;

--3. Product Analysis
-- Find the top 10 best-selling products.
SELECT TOP 10
    p.product_id,
    p.product_category_name,
    COUNT(*) AS TotalSold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY TotalSold DESC;

--Find the top 10 product categories by sales.
SELECT TOP 10
    COALESCE(p.product_category_name, 'Unknown') AS Category,
    COUNT(*) AS TotalItemsSold,
    SUM(oi.price) AS TotalRevenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY TotalRevenue DESC;

--Find average product price by category.
SELECT
    COALESCE(p.product_category_name, 'Unknown') AS Category,
    AVG(oi.price) AS AveragePrice
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY AveragePrice DESC;

--Find the most expensive products.
SELECT TOP 10
    p.product_id,
    p.product_category_name,
    oi.price
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
ORDER BY oi.price DESC;

--4. Customer Analysis
--Find the top 10 cities by number of customers.
SELECT TOP 10
    customer_city,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY customer_city
ORDER BY TotalCustomers DESC;

---Find the top 10 states by number of customers.
SELECT TOP 10
    customer_state,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY customer_state
ORDER BY TotalCustomers DESC;

--Find customers who placed more than one order.
SELECT
    customer_id,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY TotalOrders DESC;

--Calculate total spending by customer.
SELECT TOP 10
    o.customer_id,
    SUM(oi.price + oi.freight_value) AS TotalSpending
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.customer_id
ORDER BY TotalSpending DESC;

--5. Payment Analysis
-- Find the most commonly used payment methods.
SELECT
    payment_type,
    COUNT(*) AS TotalTransactions
FROM payments
GROUP BY payment_type
ORDER BY TotalTransactions DESC;

--Calculate total payment value by payment method.
SELECT
    payment_type,
    SUM(payment_value) AS TotalPaymentValue
FROM payments
GROUP BY payment_type
ORDER BY TotalPaymentValue DESC;

--Find the average installment count by payment type.
SELECT
    payment_type,
    AVG(CAST(payment_installments AS DECIMAL(10,2))) AS AverageInstallments
FROM payments
GROUP BY payment_type
ORDER BY AverageInstallments DESC;

--6. Seller Analysis
-- Find the top 10 sellers by revenue.
SELECT TOP 10
    seller_id,
    SUM(price) AS TotalRevenue
FROM order_items
GROUP BY seller_id
ORDER BY TotalRevenue DESC;

--Find the number of products sold by each seller.
SELECT
    seller_id,
    COUNT(*) AS TotalItemsSold
FROM order_items
GROUP BY seller_id
ORDER BY TotalItemsSold DESC;

--7. Review Analysis
-- Find the distribution of review scores.
SELECT
    review_score,
    COUNT(*) AS TotalReviews
FROM reviews
GROUP BY review_score
ORDER BY review_score DESC;

--. Calculate the average review score.
SELECT
    AVG(CAST(review_score AS DECIMAL(5,2))) AS AverageReviewScore
FROM reviews;

--Find orders with low ratings (1 or 2).
SELECT
    review_score,
    COUNT(*) AS TotalLowRatings
FROM reviews
WHERE review_score IN (1, 2)
GROUP BY review_score;
