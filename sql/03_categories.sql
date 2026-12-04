-- 03_categories.sql
-- Business question 2: Which product categories and sellers generate most of the revenue?
--
-- Same definitions as 02_revenue.sql:
--   * Revenue = SUM(order_items.price), freight excluded
--   * Only delivered orders
--   * Category names are translated to English with category_translation
--
-- Techniques shown: multiple JOINs, LEFT JOIN, COALESCE, CTE,
--                   window functions SUM() OVER and RANK() OVER

-- 1) Top 10 categories by revenue, with share of total and cumulative share --
WITH cat AS (
    SELECT
        COALESCE(ct.product_category_name_english, 'unknown')   AS category,
        COUNT(DISTINCT o.order_id)                              AS orders,
        SUM(oi.price)                                           AS revenue
    FROM orders o
    JOIN order_items oi            ON oi.order_id = o.order_id
    JOIN products p                ON p.product_id = oi.product_id
    LEFT JOIN category_translation ct
                                   ON ct.product_category_name = p.product_category_name
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT
    RANK() OVER (ORDER BY revenue DESC)                          AS rnk,
    category,
    orders,
    ROUND(revenue, 2)                                            AS revenue,
    ROUND(100.0 * revenue / SUM(revenue) OVER (), 1)             AS revenue_share_pct,
    ROUND(100.0 * SUM(revenue) OVER (ORDER BY revenue DESC)
          / SUM(revenue) OVER (), 1)                             AS cumulative_share_pct
FROM cat
ORDER BY revenue DESC
LIMIT 10;


-- 2) How concentrated is revenue among sellers? (Pareto check) --------------
--    What share of total revenue comes from the top 10% of sellers?
WITH seller_rev AS (
    SELECT
        oi.seller_id,
        SUM(oi.price)                                           AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY oi.seller_id
),
ranked AS (
    SELECT
        seller_id,
        revenue,
        NTILE(10) OVER (ORDER BY revenue DESC)                  AS decile
    FROM seller_rev
)
SELECT
    decile,
    COUNT(*)                                                     AS sellers,
    ROUND(SUM(revenue), 2)                                       AS revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 1)   AS revenue_share_pct
FROM ranked
GROUP BY decile
ORDER BY decile;
-- decile 1 = top 10% of sellers by revenue
