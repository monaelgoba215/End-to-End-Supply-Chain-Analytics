select
    row_number() over (order by stock_item_id) as stock_item_sk,
    s.stock_item_id,
    s.product_name,

    s.brand,
    s.size,

    c.color_name,

    p.package_type_name as unit_package_type,

    s.qty_per_outer,
    s.lead_days,

    s.is_chiller,

    s.barcode,

    s.unit_price,
    s.retail_price,
    s.tax_rate,
    s.unit_weight

from {{ ref('stg_stock_items') }} s

left join {{ ref('stg_item_colors') }} c
    on s.color_id = c.color_id

left join {{ ref('stg_package_types') }} p
    on s.unit_package_id = p.package_type_id