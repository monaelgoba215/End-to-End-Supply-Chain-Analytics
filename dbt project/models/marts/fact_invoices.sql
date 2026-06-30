select

    row_number() over(order by il.invoice_line_id) as invoice_line_sk,

    -- Business Keys
    il.invoice_line_id,
    il.invoice_id,
    i.order_id,

    -- Foreign Keys
    invd.date_sk as invoice_date_sk_fk,
    cd.date_sk as confirmed_delivery_date_sk_fk,
    ct.timesk as confirmed_delivery_time_sk_fk,

    c.customer_sk as customer_sk_fk,
    p.sales_person_sk as sales_person_sk_fk,
    si.stock_item_sk as stock_item_sk_fk,

    -- Measures
    il.quantity,
    il.unit_price,
    il.tax_rate,
    il.tax_amount,

    il.extended_price as line_revenue,
    il.line_profit,

    case
        when il.extended_price <> 0
        then round(il.line_profit / il.extended_price, 4)
        else null
    end as profit_margin,

    (il.extended_price + il.tax_amount) as total_invoice_amount,

    -- Business Attributes
    case
        when i.confirmed_delivery_date is not null then 'Delivered'
        else 'Not Delivered'
    end as delivery_status
    ,
    tt.transaction_type_sk as transaction_type_sk_fk

from SUPPLY_CHAIN_DB.RAW.stg_sales_invoicelines il

left join SUPPLY_CHAIN_DB.RAW.stg_sales_invoices i
    on il.invoice_id = i.invoice_id

left join SUPPLY_CHAIN_DB.RAW.dim_customers c
    on i.customer_id = c.customer_id

left join SUPPLY_CHAIN_DB.RAW.dim_stock_items si
    on il.stock_item_id = si.stock_item_id

left join SUPPLY_CHAIN_DB.RAW.dim_people p
    on i.salesperson_id = p.person_id

left join SUPPLY_CHAIN_DB.RAW.stg_items_transactions it
    on il.invoice_id = it.invoice_id

left join SUPPLY_CHAIN_DB.RAW.dim_transaction_types tt
    on it.transaction_type_id = tt.transaction_type_id

left join SUPPLY_CHAIN_DB.RAW.dim_date invd
    on i.invoice_date = invd.date

left join SUPPLY_CHAIN_DB.RAW.dim_date cd
    on i.confirmed_delivery_date = cd.date

left join SUPPLY_CHAIN_DB.RAW.dim_time ct
    on i.confirmed_delivery_time = ct.time