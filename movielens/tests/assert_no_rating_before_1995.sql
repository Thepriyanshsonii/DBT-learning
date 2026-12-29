-- Business rule: MovieLens started in 1995. A test PASSES when 0 rows come back.
{{ config(store_failures=true, severity='error') }}

select *
from {{ ref('fct_ratings') }}
where rated_at < cast('1995-01-01' as timestamp)
   or rated_at > {{ dbt.current_timestamp() }}
