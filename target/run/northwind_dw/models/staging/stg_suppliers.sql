
  
  create view "northwind_db"."main_staging"."stg_suppliers__dbt_tmp" as (
    select
    id          as suppliers_id,
    company     as suppliers_company,
    city,
    state_province,
    country_region
from "northwind_db"."raw"."suppliers"
  );
