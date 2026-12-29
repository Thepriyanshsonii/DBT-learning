{# Topic 9: less data in dev, everything in prod #}
{% macro limit_in_dev(epoch_column) %}
    {% if target.name in ('dev', 'ci') and var('dev_sample') %}
        where {{ epoch_to_timestamp(epoch_column) }} >= cast('{{ var("dev_start_date") }}' as timestamp)
    {% endif %}
{% endmacro %}