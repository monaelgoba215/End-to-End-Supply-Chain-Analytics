select
    STOCKITEMID as stock_item_id,

    STOCKITEMNAME as product_name,

    try_to_number(nullif(trim(SUPPLIERID), 'NULL')) as supplier_id,

    try_to_number(nullif(trim(COLORID), 'NULL')) as color_id,

    try_to_number(nullif(trim(UNITPACKAGEID), 'NULL')) as unit_package_id,

    try_to_number(nullif(trim(OUTERPACKAGEID), 'NULL')) as outer_package_id,

    BRAND as brand,

    SIZE as size,

    try_to_number(nullif(trim(LEADTIMEDAYS), 'NULL')) as lead_days,

    try_to_number(nullif(trim(QUANTITYPEROUTER), 'NULL')) as qty_per_outer,

    case
        when ISCHILLERSTOCK in ('1', 1, true, 'TRUE')
        then true
        else false
    end as is_chiller,

    BARCODE as barcode,

    try_to_decimal(nullif(trim(UNITPRICE), 'NULL'), 10, 2) as unit_price,

    try_to_decimal(nullif(trim(RECOMMENDEDRETAILPRICE), 'NULL'), 10, 2) as retail_price,

    try_to_decimal(nullif(trim(TAXRATE), 'NULL'), 5, 2) as tax_rate,

    try_to_decimal(nullif(trim(TYPICALWEIGHTPERUNIT), 'NULL'), 10, 2) as unit_weight

from {{ source('raw_data','STOCK_ITEMS') }}