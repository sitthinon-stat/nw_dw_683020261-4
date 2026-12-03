
    
    

select
    shipper_key as unique_field,
    count(*) as n_records

from "northwind_db"."main_warehouse"."dim_shipper"
where shipper_key is not null
group by shipper_key
having count(*) > 1


