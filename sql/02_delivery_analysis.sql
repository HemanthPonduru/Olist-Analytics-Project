-- Olist E-commerce Analytics Project
-- Analysis: Delivery Performance
-- Purpose: Understand delivery outcomes and delays.

-- 1. Order count by delivery status

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- 2. Average delivery time in days

SELECT
    ROUND(
        AVG(
            julianday(order_delivered_customer_date)
            - julianday(order_purchase_timestamp)
        ), 2
    ) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date != '';


-- 3. Delivery performance categories

SELECT
    CASE
        WHEN delay_days <= 0 THEN 'On time'
        WHEN delay_days <= 7 THEN '1-7 days late'
        WHEN delay_days <= 30 THEN '8-30 days late'
        ELSE 'Over 30 days late'
    END AS delivery_category,
    COUNT(*) AS total_orders
FROM (
    SELECT
        julianday(order_delivered_customer_date)
        - julianday(order_estimated_delivery_date) AS delay_days
    FROM orders
    WHERE order_status = 'delivered'
    AND order_delivered_customer_date != ''
)
GROUP BY delivery_category
ORDER BY total_orders DESC;