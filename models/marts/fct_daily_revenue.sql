{{ config(materialized='table') }}

select
    order_date,
    count(order_id) as total_orders,
    sum(amount) as total_revenue
from {{ ref('stg_sales') }}
group by order_date