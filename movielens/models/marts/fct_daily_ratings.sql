{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='rated_date',
    tags=['daily']
) }}

with ratings as (
    select * from {{ ref('fct_ratings') }}
)

select
    rated_date,
    count(*)                as rating_count,
    count(distinct user_id) as active_users,
    avg(rating)             as avg_rating,
    max(_loaded_at)         as _loaded_at
from ratings

{% if is_incremental() %}
  -- rebuild every day that received new rows, using ALL rows of that day
  where rated_date in (
      select distinct rated_date from ratings
      where _loaded_at > (select max(_loaded_at) from {{ this }})
  )
{% endif %}

group by rated_date
