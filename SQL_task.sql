SELECT * FROM internship_task.`sales.pp1_csv`;


SELECT customer_id, first_name, last_name, email
FROM customers
WHERE country = 'Australia'
ORDER BY last_name ASC;

-- 2. Aggregate with GROUP BY
SELECT country, COUNT(*) AS customer_count
FROM customers
GROUP BY country
ORDER BY customer_count DESC;

-- 3. INNER JOIN Example
SELECT o.order_id, c.first_name, c.last_name, o.order_date, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
WHERE o.shipping_cost > 500;

-- 4. LEFT JOIN Example
SELECT c.first_name, c.last_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.last_name;

-- 5. Subquery Example
SELECT first_name, last_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE total_amount > 1000
);

-- 6. Aggregate Functions (SUM, AVG)
SELECT product_id, SUM(quantity) AS total_sold, AVG(unit_price) AS avg_price
FROM order_items
GROUP BY product_id
ORDER BY total_sold DESC;

-- 7. Create a View
CREATE VIEW high_value_customers AS
SELECT c.customer_id, c.first_name, c.last_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING SUM(o.total_amount) > 5000;

-- 8. Optimize with Index
-- (MySQL/PostgreSQL syntax)
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
