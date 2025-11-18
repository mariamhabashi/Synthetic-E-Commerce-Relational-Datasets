
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        GENDER as value_field,
        count(*) as n_records

    from ecommerce_db.raw.stg_customers
    group by GENDER

)

select *
from all_values
where value_field not in (
    'MALE','FEMALE','OTHER'
)



  
  
      
    ) dbt_internal_test