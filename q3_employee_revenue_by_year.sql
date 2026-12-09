SELECT
    concat_ws(' ', e.first_name, e.last_name) AS employee,
    d.year,
    ROUND(SUM(f.net_amount), 2) AS revenue
FROM main_warehouse.fact_sales AS f
JOIN main_warehouse.dim_employee AS e
    ON f.employee_key = e.employee_key
JOIN main_warehouse.dim_date AS d
    ON f.order_date_key = d.date_key
GROUP BY
    e.employee_key,
    e.first_name,
    e.last_name,
    d.year
ORDER BY employee, d.year;