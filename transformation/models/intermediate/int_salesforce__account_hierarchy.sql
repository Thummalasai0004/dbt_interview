{{ config(tags=["intermediate", "salesforce"]) }}

with accounts as (

    select * from {{ ref("stg_salesforce__account") }}
    where coalesce(isdeleted, false) = false

),

parent_accounts as (

    select
        account_id as parent_account_id,
        name as parent_account_name

    from accounts

),

final as (

    select
        a.account_id,
        a.parentid as parent_account_id,
        p.parent_account_name,
        a.name as account_name,
        a.type as account_type,
        a.industry,
        a.rating,
        a.ownerid as owner_user_id,
        a.createddate as account_created_at,
        a.lastmodifieddate as account_modified_at

    from accounts as a
    left join parent_accounts as p
        on a.parentid = p.parent_account_id

)

select * from final
