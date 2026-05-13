{{ config(materialized='ephemeral') }}

WITH stg AS (
    SELECT * FROM {{ ref('first_model') }}
),

cleaned AS (
    SELECT
        id,
        UPPER(product) AS product,
        quantity,
        price,
        total_amount,
        created_at,
        updated_at,
        customer_id
    FROM stg
    WHERE product != 'UNKNOWN'
)

SELECT * FROM cleaned