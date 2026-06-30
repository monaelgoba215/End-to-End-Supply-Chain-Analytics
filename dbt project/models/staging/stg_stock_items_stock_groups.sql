select
    STOCKITEMSTOCKGROUPID as stock_item_group_id,

    STOCKITEMID as stock_item_id,

    STOCKGROUPID as stock_group_id

from {{ source('raw_data','STOCK_ITEMS_STOCK_GROUPS') }}