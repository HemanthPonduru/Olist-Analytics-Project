
-- Olist E-commerce Analytics Project
-- Analysis: Delivery Performance
-- Purpose: Understand delivery outcomes, delays and operational performance.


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


-- 4. Monthly delivery performance
-- Months with at least 500 delivered orders

SELECT
    strftime('%Y-%m', order_delivered_customer_date) AS delivery_month,
    COUNT(*) AS total_delivered,
    SUM(
        CASE
            WHEN julianday(order_delivered_customer_date)
                 > julianday(order_estimated_delivery_date)
            THEN 1
            ELSE 0
        END
    ) AS late_orders,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN julianday(order_delivered_customer_date)
                     > julianday(order_estimated_delivery_date)
                THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS late_percentage
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date != ''
GROUP BY delivery_month
HAVING COUNT(*) >= 500
ORDER BY late_percentage DESC;


-- 5. Compare on-time and late deliveries
-- Focus: February to May 2018
-- Negative durations are excluded from averages

SELECT
    strftime('%Y-%m', order_delivered_customer_date) AS delivery_month,

    CASE
        WHEN julianday(order_delivered_customer_date)
             > julianday(order_estimated_delivery_date)
        THEN 'Late'
        ELSE 'On time'
    END AS delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            CASE
                WHEN julianday(order_delivered_carrier_date)
                     >= julianday(order_purchase_timestamp)
                THEN julianday(order_delivered_carrier_date)
                     - julianday(order_purchase_timestamp)
            END
        ), 2
    ) AS avg_handling_days,

    ROUND(
        AVG(
            CASE
                WHEN julianday(order_delivered_customer_date)
                     >= julianday(order_delivered_carrier_date)
                THEN julianday(order_delivered_customer_date)
                     - julianday(order_delivered_carrier_date)
            END
        ), 2
    ) AS avg_transit_days

FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date != ''
AND order_delivered_carrier_date != ''
AND strftime('%Y-%m', order_delivered_customer_date)
    BETWEEN '2018-02' AND '2018-05'

GROUP BY delivery_month, delivery_status
ORDER BY delivery_month, delivery_status;
