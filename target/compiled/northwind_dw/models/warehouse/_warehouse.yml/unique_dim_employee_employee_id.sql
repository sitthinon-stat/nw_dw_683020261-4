
    
    

select
    employee_id as unique_field,
    count(*) as n_records

from "northwind_db"."main_warehouse"."dim_employee"
where employee_id is not null
group by employee_id
having count(*) > 1


