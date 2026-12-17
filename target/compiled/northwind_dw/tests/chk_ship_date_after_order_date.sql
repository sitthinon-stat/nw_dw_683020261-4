select f.order_id, d.full_date, f.shipped_date
from "northwind_db"."main_warehouse"."fact_sales" f
join "northwind_db"."main_warehouse"."dim_date" d
    on d.date_key = f.order_date_key
where f.shipped_date < d.full_date