{{ config(tags=["dimension", "marketing"]) }}

with campaigns as (

    select * from {{ ref("stg_salesforce__campaign") }}
    where coalesce(isdeleted, false) = false

),

final as (

    select
        {{ sk(["campaign_id"]) }} as campaign_key,
        campaign_id,
        parentid as parent_campaign_id,
        name as campaign_name,
        type as campaign_type,
        status as campaign_status,
        cast(startdate as date) as start_date,
        cast(enddate as date) as end_date,
        cast(expectedrevenue as double) as expected_revenue,
        cast(budgetedcost as double) as budgeted_cost,
        cast(actualcost as double) as actual_cost,
        coalesce(isactive, false) as is_active,
        ownerid as owner_user_id,
        createddate as campaign_created_at,
        lastmodifieddate as campaign_modified_at

    from campaigns

)

select * from final
