select
    movieId as movie_id,
    tagId   as tag_id,
    relevance
from {{ source('movielens', 'genome_scores') }}
