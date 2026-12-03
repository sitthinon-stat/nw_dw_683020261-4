
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        source_system as value_field,
        count(*) as n_records

    from "northwind_db"."main_warehouse"."fact_sales"
    group by source_system

)

select *
from all_values
where value_field not in (
    'current','legacy'
)



  
  
      
    ) dbt_internal_test