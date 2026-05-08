{{ config(tags=["intermediate", "salesforce", "pipeline"]) }}

{# Rolling open pipeline by calendar day using opportunity close dates and amounts. #}

with opportunities as (

    select * from {{ ref("stg_salesforce__opportunity") }}
    where coalesce(isdeleted, false) = false

),

daily_base as (

    select
        cast(closedate as date) as close_date_day,
        coalesce(nullif(trim(stagename), ''), 'Unknown') as stage_name,
        cast(amount as double) as amount,
        coalesce(isclosed, false) as is_closed,
        coalesce(iswon, false) as is_won

    from opportunities

),

aggregated as (

    select
        close_date_day,
        stage_name,
        sum(case when not is_closed then amount else 0 end) as open_pipeline_amount,
        sum(case when is_closed and is_won then amount else 0 end) as closed_won_amount,
        count(*) as opportunity_row_count

    from daily_base
    group by 1, 2

),

running as (

    select
        close_date_day,
        stage_name,
        open_pipeline_amount,
        closed_won_amount,
        opportunity_row_count,
        sum(open_pipeline_amount) over (
            partition by stage_name
            order by close_date_day
            rows between unbounded preceding and current row
        ) as running_open_pipeline_by_stage

    from aggregated

)

select * from running
