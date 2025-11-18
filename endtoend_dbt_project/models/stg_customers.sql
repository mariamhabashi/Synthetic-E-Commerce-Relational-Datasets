{{ config(materialized='view') }}

SELECT
    CUSTOMER_ID,
    NAME AS CUSTOMER_NAME,
    LOWER(EMAIL) AS EMAIL,
    {{ clean_gender("GENDER") }} AS GENDER,
    SIGNUP_DATE,
    COUNTRY
FROM {{ source('raw_data', 'CUSTOMERS') }}
