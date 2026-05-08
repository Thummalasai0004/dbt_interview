{% macro normalize_salesforce_lookup(column_sql) %}
    {#-
      Salesforce exports often use blank IDs or the sentinel '000000000000000AAA' for unset lookups.
      Treat those as NULL for dimensional FKs and tests.
    -#}
    nullif(nullif(trim(cast({{ column_sql }} as varchar)), ''), '000000000000000AAA')
{% endmacro %}
