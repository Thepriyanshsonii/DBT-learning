with source as (
    select * from {{ source('movielens', 'movies') }}
),

cleaned as (
    select
        movieId                       as movie_id,
        trim(title)                   as raw_title,
        nullif(genres, '(no genres listed)') as genres,
        _loaded_at
    from source
)

select
    movie_id,
    regexp_replace(raw_title, '[ ]*[(][0-9]{4}[)]$', '')                      as title,
    try_cast(nullif(regexp_extract(raw_title, '[(]([0-9]{4})[)]$', 1), '') as int) as release_year,
    genres,
    _loaded_at
from cleaned
