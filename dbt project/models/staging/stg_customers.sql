select
    CUSTOMERID as customer_id,
    CUSTOMERNAME as customer_name,

    CUSTOMERCATEGORYID as customer_category_id,

    try_to_number(nullif(trim(BUYINGGROUPID), 'NULL')) as buying_group_id,

    PRIMARYCONTACTPERSONID as primary_contact_person_id,

    try_to_number(nullif(trim(ALTERNATECONTACTPERSONID), 'NULL')) as alternate_contact_person_id,

    BILLTOCUSTOMERID as bill_to_customer_id,
    DELIVERYMETHODID as delivery_method_id,
    DELIVERYCITYID as delivery_city_id,

    PAYMENTDAYS as payment_days,

    CAST(STANDARDDISCOUNTPERCENTAGE AS NUMBER(5,2)) as standard_discount_percentage,
    WEBSITEURL as website_url,
    PHONENUMBER as phone_number,
    DELIVERYADDRESSLINE as delivery_address_line,

    try_to_date(ACCOUNTOPENEDDATE) as account_opened_date,
    ISONCREDITHOLD as is_on_credit_hold,
    ISSTATEMENTSENT as is_statement_sent,

    try_to_number(nullif(trim(CREDITLIMIT), 'NULL')) as credit_limit,

    try_to_decimal(nullif(trim(DELIVERYLOCATIONLAT), 'NULL')) as delivery_lat,

    try_to_decimal(nullif(trim(DELIVERYLOCATIONLONG), 'NULL')) as delivery_long
    
    from {{ source('raw_data','CUSTOMERS') }}