
    
    

select
    date_key as unique_field,
    count(*) as n_records

from "northwind_db"."main_warehouse"."dim_date"
where date_key is not null
group by date_key
having count(*) > 1


