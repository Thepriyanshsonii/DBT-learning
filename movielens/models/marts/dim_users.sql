select
    user_id,
    rating_count,
    avg_rating,
    first_rated_at,
    last_rated_at,
    case
        when rating_count >= 500 then 'heavy'
        when rating_count >= 100 then 'regular'
        else 'light'
    end as user_segment
from {{ ref('int_user_activity') }}
