WITH financial_data AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        CUSTOMER_ID * 500 AS revenue,

        CUSTOMER_ID * 300 AS cost

    FROM {{ ref('stg_customers') }}

),

profit_calculations AS (

    SELECT

        CUSTOMER_ID,
        Customer_NAME,
        COUNTRY_NAME,

        revenue,
        cost,

        revenue - cost AS profit,

        ROUND(

            ((revenue - cost) * 100.0) / revenue,

            2

        ) AS profit_margin_percent

    FROM financial_data

),

executive_kpis AS (

    SELECT

        COUNT(*) AS total_customers,

        SUM(revenue) AS total_revenue,

        SUM(cost) AS total_cost,

        SUM(profit) AS total_profit,

        ROUND(

            AVG(profit_margin_percent),

            2

        ) AS avg_profit_margin_percent

    FROM profit_calculations

)

SELECT *
FROM executive_kpis