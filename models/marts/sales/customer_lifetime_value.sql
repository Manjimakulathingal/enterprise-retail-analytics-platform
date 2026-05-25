WITH customer_orders AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        CUSTOMER_ID * 250 AS order_amount

    FROM {{ ref('stg_customers') }}

),

customer_clv AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        COUNT(*) AS total_orders,

        SUM(order_amount) AS lifetime_value,

        AVG(order_amount) AS avg_order_value

    FROM customer_orders

    GROUP BY
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME

),

customer_segments AS (

    SELECT

        *,

        CASE

            WHEN lifetime_value >= 2000
                THEN 'VIP'

            WHEN lifetime_value >= 1000
                THEN 'Premium'

            ELSE 'Standard'

        END AS customer_segment

    FROM customer_clv

)

SELECT *
FROM customer_segments