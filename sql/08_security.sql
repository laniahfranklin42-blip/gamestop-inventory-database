CREATE ROLE IF NOT EXISTS 'gamestop_reader';

GRANT SELECT ON gamestop_db.current_inventory
TO 'gamestop_reader';

GRANT SELECT ON gamestop_db.customer_orders
TO 'gamestop_reader';
