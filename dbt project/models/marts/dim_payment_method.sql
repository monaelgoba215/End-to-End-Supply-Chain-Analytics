select
    row_number() over (order by payment_method_id) as payment_method_sk,
    payment_method_id,
    payment_method_name

from {{ ref('stg_payment_method') }}