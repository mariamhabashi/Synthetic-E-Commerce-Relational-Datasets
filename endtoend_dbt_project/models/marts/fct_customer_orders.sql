{{ config(
    materialized='table'
) }}

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,
    SUM(oi.QUANTITY * oi.UNIT_PRICE) AS TOTAL_SPENT,
    MIN(o.ORDER_DATE) AS FIRST_ORDER_DATE,
    MAX(o.ORDER_DATE) AS LAST_ORDER_DATE
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('stg_orders') }} o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID
LEFT JOIN {{ ref('stg_order_items') }} oi
    ON o.ORDER_ID = oi.ORDER_ID
GROUP BY
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME
