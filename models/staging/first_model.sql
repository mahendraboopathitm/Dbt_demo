{{ config(
    materialized='view',
    schema='staging'
) }}

WITH source AS (
    SELECT * FROM sales.raw.raw_data
),

renamed AS (
    SELECT
        sale_id         AS id,
        customer_id,
        product,
        quantity,
        price,
        sale_date       AS created_at,
        update_time     AS updated_at,
        total_amount
    FROM source
)

SELECT * FROM renamed
