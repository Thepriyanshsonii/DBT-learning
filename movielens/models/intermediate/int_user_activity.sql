{{ config(materialized='ephemeral') }}

select
    user_id,
    count(*)      as rating_count,
    avg(rating)   as avg_rating,
    min(rated_at) as first_rated_at,
    max(rated_at) as last_rated_at
from {{ ref('stg_movielens__ratings') }}
group by user_id
