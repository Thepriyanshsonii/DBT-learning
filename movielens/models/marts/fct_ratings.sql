{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='rating_key',
    on_schema_change='append_new_columns',
    liquid_clustered_by=['rated_date', 'movie_id'],
    tags=['daily', 'core']
) }}

select
    {{ dbt_utils.generate_surrogate_key(['user_id', 'movie_id']) }} as rating_key,
    user_id,
    movie_id,
    rating,
    rated_at,
    cast(rated_at as date) as rated_date,
    _loaded_at
from {{ ref('stg_movielens__ratings') }}

{% if is_incremental() %}
  -- only rows that arrived after the last run (this also catches late events)
  where _loaded_at > (select max(_loaded_at) from {{ this }})
{% endif %}
