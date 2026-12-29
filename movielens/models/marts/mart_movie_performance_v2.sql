select
    d.movie_id,
    d.title,
    d.release_year,
    cast(coalesce(s.rating_count, 0) as bigint) as rating_count,
    cast(s.avg_rating as double)                as avg_rating,
    cast(s.weighted_rating as double)           as weighted_rating
from {{ ref('dim_movies') }} d
left join {{ ref('int_movie_rating_stats') }} s on d.movie_id = s.movie_id
