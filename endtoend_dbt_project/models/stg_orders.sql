{{ config(materialized='view') }}

SELECT
    ORDER_ID,
    CUSTOMER_ID,
    ORDER_DATE,
    {{ year("ORDER_DATE") }} AS ORDER_YEAR,
    {{ month("ORDER_DATE") }} AS ORDER_MONTH,
    TOTAL_AMOUNT,
    PAYMENT_METHOD,
    SHIPPING_COUNTRY
FROM {{ source('raw_data', 'ORDERS') }}
