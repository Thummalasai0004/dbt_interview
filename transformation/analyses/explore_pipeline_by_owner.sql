-- Ad-hoc analysis (dbt compile / IDE only): pipeline totals by owner.
-- Demonstrates how analysts can prototype against refined marts.

select
    owner_user_id,
    count(*) as opportunity_count,
    sum(amount) as total_amount,
    sum(case when not is_closed then amount else 0 end) as open_pipeline_amount

from {{ ref("fct_opportunity") }}

group by owner_user_id

order by total_amount desc nulls last
