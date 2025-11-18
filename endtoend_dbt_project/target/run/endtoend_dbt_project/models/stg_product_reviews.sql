
  create or replace   view ecommerce_db.raw.stg_product_reviews
  
  
  
  
  as (
    

SELECT
    REVIEW_ID,
    PRODUCT_ID,
    CUSTOMER_ID,
    RATING,
    REVIEW_TEXT,
    REVIEW_DATE,
    
EXTRACT(YEAR FROM REVIEW_DATE)
 AS REVIEW_YEAR,
    
EXTRACT(MONTH FROM REVIEW_DATE)
 AS REVIEW_MONTH
FROM ecommerce_db.raw.PRODUCT_REVIEWS
  );

