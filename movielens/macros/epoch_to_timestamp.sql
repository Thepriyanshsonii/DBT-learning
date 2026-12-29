{# adapter.dispatch = one macro name, a different SQL per platform #}
{% macro epoch_to_timestamp(column) -%}
    {{ return(adapter.dispatch('epoch_to_timestamp', 'movielens')(column)) }}
{%- endmacro %}
{% macro default__epoch_to_timestamp(column) -%}
    timestamp_seconds({{ column }})
{%- endmacro %}