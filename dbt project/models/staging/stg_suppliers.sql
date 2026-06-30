select
    SUPPLIERID as supplier_id,

    SUPPLIERNAME as supplier_name,
    SUPPLIERREFERENCE as supplier_ref,

    SUPPLIERCATEGORYID as supplier_category_id,

    PRIMARYCONTACTPERSONID as primary_contact_id,
    ALTERNATECONTACTPERSONID as alt_contact_id,

    DELIVERYMETHODID as delivery_method_id,

    DELIVERYCITYID as delivery_city_id,
    POSTALCITYID as postal_city_id,

    PAYMENTDAYS as payment_days,

    WEBSITEURL as website_url,
    PHONENUMBER as phone_number,

    DELIVERYADDRESSLINE as delivery_address,

    try_to_decimal(nullif(DELIVERYLOCATIONLAT, 'NULL')) as delivery_lat,
    try_to_decimal(nullif(DELIVERYLOCATIONLONG, 'NULL')) as delivery_long

from {{ source('raw_data', 'SUPPLIERS') }}