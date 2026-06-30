select
    row_number() over (order by stock_group_id) as stock_group_sk,
    stock_group_id,
    stock_group_name

from {{ ref('stg_stock_groups') }}