WITH customer_history AS (

    SELECT
        1 AS CUSTOMER_ID,
        'Alice' AS Customer_NAME,
        'India' AS COUNTRY_NAME,
        '2025-01-01' AS START_DATE,
        '2025-03-31' AS END_DATE,
        'N' AS IS_CURRENT

    UNION ALL

    SELECT
        1,
        'Alice',
        'USA',
        '2025-04-01',
        NULL,
        'Y'

    UNION ALL

    SELECT
        2,
        'Bob',
        'UK',
        '2025-01-01',
        NULL,
        'Y'

)

SELECT *
FROM customer_history