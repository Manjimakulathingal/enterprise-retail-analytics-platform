{{ config(

    materialized='incremental'

) }}

WITH customer_data AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME

    FROM {{ ref('stg_customers') }}

),

filtered_data AS (

    SELECT *
    FROM customer_data

    {% if is_incremental() %}

        WHERE CUSTOMER_ID > (

            SELECT MAX(CUSTOMER_ID)
            FROM {{ this }}

        )

    {% endif %}

)

SELECT *
FROM filtered_data