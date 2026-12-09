SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    c.company,
    ROUND(SUM(f.net_amount), 2) AS revenue
FROM main_warehouse.fact_sales AS f
JOIN main_warehouse.dim_customer AS c
    ON f.customer_key = c.customer_key
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    c.company
ORDER BY revenue DESC
LIMIT 5;