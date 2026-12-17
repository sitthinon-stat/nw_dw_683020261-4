
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  with source_total as (
    select sum(quantity * unit_price * (1 - discount)) as amount
    from (
        select quantity, unit_price, discount
    from "northwind_db"."raw"."order_details"
        union all
        select quantity, unit_price, discount
        from "northwind_db"."raw"."legacy_order_details"
    )
),
warehouse_total as (
    select sum(net_amount) as amount from "northwind_db"."main_warehouse"."fact_sales"
)
select s.amount, w.amount, w.amount - s.amount as difference
from source_total s cross join warehouse_total w
where abs(w.amount - s.amount) > 0.01
  
  
      
    ) dbt_internal_test