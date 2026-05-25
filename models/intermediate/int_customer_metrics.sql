WITH customer_base AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME

    FROM {{ ref('stg_customers') }}

),

customer_metrics AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        CUSTOMER_ID * 200 AS estimated_revenue,

        CUSTOMER_ID * 5 AS engagement_score

    FROM customer_base

)

SELECT *
FROM customer_metrics