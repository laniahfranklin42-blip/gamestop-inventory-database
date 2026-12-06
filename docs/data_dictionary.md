# Data Dictionary

All ID fields use INT.
Primary keys are marked PK.
Foreign keys are marked FK.

## STORE
- store_id: INT, PK
- store_name: VARCHAR(100)
- location: VARCHAR(100)

## SUPPLIER
- supplier_id: INT, PK
- supplier_name: VARCHAR(100)

## PRODUCTS
- product_id: INT, PK
- product_name: VARCHAR(100)
- category: VARCHAR(50)
- price: DECIMAL(10,2)
- supplier_id: INT, FK

## INVENTORY
- inventory_id: INT, PK
- store_id: INT, FK
- product_id: INT, FK
- quantity: INT

## CUSTOMER
- customer_id: INT, PK
- first_name: VARCHAR(50)
- last_name: VARCHAR(50)
- email: VARCHAR(100), nullable

## EMPLOYEE
- employee_id: INT, PK
- employee_name: VARCHAR(100)
- store_id: INT, FK

## CUSTOMER_ORDER
- order_id: INT, PK
- customer_id: INT, FK
- store_id: INT, FK
- order_date: DATE

## ORDER_ITEM
- order_item_id: INT, PK
- order_id: INT, FK
- product_id: INT, FK
- quantity: INT
- unit_price: DECIMAL(10,2)
