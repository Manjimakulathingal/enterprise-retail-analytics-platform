WITH funnel_data AS (

    SELECT

        'Website Visit' AS funnel_stage,
        1000 AS users_count

    UNION ALL

    SELECT
        'Product View',
        700

    UNION ALL

    SELECT
        'Add To Cart',
        300

    UNION ALL

    SELECT
        'Purchase',
        100

),

conversion_rates AS (

    SELECT

        funnel_stage,
        users_count,

        ROUND(

            (users_count * 100.0) /

            FIRST_VALUE(users_count)
            OVER (

                ORDER BY users_count DESC

            ),

            2

        ) AS conversion_rate

    FROM funnel_data

)

SELECT *
FROM conversion_rates
ORDER BY users_count DESC