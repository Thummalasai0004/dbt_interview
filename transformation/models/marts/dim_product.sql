{{ config(tags=["dimension", "catalog"]) }}

with products as (

    select * from {{ ref("stg_salesforce__product_2") }}
    where coalesce(isdeleted, false) = false

),

final as (

    select
        {{ sk(["product_id"]) }} as product_key,
        product_id,
        name as product_name,
        productcode as product_code,
        family as product_family,
        coalesce(isactive, false) as is_active,
        quantityunitofmeasure as quantity_unit_of_measure,
        createddate as product_created_at,
        lastmodifieddate as product_modified_at

    from products

)

select * from final
