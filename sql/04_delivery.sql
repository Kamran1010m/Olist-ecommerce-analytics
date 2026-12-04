-- 04_delivery.sql
-- Business question 3: How does delivery performance affect customer satisfaction?
--
-- Definitions:
--   * Only delivered orders with a known delivery date
--   * delivery_days = days from purchase to delivery to the customer
--   * delay_days    = actual delivery date - estimated delivery date
--                     (> 0 means late, <= 0 means on time or early)
--   * Some orders have more than one review, so the score is averaged per order first
--
-- Techniques shown: CTEs, date arithmetic (EXTRACT EPOCH), CASE WHEN bucketing,
--                   FILTER clause, conditional aggregation

-- 1) Overall delivery KPIs --------------------------------------------------
WITH d AS (
    SELECT
        order_id,
        EXTRACT(EPOCH FROM (order_delivered_customer_date - order_purchase_timestamp)) / 86400.0  AS delivery_days,
        order_delivered_customer_date::date - order_estimated_delivery_date::date                 AS delay_days
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
)
SELECT
    COUNT(*)                                                         AS delivered_orders,
    ROUND(AVG(delivery_days)::numeric, 1)                            AS avg_delivery_days,
    ROUND(100.0 * COUNT(*) FILTER (WHERE delay_days <= 0) / COUNT(*), 1) AS on_time_pct,
    ROUND(AVG(delay_days) FILTER (WHERE delay_days > 0), 1)          AS avg_days_late_when_late
FROM d;


-- 2) Review score by delivery delay bucket ---------------------------------
WITH d AS (
    SELECT
        order_id,
        order_delivered_customer_date::date - order_estimated_delivery_date::date AS delay_days
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
),
r AS (
    SELECT order_id, AVG(review_score) AS score
    FROM order_reviews
    GROUP BY order_id
),
b AS (
    SELECT
        CASE
            WHEN d.delay_days <= 0  THEN '1. On time / early'
            WHEN d.delay_days <= 3  THEN '2. 1-3 days late'
            WHEN d.delay_days <= 7  THEN '3. 4-7 days late'
            WHEN d.delay_days <= 14 THEN '4. 8-14 days late'
            ELSE                         '5. 15+ days late'
        END                                                         AS delay_bucket,
        r.score
    FROM d
    JOIN r ON r.order_id = d.order_id
)
SELECT
    delay_bucket,
    COUNT(*)                                                         AS orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)               AS share_of_orders_pct,
    ROUND(AVG(score), 2)                                             AS avg_review_score,
    ROUND(100.0 * COUNT(*) FILTER (WHERE score <= 2) / COUNT(*), 1)  AS low_score_pct   -- 1-2 stars
FROM b
GROUP BY delay_bucket
ORDER BY delay_bucket;
