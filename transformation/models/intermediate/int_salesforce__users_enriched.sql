{{ config(tags=["intermediate", "salesforce"]) }}

with users as (

    select * from {{ ref("stg_salesforce__user") }}

),

roles as (

    select * from {{ ref("stg_salesforce__user_role") }}

),

final as (

    select
        u.user_id,
        u.username,
        u.firstname,
        u.lastname,
        u.email,
        u.title,
        u.department,
        u.division,
        u.isactive,
        u.usertype,
        u.userroleid,
        r.user_role_id as role_join_key,
        r.name as user_role_name,
        r.rollupdescription as user_role_rollup_description,
        u.createddate as user_created_at,
        u.lastmodifieddate as user_modified_at,
        u.systemmodstamp as user_system_modstamp

    from users as u
    left join roles as r
        on u.userroleid = r.user_role_id

)

select * from final
