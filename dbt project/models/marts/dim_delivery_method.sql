select
    row_number() over (order by delivery_method_id) as delivery_method_sk,
    delivery_method_id,
    delivery_method_name

from {{ ref('stg_deliver_methods') }}