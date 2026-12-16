--8. Advanced SQL Analysis
--Find the second-highest product price.
SELECT MAX(price) AS SecondHighestPrice
FROM order_items
WHERE price < (
    SELECT MAX(price)
    FROM order_items
);

--Find customers who never placed an order.
SELECT
    c.customer_id,
    c.customer_city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

--Find orders with a value greater than the average order value.
WITH OrderSummary AS (
    SELECT
        order_id,
        SUM(price) AS OrderValue
    FROM order_items
    GROUP BY order_id
)
SELECT
    order_id,
    OrderValue
FROM OrderSummary
WHERE OrderValue > (
    SELECT AVG(OrderValue)
    FROM OrderSummary
)
ORDER BY OrderValue DESC;
