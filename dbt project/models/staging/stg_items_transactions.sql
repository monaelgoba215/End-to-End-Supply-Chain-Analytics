select
    try_to_number(nullif(trim(STOCKITEMTRANSACTIONID), 'NULL')) as transaction_id,
    try_to_number(nullif(trim(STOCKITEMID), 'NULL')) as stock_item_id,

    try_to_number(nullif(trim(SUPPLIERID), 'NULL')) as supplier_id,
    try_to_number(nullif(trim(CUSTOMERID), 'NULL')) as customer_id,
    try_to_number(nullif(trim(INVOICEID), 'NULL')) as invoice_id,
    try_to_number(nullif(trim(PURCHASEORDERID), 'NULL')) as purchase_order_id,

    try_to_number(nullif(trim(TRANSACTIONTYPEID), 'NULL')) as transaction_type_id,

    QUANTITY as quantity,

    cast(
            try_to_timestamp(nullif(trim(TRANSACTIONOCCURREDWHEN), 'NULL'))
            as date
        ) as transaction_date,

    cast(
            try_to_timestamp(nullif(trim(TRANSACTIONOCCURREDWHEN), 'NULL'))
            as time
        ) as transaction_time,

from {{ source('raw_data','STOCK_ITEM_TRANSACTIONS') }}