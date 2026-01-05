WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        SUM(order_amount) AS total_revenue
    FROM orders
    GROUP BY 1
)
SELECT
    month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY month) AS previous_month_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month)) * 100.0 /
        LAG(total_revenue) OVER (ORDER BY month),
        2
    ) AS revenue_growth_percent
FROM monthly_revenue
ORDER BY month;