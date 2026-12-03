
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_date_key
from "northwind_db"."main_warehouse"."fact_sales"
where order_date_key is null



  
  
      
    ) dbt_internal_test