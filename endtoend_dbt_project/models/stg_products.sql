{{ config(materialized='view') }}

SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    PRICE,
    STOCK_QUANTITY,
    BRAND
FROM {{ source('raw_data', 'PRODUCTS') }}
