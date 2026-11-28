{% macro dynamic_partition(column_name, interval) %}
    CASE
        WHEN DATE({{ column_name }}) >= DATE_SUB(
            (SELECT MAX(DATE({{ column_name }})) FROM {{ source('raw_data', 'raw_sales') }}),
            INTERVAL {{ interval }} DAY
        ) THEN 'recent'
        ELSE 'historical'
    END AS partition_group
{% endmacro %}