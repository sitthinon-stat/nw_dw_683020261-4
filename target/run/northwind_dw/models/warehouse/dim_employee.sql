
    

    create  table
      "northwind_db"."main_warehouse"."dim_employee__dbt_tmp"
  
    
    as (
      select  
    row_number() over (order by employee_id)   as employee_key,
    employee_id,                     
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
    attachments,
    current_timestamp       as insertion_timestamp
from "northwind_db"."main_staging"."stg_employees"
    );
    
  