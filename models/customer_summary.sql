{{ config(materialized='table') }}

select
    COUNTRY_name,
    count(*) as total_customers
from {{ ref('stg_customers') }}
group by COUNTRY_name