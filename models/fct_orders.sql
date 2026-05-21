{{ config(
    materialized='incremental'
) }}

select
    order_id,
    customer_id,
    amount,
    order_date
from {{ source('raw', 'raw_orders') }}

{% if is_incremental() %}

where order_date > (
    select max(order_date)
    from {{ this }}
)

{% endif %}