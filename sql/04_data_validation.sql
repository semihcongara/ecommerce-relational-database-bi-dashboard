-- ==========================================
-- STEP 04: IMPORT VALIDATION (ROW COUNTS)
-- ==========================================
-- Confirms every table was fully loaded.
-- Expected counts are the row counts of the public Olist CSV files (header excluded);
-- together they make 1,550,922 records.

WITH row_counts AS (
    SELECT 'customers' AS table_name, COUNT(*) AS loaded_rows, 99441 AS expected_rows FROM customers
    UNION ALL SELECT 'orders',                       COUNT(*), 99441   FROM orders
    UNION ALL SELECT 'order_items',                  COUNT(*), 112650  FROM order_items
    UNION ALL SELECT 'order_payments',               COUNT(*), 103886  FROM order_payments
    UNION ALL SELECT 'order_reviews',                COUNT(*), 99224   FROM order_reviews
    UNION ALL SELECT 'products',                     COUNT(*), 32951   FROM products
    UNION ALL SELECT 'sellers',                      COUNT(*), 3095    FROM sellers
    UNION ALL SELECT 'geolocation',                  COUNT(*), 1000163 FROM geolocation
    UNION ALL SELECT 'product_category_translation', COUNT(*), 71      FROM product_category_translation
)

SELECT
    table_name,
    loaded_rows,
    expected_rows,
    loaded_rows = expected_rows AS fully_loaded
FROM row_counts

UNION ALL

SELECT
    'TOTAL',
    SUM(loaded_rows),
    SUM(expected_rows),
    SUM(loaded_rows) = SUM(expected_rows)
FROM row_counts;
