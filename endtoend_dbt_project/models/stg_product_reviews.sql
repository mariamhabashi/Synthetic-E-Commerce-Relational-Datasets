{{ config(materialized='view') }}

SELECT
    REVIEW_ID,
    PRODUCT_ID,
    CUSTOMER_ID,
    RATING,
    REVIEW_TEXT,
    REVIEW_DATE,
    {{ year("REVIEW_DATE") }} AS REVIEW_YEAR,
    {{ month("REVIEW_DATE") }} AS REVIEW_MONTH
FROM {{ source('raw_data', 'PRODUCT_REVIEWS') }}
