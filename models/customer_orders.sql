WITH customers AS (

    SELECT
        CUSTOMER_ID,
        Customer_Name,
        COUNTRY_NAME

    FROM {{ ref('stg_customers') }}

),

customer_summary AS (

    SELECT
        CUSTOMER_ID,
        Customer_Name,
        COUNTRY_NAME,
        

    FROM customers

)

SELECT *
FROM customer_summary