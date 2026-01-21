
-- customers table
-- customers(customer_id PK, customer_name, region)

-- orders table
-- orders(order_id PK, customer_id FK, order_date, total_amount)

-- products table
-- products(product_id PK, product_name, category_id FK, price)

-- categories table
-- categories(category_id PK, category_name)

-- INNER JOIN: orders with customers
SELECT o.order_id, o.order_date, c.customer_name, c.region, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- LEFT JOIN: customers without orders
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Revenue per product
SELECT p.product_id, p.product_name, SUM(o.total_amount) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- Category-wise revenue
SELECT cat.category_name, SUM(o.total_amount) AS category_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
GROUP BY cat.category_name;

-- Sales in region X between dates Y and Z
SELECT c.region, SUM(o.total_amount) AS sales
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.region = 'East'
AND o.order_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY c.region;
