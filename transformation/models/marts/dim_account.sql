{{ config(tags=["dimension", "core"]) }}

with accounts as (

    select * from {{ ref("int_salesforce__account_hierarchy") }}

),

final as (

    select
        {{ sk(["account_id"]) }} as account_key,
        account_id,
        parent_account_id,
        parent_account_name,
        account_name,
        account_type,
        industry,
        rating,
        owner_user_id,
        account_created_at,
        account_modified_at

    from accounts

)

select * from final
