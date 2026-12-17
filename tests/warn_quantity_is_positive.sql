{{ config(severity = 'warn') }}
select source_system, order_id,
        quantity, unit_price
from {{ ref('fact_sales') }}
where quantity <= 0