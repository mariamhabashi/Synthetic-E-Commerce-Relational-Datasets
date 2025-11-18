{{ config(
    materialized='table'
) }}

SELECT
    o.ORDER_ID,
    o.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    o.ORDER_DATE,
    o.ORDER_YEAR,
    o.ORDER_MONTH,
    oi.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.CATEGORY,
    SUM(oi.QUANTITY * oi.UNIT_PRICE) AS ORDER_TOTAL,
    o.PAYMENT_METHOD,
    o.SHIPPING_COUNTRY
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('stg_order_items') }} oi
    ON o.ORDER_ID = oi.ORDER_ID
LEFT JOIN {{ ref('stg_customers') }} c
    ON o.CUSTOMER_ID = c.CUSTOMER_ID
LEFT JOIN {{ ref('stg_products') }} p
    ON oi.PRODUCT_ID = p.PRODUCT_ID
GROUP BY
    o.ORDER_ID,
    o.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    o.ORDER_DATE,
    o.ORDER_YEAR,
    o.ORDER_MONTH,
    oi.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.CATEGORY,
    o.PAYMENT_METHOD,
    o.SHIPPING_COUNTRY
