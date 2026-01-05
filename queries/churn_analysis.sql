WITH last_order AS (
    SELECT
        customer_id,
        MAX(order_date) AS last_purchase_date
    FROM orders
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.customer_name,
    l.last_purchase_date,
    CURRENT_DATE - l.last_purchase_date AS days_since_last_purchase
FROM customers c
JOIN last_order l ON c.customer_id = l.customer_id
WHERE CURRENT_DATE - l.last_purchase_date > 90
ORDER BY days_since_last_purchase DESC;