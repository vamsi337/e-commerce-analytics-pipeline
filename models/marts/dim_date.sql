-- Dimension: one row per calendar day, covering every order date.
with bounds as (
    select
        min(date(created_at)) as start_date,
        max(date(created_at)) as end_date
    from {{ ref('stg_order_items') }}
)

select
    date_day,
    extract(year from date_day)         as year,
    extract(quarter from date_day)      as quarter,
    extract(month from date_day)        as month,
    format_date('%B', date_day)         as month_name,
    format_date('%Y-%m', date_day)      as year_month,
    format_date('%A', date_day)         as day_name,
    extract(dayofweek from date_day) in (1, 7) as is_weekend
from bounds,
    unnest(generate_date_array(start_date, end_date)) as date_day
