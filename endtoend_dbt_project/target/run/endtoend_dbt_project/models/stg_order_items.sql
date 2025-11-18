
  create or replace   view ecommerce_db.raw.stg_order_items
  
  
  
  
  as (
    

SELECT
    ORDER_ITEM_ID,
    ORDER_ID,
    PRODUCT_ID,
    QUANTITY,
    UNIT_PRICE
FROM ecommerce_db.raw.ORDER_ITEMS
  );

