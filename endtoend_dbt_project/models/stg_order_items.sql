{{ config(materialized='view') }}

SELECT
    ORDER_ITEM_ID,
    ORDER_ID,
    PRODUCT_ID,
    QUANTITY,
    UNIT_PRICE
FROM {{ source('raw_data', 'ORDER_ITEMS') }}
