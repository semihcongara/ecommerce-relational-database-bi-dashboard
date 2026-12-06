-- ==========================================
-- STEP 05: DATA QUALITY CHECKS
-- ==========================================
-- Finds the gaps and inconsistencies that the later analyses must handle.
-- Duplicate and key checks follow in 06, 08 and 10.

-- 1. Missing timestamps in the order lifecycle, by order status
SELECT
    order_status,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE order_approved_at IS NULL)             AS missing_approval,
    COUNT(*) FILTER (WHERE order_delivered_carrier_date IS NULL)  AS missing_carrier_date,
    COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL) AS missing_customer_date
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 2. Timestamps in the wrong order (these rows are excluded from the duration analyses in 15-17)
SELECT
    COUNT(*) FILTER (WHERE order_approved_at < order_purchase_timestamp)
        AS approved_before_purchase,
    COUNT(*) FILTER (WHERE order_delivered_carrier_date < order_approved_at)
        AS carrier_before_approval,
    COUNT(*) FILTER (WHERE order_delivered_customer_date < order_delivered_carrier_date)
        AS customer_before_carrier
FROM orders;

-- 3. Delivered orders with no items or no payment record
SELECT
    COUNT(*) FILTER (
        WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.order_id = o.order_id)
    ) AS delivered_without_items,
    COUNT(*) FILTER (
        WHERE NOT EXISTS (SELECT 1 FROM order_payments op WHERE op.order_id = o.order_id)
    ) AS delivered_without_payment
FROM orders o
WHERE o.order_status = 'delivered';

-- 4. Out-of-range values
SELECT
    (SELECT COUNT(*) FROM order_items WHERE price <= 0)                  AS non_positive_prices,
    (SELECT COUNT(*) FROM order_items WHERE freight_value < 0)           AS negative_freight,
    (SELECT COUNT(*) FROM order_payments WHERE payment_value < 0)        AS negative_payments,
    (SELECT COUNT(*) FROM order_reviews WHERE review_score NOT BETWEEN 1 AND 5) AS invalid_review_scores;

-- 5. Products without a category
SELECT
    COUNT(*) AS total_products,
    COUNT(*) FILTER (WHERE product_category_name IS NULL) AS missing_category
FROM products;
