{{ config(tags=["intermediate", "salesforce", "events"]) }}

with history as (

    select * from {{ ref("stg_salesforce__opportunity_history") }}
    where coalesce(isdeleted, false) = false

),

with_windows as (

    select
        history.*,
        lag(amount) over (
            partition by opportunityid
            order by createddate, opportunity_history_id
        ) as previous_amount,
        lag(stagename) over (
            partition by opportunityid
            order by createddate, opportunity_history_id
        ) as previous_stage_name,
        lag(closedate) over (
            partition by opportunityid
            order by createddate, opportunity_history_id
        ) as previous_close_date,
        row_number() over (
            partition by opportunityid
            order by createddate desc, opportunity_history_id desc
        ) as rn_latest_per_opportunity

    from history

),

final as (

    select
        opportunity_history_id,
        opportunityid as opportunity_id,
        createdbyid as created_by_user_id,
        createddate as history_created_at,
        stagename as stage_name,
        amount,
        expectedrevenue as expected_revenue,
        closedate as close_date,
        probability,
        forecastcategory as forecast_category,
        prevamount as previous_amount_stored,
        prevclosedate as previous_close_date_stored,
        previous_amount as lag_previous_amount,
        previous_stage_name as lag_previous_stage_name,
        previous_close_date as lag_previous_close_date,
        rn_latest_per_opportunity

    from with_windows

)

select * from final
