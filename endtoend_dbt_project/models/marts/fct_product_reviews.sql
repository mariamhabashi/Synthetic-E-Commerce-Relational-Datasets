{{ config(
    materialized='table'
) }}

SELECT
    pr.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.CATEGORY,
    COUNT(pr.REVIEW_ID) AS TOTAL_REVIEWS,
    AVG(pr.RATING) AS AVG_RATING,
    MIN(pr.REVIEW_DATE) AS FIRST_REVIEW_DATE,
    MAX(pr.REVIEW_DATE) AS LAST_REVIEW_DATE
FROM {{ ref('stg_product_reviews') }} pr
LEFT JOIN {{ ref('stg_products') }} p
    ON pr.PRODUCT_ID = p.PRODUCT_ID
GROUP BY
    pr.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.CATEGORY
