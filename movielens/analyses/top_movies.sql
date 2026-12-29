select title, rating_count, weighted_rating
from {{ ref('mart_movie_performance') }}
order by weighted_rating desc
limit 20
