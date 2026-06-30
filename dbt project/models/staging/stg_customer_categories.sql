select CUSTOMERCATEGORYID as category_id,
CUSTOMERCATEGORYNAME as category_name
from {{ source('raw_data','CUSTOMER_CATEGORIES') }}
