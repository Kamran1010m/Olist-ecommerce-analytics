-- 02_revenue.sql
-- Business question 1: How do monthly revenue, order count and average order value (AOV) change over time?
--
-- Definitions used in this project:
--   * Revenue  = SUM(order_items.price)  -> product revenue, freight excluded
--   * Only orders with order_status = 'delivered' are counted
--   * Month    = month of order_purchase_timestamp
--
-- Techniques shown: JOIN, CTE (WITH), DATE_TRUNC, window function LAG(), CASE/NULLIF

-- 1) Overall KPIs ------------------------------------------------------------
SELECT
    COUNT(DISTINCT o.order_id)                                   AS delivered_orders,
    ROUND(SUM(oi.price), 2)                                      AS total_revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2)         AS avg_order_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';


-- 2) Monthly revenue, orders, AOV and month-over-month growth ---------------
WITH monthly AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp)::date    AS month,
        COUNT(DISTINCT o.order_id)                               AS orders,
        SUM(oi.price)                                            AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT
    month,
    orders,
    ROUND(revenue, 2)                                            AS revenue,
    ROUND(revenue / orders, 2)                                   AS avg_order_value,
    ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
          / NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 1)    AS revenue_mom_pct
FROM monthly
ORDER BY month;

-- Note: the first months (2016) and the last month (2018-09/10) have very few orders.
-- Mention this as a data limitation instead of reading them as real trends.
