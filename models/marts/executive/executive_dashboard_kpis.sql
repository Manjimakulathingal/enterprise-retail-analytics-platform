WITH customer_metrics AS (

    SELECT

        COUNT(*) AS total_customers,

        SUM(lifetime_value) AS total_customer_value,

        ROUND(

            AVG(lifetime_value),

            2

        ) AS avg_customer_value

    FROM {{ ref('customer_lifetime_value') }}

),

churn_metrics AS (

    SELECT

        COUNT(*) AS total_churn_customers

    FROM {{ ref('customer_churn_analysis') }}

    WHERE churn_status = 'Likely Churn'

),

finance_metrics AS (

    SELECT

        total_revenue,
        total_profit,
        avg_profit_margin_percent

    FROM {{ ref('finance_kpi_mart') }}

),

final_dashboard AS (

    SELECT

        c.total_customers,

        c.total_customer_value,

        c.avg_customer_value,

        ch.total_churn_customers,

        f.total_revenue,

        f.total_profit,

        f.avg_profit_margin_percent

    FROM customer_metrics c

    CROSS JOIN churn_metrics ch

    CROSS JOIN finance_metrics f

)

SELECT *
FROM final_dashboard