{{ config(tags=["fact", "support"]) }}

with events as (

    select * from {{ ref("int_case_history_events") }}

),

final as (

    select
        {{ sk(["case_history_id"]) }} as case_history_key,
        case_history_id,
        case_id,
        owner_user_id,
        status as case_status,
        lag_previous_status as previous_case_status,
        cast(history_modified_at as timestamp) as history_modified_at,
        rn_latest_per_case,
        case when rn_latest_per_case = 1 then true else false end as is_latest_history_row

    from events

)

select * from final
