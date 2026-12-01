
  
  create view "northwind_db"."main_staging"."stg_legacy_orders__dbt_tmp" as (
    select
    id     as order_id,                                     
    employee_id,                                 
    customer_id,                              
    cast(order_date as date) as order_date,
    cast(shipped_date as date) as shipped_date,                               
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
    cast(paid_date as date) as paid_date,                             
    notes,                                  
    tax_rate,                               
    tax_status_id,                         
    status_id       as order_status_id,
    'legacy'        as source_system         
from "northwind_db"."raw"."legacy_orders"
  );
