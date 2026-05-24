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

cohort_summary AS (

    SELECT
        cohort_month,
        COUNT(*) AS total_customers

    FROM cohort_assignment

    GROUP BY cohort_month

)

SELECT *
FROM cohort_summary
ORDER BY cohort_month