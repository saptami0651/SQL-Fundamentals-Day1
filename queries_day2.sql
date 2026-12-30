
-- SQL Fundamentals - Week 1 Day 2
-- Topic: SQL Joins - Combining Tables

-- 1. INNER JOIN
SELECT
    customers.customer_name,
    customers.city,
    orders.product,
    orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;


-- 2. LEFT JOIN
SELECT
    customers.customer_name,
    customers.city,
    orders.product,
    orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;


-- 3. RIGHT JOIN
SELECT
    customers.customer_name,
    customers.city,
    orders.product,
    orders.amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;


-- 4. FULL OUTER JOIN
SELECT
    customers.customer_name,
    customers.city,
    orders.product,
    orders.amount
FROM customers
FULL OUTER JOIN orders
ON customers.customer_id = orders.customer_id;


-- 5. SELF JOIN
SELECT
    A.customer_name AS Customer1,
    B.customer_name AS Customer2,
    A.city
FROM customers A
JOIN customers B
ON A.city = B.city
WHERE A.customer_id < B.customer_id;


-- 6. INNER JOIN USING TABLE ALIASES
SELECT
    c.customer_name,
    c.city,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;


-- 7. COUNT ORDERS USING GROUP BY
SELECT
    c.customer_name,
    COUNT(o.order_id) AS Total_Orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 8. REMOVE DUPLICATE RESULTS USING DISTINCT
SELECT DISTINCT
    c.customer_name,
    c.city
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;
