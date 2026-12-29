select
    movie_id,
    {{ dbt_utils.generate_surrogate_key(['genre']) }} as genre_key,
    1.0 / count(*) over (partition by movie_id)       as genre_weight
from {{ ref('int_movie_genres') }}
