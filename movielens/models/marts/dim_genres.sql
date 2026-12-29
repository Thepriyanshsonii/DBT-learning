with genres as (
    select distinct genre from {{ ref('int_movie_genres') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['g.genre']) }} as genre_key,
    g.genre,
    coalesce(s.genre_group, 'Other') as genre_group
from genres g
left join {{ ref('genre_groups') }} s on g.genre = s.genre
