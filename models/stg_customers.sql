select
    customer_id,
    {{ clean_name('CUSTOMER_NAME') }} as customer_name,
    country_name
from {{ source('raw', 'raw_customers') }}