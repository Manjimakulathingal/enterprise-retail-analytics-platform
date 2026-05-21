{% set country_name = 'India' %}

select
    CUSTOMER_ID,
    CUSTOMER_NAME,
    COUNTRY_Name
from {{ ref('stg_customers') }}

where COUNTRY_Name = '{{ country_name }}'