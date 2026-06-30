select PACKAGETYPEID as package_type_id,
PACKAGETYPENAME as package_type_name
from {{ source('raw_data','PACKAGE_TYPES') }}