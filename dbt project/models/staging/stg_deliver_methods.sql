select DELIVERYMETHODID as delivery_method_id,
DELIVERYMETHODNAME as delivery_method_name
from {{ source('raw_data','DELIVERY_METHODS') }}