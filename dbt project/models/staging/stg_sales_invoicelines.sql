select
    INVOICELINEID as invoice_line_id,
    INVOICEID as invoice_id,
    STOCKITEMID as stock_item_id,
    PACKAGETYPEID as package_type_id,

    try_to_number(nullif(trim(QUANTITY), 'NULL')) as quantity,

    try_to_decimal(nullif(trim(UNITPRICE), 'NULL'), 10, 2) as unit_price,

    try_to_decimal(nullif(trim(TAXRATE), 'NULL'), 5, 2) as tax_rate,

    try_to_decimal(nullif(trim(TAXAMOUNT), 'NULL'), 10, 2) as tax_amount,

    try_to_decimal(nullif(trim(EXTENDEDPRICE), 'NULL'), 10, 2) as extended_price,

    try_to_decimal(nullif(trim(LINEPROFIT), 'NULL'), 10, 2) as line_profit,

    DESCRIPTION as description

from {{ source('raw_data','SALES_INVOICELINES') }}