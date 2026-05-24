WITH customer_data AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME

    FROM {{ ref('stg_customers') }}

),

cohort_assignment AS (

    SELECT
        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        CASE

            WHEN CUSTOMER_ID <= 5 THEN '2025-01'
            WHEN CUSTOMER_ID <= 10 THEN '2025-02'
            ELSE '2025-03'

        END AS cohort_month

    FROM customer_data

),

retention_simulation AS (

    SELECT
        cohort_month,

        COUNT(*) AS total_users,

        COUNT(*) - 1 AS retained_users

    FROM cohort_assignment

    GROUP BY cohort_month

),

final_retention AS (

    SELECT
        cohort_month,
        total_users,
        retained_users,

        ROUND(

            (retained_users * 100.0) / total_users,
            2

        ) AS retention_rate

    FROM retention_simulation

)

SELECT *
FROM final_retention
ORDER BY cohort_month