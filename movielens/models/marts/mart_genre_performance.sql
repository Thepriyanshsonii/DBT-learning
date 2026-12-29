select
    g.genre,
    g.genre_group,
    count(distinct b.movie_id)                      as movie_count,
    sum(s.rating_count)                             as rating_count,
    sum(s.avg_rating * s.rating_count) / sum(s.rating_count) as avg_rating
from {{ ref('bridge_movie_genre') }} b
join {{ ref('dim_genres') }} g on b.genre_key = g.genre_key
join {{ ref('int_movie_rating_stats') }} s on b.movie_id = s.movie_id
group by g.genre, g.genre_group
