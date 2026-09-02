-- SQL INDEX — 15 Practice Questions
-- A. Single-Column Index
-- 1. Create a single-column index on orders(order_date) to improve queries that filter orders by date.

create index idx_order_date on
orders(order_date);

-- 2. Create a single-column index on orders(customer_id) to improve customer-based order searches.
create index idx_customer_id on
orders(customer_id);

-- 3. Create a single-column index on products(category_id) to improve category-based product filtering.

create index idx_category_id on 
products(category_id);

-- 4. Create a single-column index on order_items(product_id) to improve product-level sales analysis.

create index idx_product_id on 
order_items(product_id);

-- 5. Create a single-column index on shipments(status) to improve shipment-status filtering.

create index idx_status on 
shipments(status);

-- B. Multi-Column / Composite Index

-- 6. Create a composite index on orders(customer_id, order_date) for queries that filter by customer and order date.

create index idx_customer_id_order_date on 
orders(customer_id, order_date);

-- 7. Create a composite index on order_items(order_id, product_id) to optimize queries joining order items with orders and products.

create index idx_order_id_product_id on 
order_items(order_id, product_id);

-- 8. Create a composite index on products(category_id, supplier_id) for queries filtering products by both category and supplier.

create index idx_category_id_supplier_id
on products(category_id, supplier_id);

-- 9. Create a composite index on orders(store_id, order_date) for store-wise sales analysis over a specific date range.

create index idx_store_id_order_date on 
orders(store_id, order_date);

-- 10. Create a composite index on orders(customer_id, store_id, order_date) and explain the leftmost-prefix rule.

create index idx_customer_id_store_id_order_date on
orders(customer_id, store_id, order_date);

-- C. Viewing Existing Indexes

-- 11. Display all indexes currently defined on the orders table.

show index from orders;

-- 12. Display all indexes on products and identify which columns are indexed.

show index from products;

-- D. Dropping Indexes

-- 14. Drop the single-column index created on orders(order_date) and verify that it has been removed.

drop index idx_order_date on orders;
