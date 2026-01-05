SELECT
    p.category,
    p.product_name,
    SUM(oi.quantity * oi.price) AS product_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category, p.product_name
ORDER BY product_revenue DESC;