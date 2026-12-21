-- Fact table: one row per order item (the grain).
-- Foreign keys: user_id -> dim_customers, product_id -> dim_products,
-- order_date -> dim_date. Cancelled and returned items are excluded,
-- matching fct_daily_sales.
with items as (
    select *
    from {{ ref('stg_order_items') }}
    where status not in ('Cancelled', 'Returned')
),

products as (
    select product_id, cost
    from {{ ref('stg_products') }}
)

select
    items.order_item_id,
    items.order_id,
    items.user_id,
    items.product_id,
    date(items.created_at)                            as order_date,
    items.status,
    round(items.sale_price, 2)                        as sale_price,
    round(products.cost, 2)                           as cost,
    round(items.sale_price - products.cost, 2)        as gross_profit
from items
left join products using (product_id)
