WITH product_metrics AS (

    SELECT

        CUSTOMER_ID,

        estimated_revenue,

        engagement_score,

        CASE

            WHEN engagement_score >= 40
                THEN 'High Engagement'

            WHEN engagement_score >= 20
                THEN 'Medium Engagement'

            ELSE 'Low Engagement'

        END AS engagement_segment

    FROM {{ ref('int_customer_metrics') }}

),

final_metrics AS (

    SELECT

        engagement_segment,

        COUNT(*) AS customers,

        SUM(estimated_revenue) AS total_revenue,

        ROUND(

            AVG(engagement_score),

            2

        ) AS avg_engagement

    FROM product_metrics

    GROUP BY engagement_segment

)

SELECT *
FROM final_metrics