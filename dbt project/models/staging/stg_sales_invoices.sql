select
    INVOICEID as invoice_id,
    ORDERID as order_id,
    CUSTOMERID as customer_id,
    CONTACTPERSONID as contact_person_id,
    SALESPERSONPERSONID as salesperson_id,
    ACCOUNTSPERSONID as accounts_person_id,
    BILLTOCUSTOMERID as bill_to_customer_id,
    DELIVERYMETHODID as delivery_method_id,
    PACKEDBYPERSONID as packed_by_person_id,

    try_to_number(nullif(trim(TOTALCHILLERITEMS), 'NULL')) as total_chiller_items,
    try_to_number(nullif(trim(TOTALDRYITEMS), 'NULL')) as total_dry_items,

    CUSTOMERPURCHASEORDERNUMBER as customer_po,

    DELIVERYINSTRUCTIONS as delivery_instructions,
    CONFIRMEDRECEIVEDBY as confirmed_received_by,

    try_to_date(nullif(trim(INVOICEDATE), 'NULL')) as invoice_date,

    cast(
        try_to_timestamp(nullif(trim(CONFIRMEDDELIVERYTIME), 'NULL'))
        as date
    ) as confirmed_delivery_date,

    cast(
            try_to_timestamp(nullif(trim(CONFIRMEDDELIVERYTIME), 'NULL'))
            as time
        ) as confirmed_delivery_time,

from {{ source('raw_data','SALES_INVOICES') }}