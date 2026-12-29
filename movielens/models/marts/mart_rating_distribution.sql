-- Topic 7: a Jinja loop writes 10 CASE columns for us
{% set stars = [0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0] %}

select
    movie_id,
    {%- for s in stars %}
    sum(case when rating = {{ s }} then 1 else 0 end) as stars_{{ (s * 10) | int }}
    {%- if not loop.last %},{% endif %}
    {%- endfor %}
from {{ ref('fct_ratings') }}
group by movie_id
