{% macro explode_genres(column) -%}
    {{ return(adapter.dispatch('explode_genres', 'movielens')(column)) }}
{%- endmacro %}
{% macro default__explode_genres(column) -%}
    explode(split({{ column }}, '[|]'))
{%- endmacro %}