
    

    create  table
      "northwind_db"."main_warehouse"."fact_sales__dbt_tmp"
  
    
    as (
      with orders as (
    select * from "northwind_db"."main_staging"."stg_orders"
    union all
    select * from "northwind_db"."main_staging"."stg_legacy_orders"
),

order_details as (
    select * from "northwind_db"."main_staging"."stg_order_details"
    union all
    select * from "northwind_db"."main_staging"."stg_legacy_order_details"
)

select
    date_dim.date_key as order_date_key,
    customer.customer_key,
    employee.employee_key,
    product.product_key,
    coalesce(shipper.shipper_key, 0) as shipper_key,
    orders.source_system,
    orders.order_id,
    order_details.quantity,
    order_details.unit_price,
    order_details.discount,
    cast(
        order_details.quantity
        * order_details.unit_price
        * (1 - order_details.discount)
        as decimal(18, 4)
    ) as net_amount,
    order_details.status_id,
    order_details.date_allocated,
    order_details.purchase_order_id,
    order_details.inventory_id,
    orders.shipped_date,
    orders.paid_date,
    current_timestamp as insertion_timestamp
from orders
inner join order_details
    on orders.source_system = order_details.source_system
    and orders.order_id = order_details.order_id
inner join "northwind_db"."main_warehouse"."dim_date" as date_dim
    on orders.order_date = date_dim.full_date
inner join "northwind_db"."main_warehouse"."dim_customer" as customer
    on orders.customer_id = customer.customer_id
inner join "northwind_db"."main_warehouse"."dim_employee" as employee
    on orders.employee_id = employee.employee_id
inner join "northwind_db"."main_warehouse"."dim_product" as product
    on order_details.product_id = product.product_id
left join "northwind_db"."main_warehouse"."dim_shipper" as shipper
    on orders.shipper_id = shipper.shipper_id
    );
    
  