{{ config(tags=["intermediate", "salesforce", "events"]) }}

with history as (

    select * from {{ ref("stg_salesforce__case_history_2") }}
    where coalesce(isdeleted, false) = false

),

with_windows as (

    select
        history.*,
        lag(status) over (
            partition by caseid
            order by lastmodifieddate, case_history_id
        ) as previous_status,
        row_number() over (
            partition by caseid
            order by lastmodifieddate desc, case_history_id desc
        ) as rn_latest_per_case

    from history

),

final as (

    select
        case_history_id,
        caseid as case_id,
        ownerid as owner_user_id,
        status,
        previousupdate as previous_update_raw,
        previous_status as lag_previous_status,
        lastmodifieddate as history_modified_at,
        rn_latest_per_case

    from with_windows

)

select * from final
