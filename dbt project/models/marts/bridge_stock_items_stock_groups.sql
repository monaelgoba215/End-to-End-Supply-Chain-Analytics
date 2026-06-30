select
    si.stock_item_sk as stock_item_sk_fk,
    sg.stock_group_sk as stock_group_sk_fk

from {{ ref('dim_stock_items') }} si

join {{ ref('stg_stock_items_stock_groups') }} sg_map
    on si.stock_item_id = sg_map.stock_item_id

join {{ ref('dim_stock_groups') }} sg
    on sg_map.stock_group_id = sg.stock_group_id