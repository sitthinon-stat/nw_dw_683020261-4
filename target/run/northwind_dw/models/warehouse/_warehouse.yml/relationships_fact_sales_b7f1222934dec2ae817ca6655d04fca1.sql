
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select employee_key as from_field
    from "northwind_db"."main_warehouse"."fact_sales"
    where employee_key is not null
),

parent as (
    select employee_key as to_field
    from "northwind_db"."main_warehouse"."dim_employee"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test