WITH customer_activity AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        CUSTOMER_ID * 3 AS total_orders,

        CUSTOMER_ID * 120 AS total_spend

    FROM {{ ref('stg_customers') }}

),

churn_logic AS (

    SELECT

        *,

        CASE

            WHEN total_orders <= 5
                THEN 'High Risk'

            WHEN total_orders <= 15
                THEN 'Medium Risk'

            ELSE 'Low Risk'

        END AS churn_risk

    FROM customer_activity

),

final_output AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,
        total_orders,
        total_spend,
        churn_risk,

        CASE

            WHEN churn_risk = 'High Risk'
                THEN 'Likely Churn'

            ELSE 'Retained'

        END AS churn_status

    FROM churn_logic

)

SELECT *
FROM final_output