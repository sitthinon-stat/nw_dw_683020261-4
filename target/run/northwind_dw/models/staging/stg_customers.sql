
  
  create view "northwind_db"."main_staging"."stg_customers__dbt_tmp" as (
    -- ไฟล์ต้นทางมีแถวซ้ำกันทั้งแถว 1 แถว (30 แถว แต่มีลูกค้าจริง 29 )
-- select distinct ตัดแถวที่เหมือนกันทุกคอลัมน์ให้เหลือแถวเดียว 

select distinct
    id          as customer_id,                     
    company,                            
    last_name,                          
    first_name,                          
    email_address,                        
    job_title,                           
    business_phone,                      
    home_phone,                            
    mobile_phone,                          
    fax_number,                            
    address,                               
    city,                                 
    state_province,                        
    zip_postal_code,                       
    country_region,                        
    web_page,                            
    notes,                              
    attachments          
from "northwind_db"."raw"."customer"
  );
