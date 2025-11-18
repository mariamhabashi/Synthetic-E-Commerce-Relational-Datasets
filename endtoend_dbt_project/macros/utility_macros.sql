{% macro clean_gender(column_name) %}
CASE WHEN UPPER({{ column_name }}) IN ('MALE','FEMALE')
     THEN UPPER({{ column_name }})
     ELSE 'OTHER'
END
{% endmacro %}

{% macro year(col) %}
EXTRACT(YEAR FROM {{ col }})
{% endmacro %}

{% macro month(col) %}
EXTRACT(MONTH FROM {{ col }})
{% endmacro %}
