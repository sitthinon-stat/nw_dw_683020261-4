select
    id as order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    cast(discount as decimal(10,4)) as discount,
    status_id,
    cast(date_allocated as date) as date_allocated,
    purchase_order_id,
    inventory_id,
    'current' as source_system
from {{ source('raw', 'order_details') }}