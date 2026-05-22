with source_data as (

    select *
    from {{ source('raw', 'raw_retailer_sales') }}

),

standardized as (

    select
        cast(sale_id as integer) as sale_id,

        upper(trim(retailer)) as retailer,

        case
            when upper(trim(retailer)) = 'RETAILER_A' then 'Retailer A'
            when upper(trim(retailer)) = 'RETAILER_B' then 'Retailer B'
            else 'Unknown Retailer'
        end as retailer_name,

        upper(trim(product_code)) as product_code,

        cast(sale_date as date) as sale_date,

        cast(units_sold as integer) as units_sold,

        cast(gross_sales as decimal(10,2)) as gross_sales,

        cast(discount_amount as decimal(10,2)) as discount_amount

    from source_data

),

final as (

    select
        sale_id,
        retailer,
        retailer_name,
        product_code,
        sale_date,
        units_sold,
        gross_sales,
        discount_amount,

        gross_sales - discount_amount as net_sales,

        case
            when units_sold < 0 then true
            else false
        end as has_negative_units,

        case
            when gross_sales < 0 then true
            else false
        end as has_negative_sales,

        case
            when product_code is null or product_code = '' then true
            else false
        end as has_missing_product_code

    from standardized

)

select *
from final