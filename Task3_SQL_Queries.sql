
-- TASK 3: SQL FOR DATA ANALYSIS
-- Database: Brazilian E-Commerce (Olist)

-- 1. SELECT
SELECT order_id, customer_id, order_status
FROM orders
LIMIT 10;

-- 2. WHERE
SELECT *
FROM orders
WHERE order_status = 'delivered'
LIMIT 10;

-- 3. ORDER BY
SELECT *
FROM orders
ORDER BY order_purchase_timestamp DESC
LIMIT 10;

-- 4. GROUP BY
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- 5. COUNT
SELECT COUNT(*) AS total_orders FROM orders;

-- 6. SUM
SELECT ROUND(SUM(payment_value), 2) AS total_payment
FROM order_payments;

-- 7. AVG
SELECT ROUND(AVG(payment_value), 2) AS average_payment
FROM order_payments;

-- 8. MIN and MAX
SELECT MIN(payment_value), MAX(payment_value)
FROM order_payments;

-- 9. INNER JOIN
SELECT c.customer_id, o.order_id
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- 10. LEFT JOIN
SELECT c.customer_id, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 11. RIGHT JOIN
SELECT o.order_id, c.customer_id
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id;

-- 12. JOIN ORDER ITEMS
SELECT o.order_id, oi.product_id, oi.price
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id;

-- 13. SUBQUERY: ABOVE AVERAGE PAYMENT
SELECT order_id, payment_value
FROM order_payments
WHERE payment_value > (
    SELECT AVG(payment_value) FROM order_payments
);

-- 14. SUBQUERY: ABOVE AVERAGE PRICE
SELECT product_id, price
FROM order_items
WHERE price > (
    SELECT AVG(price) FROM order_items
);

-- 15. SUBQUERY: CUSTOMERS WITH ORDERS
SELECT customer_id
FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders
);

-- 16. SUBQUERY: MAXIMUM PRICE
SELECT product_id, price
FROM order_items
WHERE price = (SELECT MAX(price) FROM order_items);

-- 17. CREATE CUSTOMER ORDERS VIEW
CREATE VIEW IF NOT EXISTS customer_orders AS
SELECT c.customer_id, c.customer_city, o.order_id, o.order_status
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- 18. DISPLAY VIEW
SELECT * FROM customer_orders LIMIT 10;

-- 19. CREATE PAYMENT SUMMARY VIEW
CREATE VIEW IF NOT EXISTS payment_summary AS
SELECT payment_type, COUNT(*) AS total_payments,
       ROUND(SUM(payment_value), 2) AS total_amount,
       ROUND(AVG(payment_value), 2) AS average_amount
FROM order_payments
GROUP BY payment_type;

-- 20. DISPLAY PAYMENT VIEW
SELECT * FROM payment_summary ORDER BY total_amount DESC;

-- 21. CREATE INDEXES
CREATE INDEX IF NOT EXISTS idx_orders_customer
ON orders(customer_id);

CREATE INDEX IF NOT EXISTS idx_order_items_order
ON order_items(order_id);

CREATE INDEX IF NOT EXISTS idx_order_items_product
ON order_items(product_id);

-- 22. QUERY EXECUTION PLAN
EXPLAIN QUERY PLAN
SELECT * FROM orders
WHERE customer_id = 'some_customer_id';
