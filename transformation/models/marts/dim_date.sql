{{ config(tags=["dimension", "calendar"]) }}

{# Date spine via dbt_date (configured in dbt_project vars). #}

{{ dbt_date.get_date_dimension(var("dim_date_start"), var("dim_date_end")) }}
