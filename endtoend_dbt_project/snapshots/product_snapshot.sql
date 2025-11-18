{% snapshot product_snapshot %}

{{
    config(
      target_database=database,
      target_schema='raw',
      unique_key='PRODUCT_ID',
      strategy='check',
      check_cols=['PRICE', 'BRAND'],
    )
}}

SELECT *
FROM {{ ref('stg_products') }}

{% endsnapshot %}
