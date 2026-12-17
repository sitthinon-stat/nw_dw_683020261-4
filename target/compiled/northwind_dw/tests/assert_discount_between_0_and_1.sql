select source_system, order_id, discount
from "northwind_db"."main_warehouse"."fact_sales"
where discount < 0
    or discount > 1