with sales as (

    select *
    from {{ ref('clean_retailer_sales') }}

),

products as (

    select *
    from {{ ref('clean_product_catalog') }}

),

joined as (

    select
        sales.sale_date,
        sales.retailer_name,
        sales.product_code,

        coalesce(products.product_name, 'Unknown Product') as product_name,
        coalesce(products.product_category, 'Unknown Category') as product_category,
        products.collection,
        products.standard_unit_price,

        sales.units_sold,
        sales.gross_sales,
        sales.discount_amount,
        sales.net_sales,

        case
            when products.product_code is null then true
            else false
        end as has_missing_product_mapping

    from sales
    left join products
        on sales.product_code = products.product_code

),

final as (

    select
        sale_date,
        retailer_name,
        product_code,
        product_name,
        product_category,
        collection,

        count(*) as sales_row_count,
        sum(units_sold) as total_units_sold,
        sum(gross_sales) as total_gross_sales,
        sum(discount_amount) as total_discount_amount,
        sum(net_sales) as total_net_sales,

        round(sum(net_sales) / nullif(sum(units_sold), 0), 2) as average_net_sales_per_unit,

        max(standard_unit_price) as standard_unit_price,

        sum(
            case
                when has_missing_product_mapping = true then 1
                else 0
            end
        ) as missing_product_mapping_count

    from joined
    group by
        sale_date,
        retailer_name,
        product_code,
        product_name,
        product_category,
        collection

)

select *
from final
order by
    sale_date,
    retailer_name,
    product_code
