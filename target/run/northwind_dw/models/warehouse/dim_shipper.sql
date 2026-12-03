
    

    create  table
      "northwind_db"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      with shippers as (
    select
        row_number() over (order by shipper_id) as shipper_key,
        shipper_id,
        shipper_company,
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
    from "northwind_db"."main_staging"."stg_shippers"
)

select
    shipper_key,
    shipper_id,
    shipper_company,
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
    current_timestamp as insertion_timestamp
from shippers

union all

select
    0 as shipper_key,
    cast(null as integer) as shipper_id,
    'Unknown' as shipper_company,
    null as last_name,
    null as first_name,
    null as email_address,
    null as job_title,
    null as business_phone,
    null as home_phone,
    null as mobile_phone,
    null as fax_number,
    null as address,
    null as city,
    null as state_province,
    null as zip_postal_code,
    null as country_region,
    null as web_page,
    null as notes,
    null as attachments,
    current_timestamp as insertion_timestamp
    );
    
  