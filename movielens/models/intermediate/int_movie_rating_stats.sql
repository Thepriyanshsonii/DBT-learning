{{ config(materialized='table') }}

with movie_stats as (
    select movie_id, count(*) as rating_count, avg(rating) as avg_rating
    from {{ ref('stg_movielens__ratings') }}
    group by movie_id
),

overall as (
    select avg(rating) as global_avg from {{ ref('stg_movielens__ratings') }}
)

select
    s.movie_id,
    s.rating_count,
    s.avg_rating,
    -- weighted rating: few votes are pulled towards the global average
    (s.rating_count * s.avg_rating + {{ var('min_votes') }} * o.global_avg)
        / (s.rating_count + {{ var('min_votes') }}) as weighted_rating
from movie_stats s
cross join overall o
