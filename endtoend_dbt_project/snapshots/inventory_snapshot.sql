{% snapshot inventory_snapshot %}

{{
    config(
      target_database=database,
      target_schema='raw',
      unique_key='PRODUCT_ID',
      strategy='check',
      check_cols=['STOCK_QUANTITY'],
    )
}}

SELECT *
FROM {{ ref('stg_products') }}

{% endsnapshot %}
