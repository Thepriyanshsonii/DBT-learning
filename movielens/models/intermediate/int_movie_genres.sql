-- One row per movie per genre
select
    movie_id,
    {{ explode_genres('genres') }} as genre
from {{ ref('stg_movielens__movies') }}
where genres is not null
