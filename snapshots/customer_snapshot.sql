{% snapshot customer_snapshot %}

{{
    config(
      target_database='DBT_DEMO',
      target_schema='PUBLIC',
      unique_key='CUSTOMER_ID',

      strategy='check',
      check_cols=['CUSTOMER_NAME', 'COUNTRY_name']
    )
}}

select
    CUSTOMER_ID,
    CUSTOMER_NAME,
    COUNTRY_name
from {{ ref('stg_customers') }}

{% endsnapshot %}