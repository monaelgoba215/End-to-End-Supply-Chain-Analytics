select
    STOCKGROUPID as stock_group_id,
    STOCKGROUPNAME as stock_group_name

from {{ source('raw_data','STOCK_GROUPS') }}