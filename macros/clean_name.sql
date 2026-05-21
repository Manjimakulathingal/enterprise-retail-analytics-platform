{% macro clean_name(column_name) %}

upper(trim({{ column_name }}))

{% endmacro %}