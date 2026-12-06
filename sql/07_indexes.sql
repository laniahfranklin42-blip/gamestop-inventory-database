USE gamestop_db;

CREATE INDEX idx_product_name
ON products(product_name);

CREATE INDEX idx_inventory_quantity
ON inventory(quantity);

CREATE INDEX idx_order_date
ON customer_order(order_date);
