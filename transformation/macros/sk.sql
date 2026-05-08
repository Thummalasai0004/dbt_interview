{% macro sk(columns) %}
    {#-
      Thin wrapper around dbt_utils.generate_surrogate_key so facts/dims share one calling convention.
      Pass a list of column names as strings, e.g. sk(['account_id']).
    -#}
    {{ dbt_utils.generate_surrogate_key(columns) }}
{% endmacro %}
