{{ config(tags=["fact", "sales"]) }}

with opportunities as (

    select * from {{ ref("stg_salesforce__opportunity") }}
    where coalesce(isdeleted, false) = false

),

forecast_sort as (

    select * from {{ ref("seed_forecast_category_sort") }}

),

enriched as (

    select
        o.*,
        fc.sort_order as forecast_category_sort_order

    from opportunities as o
    left join forecast_sort as fc
        on o.forecastcategoryname = fc.forecast_category

),

final as (

    select
        {{ sk(["opportunity_id"]) }} as opportunity_key,
        opportunity_id,
        {{ normalize_salesforce_lookup("accountid") }} as account_id,
        {{ normalize_salesforce_lookup("ownerid") }} as owner_user_id,
        {{ normalize_salesforce_lookup("campaignid") }} as campaign_id,
        {{ normalize_salesforce_lookup("contactid") }} as contact_id,
        {{ normalize_salesforce_lookup("pricebook2id") }} as pricebook_id,
        name as opportunity_name,
        stagename as stage_name,
        cast(amount as double) as amount,
        cast(probability as double) as probability_pct,
        cast(expectedrevenue as double) as expected_revenue,
        cast(closedate as date) as close_date,
        leadsource as lead_source,
        coalesce(isclosed, false) as is_closed,
        coalesce(iswon, false) as is_won,
        forecastcategory as forecast_category,
        forecastcategoryname as forecast_category_name,
        forecast_category_sort_order,
        type as opportunity_record_type,
        cast(createddate as timestamp) as opportunity_created_at,
        cast(lastmodifieddate as timestamp) as opportunity_modified_at

    from enriched

)

select * from final
