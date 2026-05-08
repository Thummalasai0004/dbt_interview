{{ config(tags=["intermediate", "metadata"]) }}

{# Dynamic UNION ALL via Jinja loop — lightweight row counts per Salesforce object. #}

{% set sf_objects = ["opportunity", "case", "lead"] %}

{% for obj in sf_objects -%}

select
    '{{ obj }}' as salesforce_object_name,
    count(*) as source_row_count

from {{ ref("stg_salesforce__" ~ obj) }}

{% if not loop.last %}

union all

{% endif %}

{% endfor %}
