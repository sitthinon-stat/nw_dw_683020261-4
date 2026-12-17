
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
select source_system, order_id,
        quantity, unit_price
from "northwind_db"."main_warehouse"."fact_sales"
where quantity <= 0
  
  
      
    ) dbt_internal_test