select
    row_number() over (order by it.transaction_id) as transaction_sk,

    it.transaction_id,

    si.stock_item_sk as stock_item_sk_fk,

    c.customer_sk as customer_sk_fk,

    s.supplier_sk as supplier_sk_fk,

    it.invoice_id,
    it.purchase_order_id,

    tt.transaction_type_sk as transaction_type_sk_fk,

    d.date_sk as transaction_date_sk_fk,
    t.timesk as transaction_time_sk_fk,
    
    it.quantity,

    case
        when it.quantity > 0 then 'Inbound'
        when it.quantity < 0 then 'Outbound'
        else 'Neutral'
    end as movement_type ,

    case 
    when it.customer_id is not null then 'Sale'
    when it.supplier_id is not null then 'Purchase'
    else 'Adjustment'
    end as transaction_role

from {{ ref('stg_items_transactions') }} it

left join {{ ref('dim_stock_items') }} si
    on it.stock_item_id = si.stock_item_id

left join {{ ref('dim_customers') }} c
    on it.customer_id = c.customer_id
left join {{ ref('dim_suppliers') }} s
    on s.supplier_id = it.supplier_id
left join {{ ref('dim_transaction_types') }} tt 
    on tt.transaction_type_id = it.transaction_type_id

left join {{ ref('dim_date') }} as d
    on d.date= it.transaction_date

left join {{ ref('dim_time') }} as t
    on t.time = it.transaction_time

    