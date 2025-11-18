
    
    

select
    CUSTOMER_ID as unique_field,
    count(*) as n_records

from ecommerce_db.raw.stg_customers
where CUSTOMER_ID is not null
group by CUSTOMER_ID
having count(*) > 1


