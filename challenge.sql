-- challenge.sql
-- Tool Used:
-- This assignment was completed using VS Code + SQLTools with the SQLite driver.
-- Validation Steps:
--   - Each query was executed against bais_sqlite_lab.db
--   - Aggregates were checked by running smaller test queries
--   - JOIN logic validated by verifying row counts and sample outputs

------------------------------------------------------------
-- TASK 1 — Top 5 Customers by Total Spend
------------------------------------------------------------

-- Identify the five customers with the highest lifetime spend.
-- Line total = quantity * unit_price

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(oi.quantity * oi.unit_price)   AS total_spend
FROM customers   AS c
JOIN orders      AS o  ON o.customer_id = c.id
JOIN order_items AS oi ON oi.order_id   = o.id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;


------------------------------------------------------------
-- TASK 2 — Total Revenue by Product Category
------------------------------------------------------------

-- Sum item line totals grouped by product category

SELECT
    p.category AS category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items AS oi
JOIN orders      AS o ON o.id = oi.order_id
JOIN products    AS p ON p.id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- Optional variant: Delivered-only revenue
-- Uncomment if needed
/*
SELECT
    p.category AS category,
    SUM(oi.quantity * oi.unit_price) AS delivered_revenue
FROM order_items AS oi
JOIN orders      AS o ON o.id = oi.order_id
JOIN products    AS p ON p.id = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY delivered_revenue DESC;
*/


------------------------------------------------------------
-- TASK 3 — Employees Earning Above Their Department Average
------------------------------------------------------------

-- Compare each employee’s salary to their department’s average

SELECT
    e.first_name AS first_name,
    e.last_name AS last_name,
    d.name AS department_name,
    e.salary AS employee_salary,
    dept.avg_salary AS department_avg_salary
FROM employees AS e
JOIN departments AS d
    ON e.department_id = d.id
JOIN (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
) AS dept
    ON e.department_id = dept.department_id
WHERE e.salary > dept.avg_salary
ORDER BY department_name, employee_salary DESC;


------------------------------------------------------------
-- TASK 4 — Cities with the Most Loyal Customers
------------------------------------------------------------

-- 4a. Count of Gold loyalty customers per city

SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customer_count DESC, city ASC;


-- 4b. Loyalty distribution by city (Gold/Silver/Bronze)

SELECT
    city,
    SUM(CASE WHEN loyalty_level = 'Gold'   THEN 1 ELSE 0 END) AS gold_count,
    SUM(CASE WHEN loyalty_level = 'Silver' THEN 1 ELSE 0 END) AS silver_count,
    SUM(CASE WHEN loyalty_level = 'Bronze' THEN 1 ELSE 0 END) AS bronze_count,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY gold_count DESC, city ASC;
