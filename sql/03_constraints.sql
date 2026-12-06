USE gamestop_db;

ALTER TABLE products
ADD FOREIGN KEY (supplier_id)
REFERENCES supplier(supplier_id),
ADD CHECK (price >= 0);

ALTER TABLE inventory
ADD FOREIGN KEY (store_id)
REFERENCES store(store_id),
ADD FOREIGN KEY (product_id)
REFERENCES products(product_id),
ADD UNIQUE (store_id, product_id),
ADD CHECK (quantity >= 0);

ALTER TABLE customer
ADD UNIQUE (email);

ALTER TABLE employee
ADD FOREIGN KEY (store_id)
REFERENCES store(store_id);

ALTER TABLE customer_order
ADD FOREIGN KEY (customer_id)
REFERENCES customer(customer_id),
ADD FOREIGN KEY (store_id)
REFERENCES store(store_id);

ALTER TABLE order_item
ADD FOREIGN KEY (order_id)
REFERENCES customer_order(order_id),
ADD FOREIGN KEY (product_id)
REFERENCES products(product_id),
ADD CHECK (quantity > 0),
ADD CHECK (unit_price >= 0);
