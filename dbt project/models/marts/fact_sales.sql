select
    row_number() over (order by order_line_id) as sales_sk,
    ol.order_line_id,
    ol.order_id,

    od.date_sk as order_date_sk_fk,
    ed.date_sk as expected_delivery_date_sk_fk,
    pd.date_sk as picked_date_sk_fk,
    pt.timesk as picked_time_sk_fk,

    c.customer_sk as customer_sk_fk,
    p.sales_person_sk as sales_person_sk_fk,

    si.stock_item_sk as stock_item_sk_fk,
    ol.quantity,
    ol.picked_quantity,

    ol.unit_price,
    ol.tax_rate,

    (ol.quantity * ol.unit_price) as gross_amount,

    (ol.quantity * ol.unit_price * (1 + ol.tax_rate / 100)) as net_amount,

    case 
        when ol.picked_quantity = ol.quantity then 'Fully Picked'
        when ol.picked_quantity = 0 then 'Not Picked'
        else 'Partially Picked'
    end as picking_status

from {{ ref('stg_sales_orderlines') }} ol

left join {{ ref('stg_sales_orders') }} o
    on ol.order_id = o.order_id
left join {{ ref('dim_customers') }} c
    on o.customer_id = c.customer_id

left join {{ ref('dim_people') }} p
    on o.salesperson_id = p.person_id

left join {{ ref('dim_stock_items') }} si
    on ol.stock_item_id = si.stock_item_id

left join {{ ref('dim_date') }} as od
    on od.date = o.order_date

left join {{ ref('dim_date') }} as ed
    on ed.date = o.expected_delivery_date

left join {{ ref('dim_date') }} as pd
    on pd.date = o.picked_date

left join {{ ref('dim_time') }} as pt
    on pt.time = o.picked_time