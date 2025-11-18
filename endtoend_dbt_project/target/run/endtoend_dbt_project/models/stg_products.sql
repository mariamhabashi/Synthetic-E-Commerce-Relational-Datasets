
  create or replace   view ecommerce_db.raw.stg_products
  
  
  
  
  as (
    

SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    PRICE,
    STOCK_QUANTITY,
    BRAND
FROM ecommerce_db.raw.PRODUCTS
  );

