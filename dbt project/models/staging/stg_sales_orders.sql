select
    ORDERID as order_id,
    try_to_date(nullif(trim(ORDERDATE), 'NULL')) as order_date,

    CUSTOMERID as customer_id,
    CUSTOMERPURCHASEORDERNUMBER as purchase_order_number,

    SALESPERSONPERSONID as salesperson_id,
    CONTACTPERSONID as contact_person_id,

    cast(
        try_to_timestamp(nullif(trim(PICKINGCOMPLETEDWHEN), 'NULL'))
        as date
    ) as picked_date,

    cast(
            try_to_timestamp(nullif(trim(PICKINGCOMPLETEDWHEN), 'NULL'))
            as time
        ) as picked_time,

    try_to_date(nullif(trim(EXPECTEDDELIVERYDATE), 'NULL')) as expected_delivery_date,

    try_to_number(nullif(trim(BACKORDERORDERID), 'NULL')) as backorder_order_id,

    try_to_number(nullif(trim(PICKEDBYPERSONID), 'NULL')) as picker_id,

    case 
        when ISUNDERSUPPLYBACKORDERED in ('1','TRUE','true') then true
        else false
    end as is_backordered

from {{ source('raw_data', 'SALES_ORDERS') }}
