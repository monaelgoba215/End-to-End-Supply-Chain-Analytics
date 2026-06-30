select
    row_number() over (order by supplier_id) as supplier_sk,
    s.supplier_id,
    s.supplier_name,
    s.supplier_ref,
    sc.supplier_category_name,
    s.primary_contact_id,
    s.alt_contact_id,

    s.payment_days,
    s.website_url,
    s.phone_number,
    s.delivery_method_id,
    s.delivery_city_id,
    s.postal_city_id,
    s.delivery_address

from {{ ref('stg_suppliers') }} s
left join {{ ref('stg_supplier_categories') }} sc
on sc.supplier_category_id = s.supplier_category_id