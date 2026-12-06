USE gamestop_db;

CREATE OR REPLACE VIEW current_inventory AS
SELECT s.store_name, p.product_name,
       p.category, i.quantity
FROM inventory i
JOIN store s ON i.store_id = s.store_id
JOIN products p ON i.product_id = p.product_id;

CREATE OR REPLACE VIEW customer_orders AS
SELECT c.first_name, c.last_name,
       o.order_id, o.order_date,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM customer c
JOIN customer_order o
ON c.customer_id = o.customer_id
JOIN order_item oi
ON o.order_id = oi.order_id
GROUP BY c.first_name, c.last_name,
         o.order_id, o.order_date;
