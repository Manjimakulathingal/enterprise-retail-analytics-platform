WITH customer_orders AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        CUSTOMER_ID * 100 AS order_amount

    FROM {{ ref('stg_customers') }}

)

SELECT

    CUSTOMER_ID AS customer_key,

    order_amount

FROM customer_orders