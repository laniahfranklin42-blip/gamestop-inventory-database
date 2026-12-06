USE gamestop_db;

-- Query 1: Display all products.
SELECT * FROM products;

-- Query 2: Which products cost less than $60?
SELECT * FROM products
WHERE price < 60;

-- Query 3: Sort products by price.
SELECT product_name, price
FROM products
ORDER BY price DESC;

-- Query 4: Which suppliers provide each product?
SELECT p.product_name, s.supplier_name
FROM products p
JOIN supplier s
ON p.supplier_id = s.supplier_id;

-- Query 5: What products are available at each store?
SELECT s.store_name, p.product_name, i.quantity
FROM inventory i
JOIN store s ON i.store_id = s.store_id
JOIN products p ON i.product_id = p.product_id;

-- Query 6: How many products are stocked at each store?
SELECT s.store_name, SUM(i.quantity) AS total_stock
FROM store s
JOIN inventory i ON s.store_id = i.store_id
GROUP BY s.store_id, s.store_name;

-- Query 7: What is the average product price?
SELECT ROUND(AVG(price),2) AS average_price
FROM products;

-- Query 8: Which customers placed multiple orders?
SELECT customer_id, COUNT(*) AS total_orders
FROM customer_order
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Query 9: Which products cost more than average?
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- Query 10: Which customers have missing emails?
SELECT * FROM customer
WHERE email IS NULL;

-- Query 11: Which products need restocking?
SELECT s.store_name, p.product_name, i.quantity
FROM inventory i
JOIN store s ON i.store_id = s.store_id
JOIN products p ON i.product_id = p.product_id
WHERE i.quantity < 5;

-- Query 12: What is the total recorded sales revenue?
SELECT SUM(quantity * unit_price) AS total_revenue
FROM order_item;
