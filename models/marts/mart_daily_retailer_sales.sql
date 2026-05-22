with clean_sales as (

    select *
    from {{ ref('clean_retailer_sales') }}

),

daily_retailer_sales as (

    select
        sale_date,
        retailer,
        count(*) as sales_row_count,
        sum(units_sold) as total_units_sold,
        sum(gross_sales) as total_gross_sales,
        sum(discount_amount) as total_discount_amount,
        sum(net_sales) as total_net_sales
    from clean_sales
    group by
        sale_date,
        retailer

)

select *
from daily_retailer_sales
order by
    sale_date,
    retailer
