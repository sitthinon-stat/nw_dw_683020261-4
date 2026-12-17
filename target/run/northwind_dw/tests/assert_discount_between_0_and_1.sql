
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  select source_system, order_id, discount
from "northwind_db"."main_warehouse"."fact_sales"
where discount < 0
    or discount > 1
  
  
      
    ) dbt_internal_test