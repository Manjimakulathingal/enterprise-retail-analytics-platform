WITH customers AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME

    FROM {{ ref('stg_customers') }}

)

SELECT

    CUSTOMER_ID AS customer_key,

    Customer_NAME,
    COUNTRY_NAME

FROM customers