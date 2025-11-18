
  create or replace   view ecommerce_db.raw.stg_customers
  
  
  
  
  as (
    

SELECT
    CUSTOMER_ID,
    NAME AS CUSTOMER_NAME,
    LOWER(EMAIL) AS EMAIL,
    
CASE WHEN UPPER(GENDER) IN ('MALE','FEMALE')
     THEN UPPER(GENDER)
     ELSE 'OTHER'
END
 AS GENDER,
    SIGNUP_DATE,
    COUNTRY
FROM ecommerce_db.raw.CUSTOMERS
  );

