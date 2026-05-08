{{ config(tags=["fact", "support"]) }}

with cases as (

    select * from {{ ref("stg_salesforce__case") }}
    where coalesce(isdeleted, false) = false

),

final as (

    select
        {{ sk(["case_id"]) }} as case_key,
        case_id,
        casenumber as case_number,
        {{ normalize_salesforce_lookup("contactid") }} as contact_id,
        {{ normalize_salesforce_lookup("accountid") }} as account_id,
        {{ normalize_salesforce_lookup("productid") }} as product_id,
        {{ normalize_salesforce_lookup("ownerid") }} as owner_user_id,
        type as case_type,
        status as case_status,
        priority as case_priority,
        origin as case_origin,
        reason as case_reason,
        subject as case_subject,
        coalesce(isclosed, false) as is_closed,
        cast(closeddate as timestamp) as closed_at,
        coalesce(isescalated, false) as is_escalated,
        cast(createddate as timestamp) as case_created_at,
        cast(lastmodifieddate as timestamp) as case_modified_at

    from cases

)

select * from final
