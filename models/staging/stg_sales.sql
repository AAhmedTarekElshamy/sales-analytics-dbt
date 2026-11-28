{{ config(materialized='view') }}

select
    order_id,
    product_name,
    amount,
    country,
    order_date,
    discount,
    {{ dynamic_partition('order_date', 30) }}
from {{ source('raw_data', 'raw_sales') }}