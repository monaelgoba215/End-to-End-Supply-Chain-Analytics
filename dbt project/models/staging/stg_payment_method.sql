select PAYMENTMETHODID as payment_method_id,
PAYMENTMETHODNAME as payment_method_name
from {{ source('raw_data','PAYMENT_METHODS') }}