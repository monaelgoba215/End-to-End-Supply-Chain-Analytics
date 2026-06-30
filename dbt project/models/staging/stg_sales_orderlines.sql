select
    ORDERLINEID as order_line_id,
    ORDERID as order_id,
    STOCKITEMID as stock_item_id,
    PACKAGETYPEID as package_type_id,

    try_to_number(nullif(trim(QUANTITY), 'NULL')) as quantity,
    try_to_number(nullif(trim(PICKEDQUANTITY), 'NULL')) as picked_quantity,

    try_to_decimal(nullif(trim(UNITPRICE), 'NULL'), 10, 2) as unit_price,
    try_to_decimal(nullif(trim(TAXRATE), 'NULL'), 5, 2) as tax_rate,

    try_to_timestamp(nullif(trim(PICKINGCOMPLETEDWHEN), 'NULL')) as picked_at,

    case 
        when PICKINGCOMPLETEDWHEN is null 
          or trim(PICKINGCOMPLETEDWHEN) = 'NULL'
        then false
        else true
    end as is_picked,

    DESCRIPTION as description

from {{ source('raw_data','SALES_ORDERLINES') }}