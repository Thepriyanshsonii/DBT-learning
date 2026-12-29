select
    userId                                as user_id,
    movieId                               as movie_id,
    {{ clean_text('tag') }}               as tag,
    {{ epoch_to_timestamp('`timestamp`') }} as tagged_at
from {{ source('movielens', 'tags') }}
where {{ clean_text('tag') }} is not null
