-- SQL Fundamentals: Week 1 Day 1

-- Query 1
SELECT * FROM sales;

-- Query 2
SELECT customer_name, product
FROM sales;

-- Query 3
SELECT *
FROM sales
WHERE amount > 20000;

-- Query 4: AND
SELECT *
FROM sales
WHERE city = 'Bengaluru'
AND amount > 10000;

-- Query 5: OR
SELECT *
FROM sales
WHERE city = 'Bengaluru'
OR city = 'Mysuru';

-- Query 6: NOT
SELECT *
FROM sales
WHERE NOT city = 'Bengaluru';

-- Query 7: LIKE
SELECT *
FROM sales
WHERE customer_name LIKE 'R%';

-- Query 8: IN
SELECT *
FROM sales
WHERE city IN ('Bengaluru', 'Chennai', 'Mysuru');

-- Query 9: BETWEEN
SELECT *
FROM sales
WHERE amount BETWEEN 10000 AND 50000;

-- Query 10: IS NULL
SELECT *
FROM sales
WHERE customer_name IS NULL;
