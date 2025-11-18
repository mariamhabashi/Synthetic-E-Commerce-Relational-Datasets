
  
    

create or replace transient table ecommerce_db.raw.fct_orders
    
    
    
    as (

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
FROM ecommerce_db.raw.stg_orders o
LEFT JOIN ecommerce_db.raw.stg_order_items oi
    ON o.ORDER_ID = oi.ORDER_ID
LEFT JOIN ecommerce_db.raw.stg_customers c
    ON o.CUSTOMER_ID = c.CUSTOMER_ID
LEFT JOIN ecommerce_db.raw.stg_products p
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
    )
;


  