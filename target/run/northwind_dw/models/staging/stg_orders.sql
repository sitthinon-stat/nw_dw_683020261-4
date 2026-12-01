
  
  create view "northwind_db"."main_staging"."stg_orders__dbt_tmp" as (
    select
    id  as order_id,                                       
    employee_id,                              
    customer_id,                               
    cast(strptime(order_date, '%m/%d/%Y %H:%M:%S') as date) as order_date,
    cast(strptime(shipped_date, '%m/%d/%Y %H:%M:%S') as date) as shipped_date,
    shipper_id,                                
    ship_name,                                
    ship_address,                                
    ship_city,                                  
    ship_state_province,                         
    ship_zip_postal_code,                        
    ship_country_region,                        
    shipping_fee,                                
    taxes,                                       
    payment_type,                             
    cast(strptime(paid_date, '%m/%d/%Y %H:%M:%S') as date) as paid_date,
    notes,                                     
    tax_rate,                                
    tax_status_id,                              
    status_id       as order_status_id,
    'current' as source_system
from "northwind_db"."raw"."orders"
  );
