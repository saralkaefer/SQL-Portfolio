-- 1. Overall completed-sales KPI
SELECT
    COUNT(DISTINCT o.order_id) AS completed_orders,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2) AS net_revenue
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status = 'Completed';

-- 2. Revenue by product category
SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2) AS net_revenue
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY net_revenue DESC;

-- 3. Top products by revenue using a window ranking
WITH product_revenue AS (
    SELECT
        p.product_name,
        ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2) AS net_revenue
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    JOIN products AS p ON p.product_id = oi.product_id
    WHERE o.status = 'Completed'
    GROUP BY p.product_name
)
SELECT
    product_name,
    net_revenue,
    RANK() OVER (ORDER BY net_revenue DESC) AS revenue_rank
FROM product_revenue;

-- 4. Monthly revenue and month-over-month growth
WITH monthly_revenue AS (
    SELECT
        substr(o.order_date, 1, 7) AS sales_month,
        ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2) AS net_revenue
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    JOIN products AS p ON p.product_id = oi.product_id
    WHERE o.status = 'Completed'
    GROUP BY sales_month
),
with_previous_month AS (
    SELECT
        sales_month,
        net_revenue,
        LAG(net_revenue) OVER (ORDER BY sales_month) AS previous_revenue
    FROM monthly_revenue
)
SELECT
    sales_month,
    net_revenue,
    previous_revenue,
    ROUND(
        100.0 * (net_revenue - previous_revenue) / NULLIF(previous_revenue, 0),
        2
    ) AS month_over_month_pct
FROM with_previous_month
ORDER BY sales_month;

-- 5. Repeat customers
SELECT
    c.customer_name,
    c.region,
    COUNT(o.order_id) AS completed_orders,
    ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2) AS total_spend
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name, c.region
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_spend DESC;
