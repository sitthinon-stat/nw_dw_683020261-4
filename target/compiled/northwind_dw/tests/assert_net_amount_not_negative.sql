-- ยอดขายสุทธิต้องไม่ติดลบ
select source_system, order_id, net_amount
from "northwind_db"."main_warehouse"."fact_sales"
where net_amount < 0