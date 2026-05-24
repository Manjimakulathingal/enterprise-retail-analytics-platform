WITH customer_data AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME

    FROM {{ ref('stg_customers') }}

)

SELECT

    {{ dbt_utils.generate_surrogate_key(

        ['CUSTOMER_ID', 'COUNTRY_NAME']

    ) }} AS customer_key,

    CUSTOMER_ID,
    Customer_NAME,
    COUNTRY_NAME

FROM customer_data