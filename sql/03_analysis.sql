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