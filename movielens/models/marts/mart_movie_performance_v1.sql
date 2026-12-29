{{ config(materialized='view') }}

select movie_id, title, rating_count, avg_rating
from {{ ref('mart_movie_performance', v=2) }}
