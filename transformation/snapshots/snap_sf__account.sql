{% snapshot snap_sf__account %}

{{
    config(
        unique_key="account_id",
        strategy="timestamp",
        updated_at="account_modified_at",
        tags=["snapshot", "scd2"],
    )
}}

{#-
  Demonstrates SCD Type 2 via dbt snapshot on a curated subset of Account attributes.
  Raw deletes are filtered so snapshot reflects non-deleted rows only.
-#}

with accounts as (

    select * from {{ ref("stg_salesforce__account") }}
    where coalesce(isdeleted, false) = false

),

final as (

    select
        account_id,
        name as account_name,
        type as account_type,
        industry,
        rating,
        cast(annualrevenue as double) as annual_revenue,
        cast(numberofemployees as bigint) as number_of_employees,
        cast(lastmodifieddate as timestamp) as account_modified_at

    from accounts

)

select * from final

{% endsnapshot %}
