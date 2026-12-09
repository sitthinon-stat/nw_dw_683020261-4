
    
    

select
    customer_id as unique_field,
    count(*) as n_records

from "northwind_db"."main_warehouse"."dim_customer"
where customer_id is not null
group by customer_id
having count(*) > 1


