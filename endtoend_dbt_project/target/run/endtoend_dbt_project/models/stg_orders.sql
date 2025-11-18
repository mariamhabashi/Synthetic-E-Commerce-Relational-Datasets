
  create or replace   view ecommerce_db.raw.stg_orders
  
  
  
  
  as (
    

SELECT
    ORDER_ID,
    CUSTOMER_ID,
    ORDER_DATE,
    
EXTRACT(YEAR FROM ORDER_DATE)
 AS ORDER_YEAR,
    
EXTRACT(MONTH FROM ORDER_DATE)
 AS ORDER_MONTH,
    TOTAL_AMOUNT,
    PAYMENT_METHOD,
    SHIPPING_COUNTRY
FROM ecommerce_db.raw.ORDERS
  );

