{{ config(liquid_clustered_by='movie_id') }}

select
    m.movie_id,
    m.title,
    m.release_year,
    m.genres,
    l.imdb_id,
    l.tmdb_id
from {{ ref('stg_movielens__movies') }} m
left join {{ ref('stg_movielens__links') }} l on m.movie_id = l.movie_id
