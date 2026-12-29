select
    userId                                as user_id,
    movieId                               as movie_id,
    cast(rating as double)                as rating,
    {{ epoch_to_timestamp('`timestamp`') }} as rated_at,
    _loaded_at
from {{ source('movielens', 'ratings') }}
{{ limit_in_dev('`timestamp`') }}
