select
    COLORID as color_id,
    COLORNAME as color_name

from {{ source('raw_data','COLORS') }}