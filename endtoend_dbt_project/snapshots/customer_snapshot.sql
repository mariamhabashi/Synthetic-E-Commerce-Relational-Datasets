{% snapshot customer_snapshot %}

{{
    config(
      target_database=database,
      target_schema='raw',
      unique_key='CUSTOMER_ID',
      strategy='check',
      check_cols=['COUNTRY', 'EMAIL'],
    )
}}

SELECT *
FROM {{ ref('stg_customers') }}

{% endsnapshot %}
