select
    row_number() over (order by transaction_type_id) as transaction_type_sk,
    transaction_type_id,
    transaction_type_name

from {{ ref('stg_transaction_types') }}