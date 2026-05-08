{{ config(tags=["dimension", "core"]) }}

with contacts as (

    select * from {{ ref("stg_salesforce__contact") }}
    where coalesce(isdeleted, false) = false

),

final as (

    select
        {{ sk(["contact_id"]) }} as contact_key,
        contact_id,
        accountid as account_id,
        salutation,
        firstname as first_name,
        lastname as last_name,
        email,
        title,
        department,
        leadsource as lead_source,
        ownerid as owner_user_id,
        createddate as contact_created_at,
        lastmodifieddate as contact_modified_at

    from contacts

)

select * from final
