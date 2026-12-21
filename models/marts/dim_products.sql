-- Dimension: one row per product.
select
    product_id,
    product_name,
    category,
    brand,
    department,
    round(cost, 2)         as cost,
    round(retail_price, 2) as retail_price
from {{ ref('stg_products') }}
