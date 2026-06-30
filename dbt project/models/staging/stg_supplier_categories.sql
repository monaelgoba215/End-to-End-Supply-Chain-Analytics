select
    SUPPLIERCATEGORYID as supplier_category_id,

    SUPPLIERCATEGORYNAME as supplier_category_name

from {{ source('raw_data', 'SUPPLIER_CATEGORIES') }}