{{ config(
    materialized='table',
    schema='marts'
) }}

WITH int_sales AS (
    SELECT * FROM {{ ref('inter_first_model') }}
),

summary AS (
    SELECT
        product,
        created_at,
        COUNT(*)             AS total_records,
        SUM(total_amount)    AS total_amount,
        AVG(total_amount)    AS avg_amount
    FROM int_sales
    GROUP BY product, created_at
)

SELECT * FROM summary
