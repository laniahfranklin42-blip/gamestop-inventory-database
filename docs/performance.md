# Database Performance

Indexes are created for:

- Product names
- Inventory quantities
- Order dates

These indexes support product searches, low-stock reports,
and order date filtering.

EXPLAIN can be used to inspect query execution plans.
Small datasets may not require an index scan.

Example:

EXPLAIN SELECT * FROM products
WHERE product_name = 'PlayStation 5';
