with source_data as (

    select *
    from {{ source('raw', 'raw_products') }}

),

standardized as (

    select
        upper(trim(product_code)) as product_code,
        trim(product_name) as product_name,

        case
            when upper(trim(product_category)) = 'LIVING ROOM' then 'Living Room'
            when upper(trim(product_category)) = 'OFFICE' then 'Office'
            when upper(trim(product_category)) = 'DINING' then 'Dining'
            when upper(trim(product_category)) = 'ENTRYWAY' then 'Entryway'
            else 'Unknown Category'
        end as product_category,

        trim(collection) as collection,

        cast(standard_unit_price as decimal(10,2)) as standard_unit_price,
 
        cast(is_active as boolean) as is_active

    from source_data

),

final as (

    select
        product_code,
        product_name,
        product_category,
        collection,
        standard_unit_price,
        is_active,

        case
            when product_code is null or product_code = '' then true
            else false
        end as has_missing_product_code,

        case
            when standard_unit_price < 0 then true
            else false
        end as has_negative_standard_price

    from standardized

)

select *
from final
