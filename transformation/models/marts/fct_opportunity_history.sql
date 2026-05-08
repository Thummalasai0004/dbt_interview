{{ config(
    materialized="incremental",
    incremental_strategy="merge",
    unique_key="opportunity_history_id",
    tags=["fact", "sales", "incremental"],
) }}

with events as (

    select * from {{ ref("int_opportunity_history_events") }}

),

filtered as (

    select *
    from events
    {% if is_incremental() %}
        where history_created_at > (
            select coalesce(max(history_created_at), cast('1970-01-01' as timestamp))
            from {{ this }}
        )
    {% endif %}

),

final as (

    select
        {{ sk(["opportunity_history_id"]) }} as opportunity_history_key,
        opportunity_history_id,
        opportunity_id,
        created_by_user_id,
        history_created_at,
        stage_name,
        cast(amount as double) as amount,
        cast(expected_revenue as double) as expected_revenue,
        cast(close_date as date) as close_date,
        cast(probability as double) as probability_pct,
        forecast_category,
        cast(lag_previous_amount as double) as lag_previous_amount,
        lag_previous_stage_name,
        cast(lag_previous_close_date as date) as lag_previous_close_date,
        rn_latest_per_opportunity,
        case when rn_latest_per_opportunity = 1 then true else false end as is_latest_history_row

    from filtered

)

select * from final
