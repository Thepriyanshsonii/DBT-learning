{% macro clean_text(column) -%}
    nullif(lower(trim({{ column }})), '')
{%- endmacro %}
