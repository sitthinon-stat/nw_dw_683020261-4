select
    id as order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    cast(discount as decimal(5,2)) as discount,
    status_id,
    cast(date_allocated as date) as date_allocated,
    purchase_order_id,
    inventory_id,
    'legacy'        as source_system           
from "northwind_db"."raw"."legacy_order_details"