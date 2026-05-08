{{ config(tags=["dimension", "core"]) }}

with users as (

    select * from {{ ref("int_salesforce__users_enriched") }}

),

final as (

    select
        {{ sk(["user_id"]) }} as user_key,
        user_id,
        username,
        firstname as first_name,
        lastname as last_name,
        email,
        title,
        department,
        division,
        isactive as is_active,
        usertype as user_type,
        userroleid as user_role_id,
        user_role_name,
        user_role_rollup_description,
        user_created_at,
        user_modified_at

    from users

)

select * from final
