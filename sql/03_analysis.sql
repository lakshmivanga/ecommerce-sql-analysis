USE EcommerceDB; 
GO
SELECT o.order_status, COUNT(DISTINCT o.order_id) AS orders_count,
SUM(oi.quantity * oi.item_price) AS gross_revenue 
FROM orders o JOIN order_items oi 
ON o.order_id = oi.order_id 
GROUP BY o.order_status 
ORDER BY gross_revenue DESC;

SELECT c.full_name, c.city, 
SUM(p.amount_paid) AS paid_total 
FROM customers c JOIN orders o 
ON c.customer_id = o.customer_id 
JOIN payments p ON o.order_id = p.order_id 
WHERE p.payment_status = 'Paid' 
GROUP BY c.full_name, c.city 
ORDER BY paid_total DESC;

SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;	

-- 4. Payment reconciliation: compare order item totals vs. payment amounts
WITH order_totals AS (
    SELECT
        o.order_id,
        o.order_status,
        SUM(oi.quantity * oi.item_price) AS items_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_status
)
SELECT
    ot.order_id,
    ot.order_status,
    p.payment_status,
    p.payment_method,
    ot.items_total,
    p.amount_paid,
    p.amount_paid - ot.items_total AS variance
FROM order_totals ot
LEFT JOIN payments p ON ot.order_id = p.order_id
ORDER BY ot.order_id;

-- 5. Customer ranking by paid spend using CTE + window function
WITH customer_spend AS (
    SELECT
        c.customer_id,
        c.full_name,
        c.city,
        COALESCE(SUM(CASE WHEN p.payment_status = 'Paid' THEN p.amount_paid END), 0) AS total_paid
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    LEFT JOIN payments p ON o.order_id = p.order_id
    GROUP BY c.customer_id, c.full_name, c.city
)
SELECT
    customer_id,
    full_name,
    city,
    total_paid,
    DENSE_RANK() OVER (ORDER BY total_paid DESC) AS spend_rank
FROM customer_spend
ORDER BY spend_rank, full_name;