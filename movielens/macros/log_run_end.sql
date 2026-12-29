{% macro log_run_end() %}
    {% if execute %}
        {{ log("Finished run for target: " ~ target.name, info=True) }}
    {% endif %}
    select 1
{% endmacro %}